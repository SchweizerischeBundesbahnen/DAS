import 'package:app/flavor.dart';
import 'package:app/main.dart';
import 'package:app/non_prod/enabled/enabled_non_prod_module.dart';

void main() {
  start(Flavor.inte(), nonProdModule: const EnabledNonProdModule());
}
