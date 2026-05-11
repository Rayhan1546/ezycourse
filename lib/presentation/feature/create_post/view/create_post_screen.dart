import 'package:ezycourse/core/theme/colors/app_colors.dart';
import 'package:ezycourse/di/di_module/di_module.dart';
import 'package:ezycourse/presentation/feature/create_post/binding/create_post_binding.dart';
import 'package:ezycourse/presentation/feature/create_post/viewmodel/create_post_states.dart';
import 'package:ezycourse/presentation/feature/create_post/viewmodel/create_post_view_model.dart';
import 'package:ezycourse/presentation/feature/create_post/widgets/create_post_header_widget.dart';
import 'package:ezycourse/presentation/feature/create_post/widgets/create_post_text_field_widget.dart';
import 'package:ezycourse/presentation/feature/create_post/widgets/gradient_color_picker_widget.dart';
import 'package:ezycourse/presentation/feature/create_post/widgets/media_options_grid_widget.dart';
import 'package:ezycourse/presentation/feature/create_post/widgets/post_anonymous_checkbox_widget.dart';
import 'package:ezycourse/presentation/navigation/app_navigator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  final _textController = TextEditingController();

  @override
  void initState() {
    super.initState();
    CreatePostBinding().injectDependencies();
  }

  @override
  void dispose() {
    _textController.dispose();
    locator.disposeViewModel<CreatePostViewModel>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocProvider.value(
      value: locator.get<CreatePostViewModel>(),
      child: BlocConsumer<CreatePostViewModel, CreatePostState>(
        listener: (context, state) {
          if (state is CreatePostSuccess) {
            AppNavigator().back();
          }
          if (state is CreatePostError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          final isLoading = state is CreatePostLoading;

          return Scaffold(
            backgroundColor: AppColors.grey100,
            appBar: AppBar(
              backgroundColor: Colors.white,
              elevation: 0,
              leading: TextButton(
                onPressed: isLoading ? null : () => AppNavigator().back(),
                child: Text(
                  'Close',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppColors.grey600,
                  ),
                ),
              ),
              leadingWidth: 70,
              centerTitle: true,
              title: Text(
                'Create Post',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: theme.primaryColor,
                ),
              ),
              actions: [
                TextButton(
                  onPressed: isLoading
                      ? null
                      : () => context.read<CreatePostViewModel>().submitPost(
                          _textController.text,
                        ),
                  child: isLoading
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(
                          'CREATE',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.primaryColor,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                ),
              ],
            ),
            body: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  Container(
                    color: Colors.white,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const CreatePostHeaderWidget(),
                        CreatePostTextFieldWidget(
                          controller: _textController,
                          selectedGradientIndex: state.selectedGradientIndex,
                        ),
                        const SizedBox(height: 12),
                        GradientColorPickerWidget(
                          selectedIndex: state.selectedGradientIndex,
                          onSelect: (index) => context
                              .read<CreatePostViewModel>()
                              .selectGradient(index),
                          onClear: () => context
                              .read<CreatePostViewModel>()
                              .selectGradient(state.selectedGradientIndex),
                        ),
                        const SizedBox(height: 8),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    color: Colors.white,
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: const Column(
                      children: [
                        MediaOptionsGridWidget(),
                        SizedBox(height: 12),
                        PostAnonymousCheckboxWidget(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
