import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'providers/learning_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final controller = LearningController();
  await controller.load();
  runApp(WorkTermsApp(controller: controller));
}
