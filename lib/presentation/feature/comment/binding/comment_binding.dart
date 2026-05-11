import 'package:ezycourse/di/di_module/di_module.dart';
import 'package:ezycourse/domain/repositories/comment_repository.dart';
import 'package:ezycourse/presentation/feature/comment/viewmodel/comment_view_model.dart';

class CommentBinding {
  void injectDependencies() {
    locator.registerLazySingletonFunc<CommentViewModel>(
      () => CommentViewModel(locator.get<CommentRepository>()),
    );
  }
}
