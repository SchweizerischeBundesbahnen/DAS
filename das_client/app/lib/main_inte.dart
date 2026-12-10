import 'package:app/flavor.dart';
import 'package:app/main.dart';
import 'package:app/sfera_testing/enabled/enabled_sfera_testing_module.dart';

void main() {
  start(Flavor.inte(), modules: const [EnabledSferaTestingModule()]);
}
