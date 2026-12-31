import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'providers/auth_controller.dart';
import 'providers/learning_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final controller = LearningController();
  final authController = AuthController();
  await Future.wait([controller.load(), authController.load()]);
  runApp(WorkTermsApp(controller: controller, authController: authController));
}
