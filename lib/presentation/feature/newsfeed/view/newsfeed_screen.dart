import 'package:ezycourse/core/theme/colors/app_colors.dart';
import 'package:ezycourse/di/di_module/di_module.dart';
import 'package:ezycourse/domain/repositories/auth_repository.dart';
import 'package:ezycourse/presentation/feature/newsfeed/binding/newsfeed_binding.dart';
import 'package:ezycourse/presentation/feature/newsfeed/viewmodel/newsfeed_states.dart';
import 'package:ezycourse/presentation/feature/newsfeed/viewmodel/newsfeed_view_model.dart';
import 'package:ezycourse/presentation/feature/newsfeed/widgets/post_card_widget.dart';
import 'package:ezycourse/presentation/navigation/app_navigator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NewsfeedScreen extends StatefulWidget {
  const NewsfeedScreen({super.key});

  @override
  State<NewsfeedScreen> createState() => _NewsfeedScreenState();
}

class _NewsfeedScreenState extends State<NewsfeedScreen> {
  @override
  void initState() {
    super.initState();
    NewsfeedBinding().injectDependencies();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      locator.get<NewsfeedViewModel>().getPosts();
    });
  }

  @override
  void dispose() {
    locator.disposeViewModel<NewsfeedViewModel>();
    super.dispose();
  }

  Future<void> _navigateToCreatePost() async {
    await AppNavigator().navigateToCreatePost();
    if (mounted) {
      locator.get<NewsfeedViewModel>().getPosts();
    }
  }

  Future<void> _handleLogout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => const _LogoutDialog(),
    );

    if (confirmed != true || !mounted) return;

    await locator.get<AuthRepository>().logout();

    if (mounted) {
      AppNavigator().navigateToLogin();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocProvider.value(
      value: locator.get<NewsfeedViewModel>(),
      child: Scaffold(
        backgroundColor: AppColors.grey100,
        appBar: AppBar(
          backgroundColor: theme.primaryColor,
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Python Developer Community',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                '#General',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: Colors.white70,
                ),
              ),
            ],
          ),
          leading: IconButton(
            icon: const Icon(Icons.menu, color: Colors.white),
            onPressed: () {},
          ),
        ),
        body: BlocBuilder<NewsfeedViewModel, NewsfeedState>(
          builder: (context, state) {
            if (state is NewsfeedLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is NewsfeedError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 48,
                      color: AppColors.grey400,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Failed to load posts',
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      state.message,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: AppColors.grey500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () =>
                          context.read<NewsfeedViewModel>().getPosts(),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            }

            if (state is NewsfeedLoaded) {
              if (state.posts.isEmpty) {
                return const Center(child: Text('No posts yet'));
              }

              return RefreshIndicator(
                onRefresh: () => context.read<NewsfeedViewModel>().getPosts(),
                child: Column(
                  children: [
                    _CreatePostBar(onTap: _navigateToCreatePost),
                    Expanded(
                      child: ListView.separated(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        itemCount: state.posts.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 8),
                        itemBuilder: (context, index) {
                          return PostCardWidget(post: state.posts[index]);
                        },
                      ),
                    ),
                  ],
                ),
              );
            }

            return const SizedBox.shrink();
          },
        ),
        bottomNavigationBar: _BottomNavBar(onLogout: _handleLogout),
      ),
    );
  }
}

class _CreatePostBar extends StatelessWidget {
  final VoidCallback onTap;

  const _CreatePostBar({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: AppColors.grey200,
            child: const Icon(Icons.person, color: AppColors.grey400, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: GestureDetector(
              onTap: onTap,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: AppColors.grey100,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Text(
                  'Write Something here...',
                  style: TextStyle(color: AppColors.grey400),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          GestureDetector(
            onTap: onTap,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Text(
                'Post',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomNavBar extends StatelessWidget {
  final VoidCallback onLogout;

  const _BottomNavBar({required this.onLogout});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavBarItem(
                icon: Icons.people,
                label: 'Community',
                isActive: true,
                onTap: () {},
              ),
              _NavBarItem(
                icon: Icons.logout,
                label: 'Logout',
                isActive: false,
                onTap: onLogout,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavBarItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _NavBarItem({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = isActive ? AppColors.primary : AppColors.grey500;

    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}

class _LogoutDialog extends StatelessWidget {
  const _LogoutDialog();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 24),
          Text(
            'Logout',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: theme.primaryColor,
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              'Are you sure, you want to log out?',
              textAlign: TextAlign.center,
              style: TextStyle(color: theme.primaryColor),
            ),
          ),
          const SizedBox(height: 20),
          const Divider(height: 1),
          IntrinsicHeight(
            child: Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () => Navigator.of(context).pop(true),
                    child: Text(
                      'Yes',
                      style: TextStyle(color: theme.primaryColor),
                    ),
                  ),
                ),
                const VerticalDivider(width: 1),
                Expanded(
                  child: TextButton(
                    onPressed: () => Navigator.of(context).pop(false),
                    child: Text(
                      'No',
                      style: TextStyle(color: theme.primaryColor),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
