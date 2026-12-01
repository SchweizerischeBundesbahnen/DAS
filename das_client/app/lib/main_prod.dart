import 'package:app/flavor.dart';
import 'package:app/main.dart';
import 'package:app/non_prod/disabled_non_prod_module.dart';

void main() {
  start(Flavor.prod(), nonProdModule: const DisabledNonProdModule());
}
