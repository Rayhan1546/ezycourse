import 'package:ezycourse/core/theme/colors/app_colors.dart';
import 'package:ezycourse/di/di_module/di_module.dart';
import 'package:ezycourse/presentation/feature/comment/binding/comment_binding.dart';
import 'package:ezycourse/presentation/feature/comment/viewmodel/comment_states.dart';
import 'package:ezycourse/presentation/feature/comment/viewmodel/comment_view_model.dart';
import 'package:ezycourse/presentation/feature/comment/widgets/comment_input_widget.dart';
import 'package:ezycourse/presentation/feature/comment/widgets/comment_item_widget.dart';
import 'package:ezycourse/presentation/feature/comment/widgets/comment_like_header.dart';
import 'package:ezycourse/presentation/feature/comment/widgets/comment_sheet_handle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void showCommentBottomSheet(
  BuildContext context, {
  required int feedId,
  required int likeCount,
}) {
  CommentBinding().injectDependencies();

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => BlocProvider.value(
      value: locator.get<CommentViewModel>(),
      child: _CommentSheet(feedId: feedId, likeCount: likeCount),
    ),
  ).whenComplete(() => locator.disposeViewModel<CommentViewModel>());
}

class _CommentSheet extends StatefulWidget {
  final int feedId;
  final int likeCount;

  const _CommentSheet({required this.feedId, required this.likeCount});

  @override
  State<_CommentSheet> createState() => _CommentSheetState();
}

class _CommentSheetState extends State<_CommentSheet> {
  final _commentController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CommentViewModel>().getComments(widget.feedId);
    });
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void _onSend() {
    final text = _commentController.text;
    if (text.trim().isEmpty) return;
    _commentController.clear();
    context.read<CommentViewModel>().createComment(text);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      height: MediaQuery.of(context).size.height * 0.75,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Column(
        children: [
          const CommentSheetHandle(),
          CommentLikeHeader(likeCount: widget.likeCount),
          const Divider(height: 1),
          Expanded(child: _buildBody(theme)),
          const Divider(height: 1),
          BlocBuilder<CommentViewModel, CommentState>(
            builder: (context, state) => CommentInputWidget(
              controller: _commentController,
              bottomInset: bottomInset,
              onSend: _onSend,
              isSubmitting: state is CommentSubmitting,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(ThemeData theme) {
    return BlocBuilder<CommentViewModel, CommentState>(
      builder: (context, state) {
        if (state is CommentLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is CommentError) {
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
                  state.message,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.grey500,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => context.read<CommentViewModel>().getComments(
                    widget.feedId,
                  ),
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        final comments = switch (state) {
          CommentLoaded(:final comments) => comments,
          CommentSubmitting(:final comments) => comments,
          _ => null,
        };

        if (comments != null) {
          if (comments.isEmpty) {
            return Center(
              child: Text(
                'No comments yet. Be the first!',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: AppColors.grey500,
                ),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: comments.length,
            itemBuilder: (context, index) {
              return CommentItemWidget(comment: comments[index]);
            },
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
