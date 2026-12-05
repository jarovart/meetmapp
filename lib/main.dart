import 'package:casttime/app/app.dart';
import 'package:casttime/app/di/injection.dart';
import 'package:material_ui/material_ui.dart';
//import 'package:flutter/rendering.dart';
import 'package:flutter_web_plugins/url_strategy.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  usePathUrlStrategy();
  await setupDependencies();

  // Only for debug view
  //debugPaintSizeEnabled = true;
  runApp(CasttimeApp());
}
