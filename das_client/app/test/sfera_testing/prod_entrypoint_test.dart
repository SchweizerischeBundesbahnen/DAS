import 'dart:convert';
import 'dart:io';

import 'package:app/di/app_module.dart';
import 'package:app/sfera_testing/enabled/enabled_sfera_testing_module.dart';
import 'package:app/sfera_testing/sfera_testing_module.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:path/path.dart' as p;
import 'package:rxdart/rxdart.dart';
import 'package:sfera_testing/component.dart';

import 'prod_entrypoint_test.mocks.dart';

/// Guards that no sfera testing code is compiled into the prod app.
///
/// The Dart AOT compiler only compiles libraries reachable from the entrypoint, so it is sufficient that neither
/// `package:sfera_testing` nor `lib/sfera_testing/enabled/` is transitively imported from `main_prod.dart`.
@GenerateNiceMocks([
  MockSpec<SferaTestingRepository>(),
])
void main() {
  late _ImportGraph graph;

  setUpAll(() => graph = _ImportGraph.load());

  test('mainProd_whenImportsAreResolvedTransitively_thenDoesNotReachSferaTestingCode', () {
    final violations = graph.sferaTestingReachableFrom('lib/main_prod.dart');

    expect(
      violations,
      isEmpty,
      reason: 'Sfera testing code is reachable from main_prod.dart:\n${violations.join('\n')}',
    );
  });

  test('mainDev_whenImportsAreResolvedTransitively_thenReachesSferaTestingCode', () {
    // ensures the guard above is not passing vacuously
    expect(graph.sferaTestingReachableFrom('lib/main_dev.dart'), isNotEmpty);
  });

  test('mainInte_whenImportsAreResolvedTransitively_thenReachesSferaTestingCode', () {
    // THEN
    expect(graph.sferaTestingReachableFrom('lib/main_inte.dart'), isNotEmpty);
  });

  test('appLib_whenScanningImports_thenOnlySferaTestingEnabledImportsSferaTestingPackage', () {
    final offenders = Directory('lib')
        .listSync(recursive: true)
        .whereType<File>()
        .where((file) => file.path.endsWith('.dart'))
        .where((file) => !p.isWithin(p.join('lib', 'sfera_testing', 'enabled'), file.path))
        .where((file) => _ImportGraph.directiveUris(file).any((uri) => uri.startsWith('package:sfera_testing/')))
        .map((file) => file.path);

    expect(offenders, isEmpty);
  });

  test('appModules_whenEmpty_thenProvidesNoSferaTestingModule', () {
    // WHEN
    final module = const AppModules([]).get<SferaTestingModule>();

    // THEN
    expect(module, isNull);
  });

  test('appModules_whenSferaTestingModuleIsProvided_thenReturnsIt', () {
    // WHEN
    final module = const AppModules([EnabledSferaTestingModule()]).get<SferaTestingModule>();

    // THEN
    expect(module, isA<EnabledSferaTestingModule>());
  });

  test('appModules_whenRegisteringScopes_thenInvokesAllModulesInOrder', () {
    // GIVEN
    final calls = <String>[];
    final modules = AppModules([_RecordingModule('a', calls), _RecordingModule('b', calls)]);
    final getIt = GetIt.asNewInstance();

    // WHEN
    modules.registerScopes(getIt);
    modules.registerForAuthenticatedScope(getIt);
    modules.registerForJourneyScope(getIt);

    // THEN
    expect(calls, ['a.scopes', 'b.scopes', 'a.authenticated', 'b.authenticated', 'a.journey', 'b.journey']);
  });

  test('enabledModule_whenRepositoryBecomesReady_thenForwardsWarningSignals', () async {
    // GIVEN
    final getIt = GetIt.asNewInstance();
    final repository = MockSferaTestingRepository();
    final signals = PublishSubject<void>();
    when(repository.warnappEvents).thenAnswer((_) => signals.stream);
    getIt.registerSingletonAsync<SferaTestingRepository>(() async => repository);

    // WHEN
    final stream = await const EnabledSferaTestingModule().warnappEventStream(getIt);
    var received = 0;
    final subscription = stream.listen((_) => received++);
    signals.add(null);
    signals.add(null);
    await pumpEventQueue();

    // THEN
    expect(received, 2);
    await subscription.cancel();
    await signals.close();
    await getIt.reset();
  });
}

class _RecordingModule extends AppModule {
  const _RecordingModule(this.name, this.calls);

  final String name;
  final List<String> calls;

  @override
  void registerScopes(GetIt getIt) => calls.add('$name.scopes');

  @override
  void registerForAuthenticatedScope(GetIt getIt) => calls.add('$name.authenticated');

  @override
  void registerForJourneyScope(GetIt getIt) => calls.add('$name.journey');
}

class _ImportGraph._(this._appDir, this._workspacePackageLibs) {
  static const _sferaTestingPackage = 'sfera_testing';

  static final _directiveRegex = RegExp(r'^\s*(?:import|export|part)\s+(?!of\b)([^;]+);', multiLine: true);
  static final _uriRegex = RegExp(r'''['"]([^'"]+)['"]''');

  final String _appDir;

  /// Package name to absolute `lib` directory of all workspace packages. Packages from the pub cache are not
  /// followed as they cannot depend on workspace packages.
  final Map<String, String> _workspacePackageLibs;

  static _ImportGraph load() {
    final appDir = Directory.current.absolute.path;
    final configFile = _findPackageConfig(appDir);
    final workspaceDir = p.dirname(configFile.parent.path);
    final config = jsonDecode(configFile.readAsStringSync()) as Map<String, dynamic>;

    final workspacePackageLibs = <String, String>{};
    for (final package in (config['packages'] as List).cast<Map<String, dynamic>>()) {
      final rootUri = configFile.uri.resolve(package['rootUri'] as String);
      final root = p.normalize(p.fromUri(rootUri.toString().endsWith('/') ? rootUri : Uri.parse('$rootUri/')));
      if (p.isWithin(workspaceDir, root) || p.equals(workspaceDir, root)) {
        workspacePackageLibs[package['name'] as String] = p.join(root, package['packageUri'] as String? ?? 'lib/');
      }
    }
    return _ImportGraph._(appDir, workspacePackageLibs);
  }

  static File _findPackageConfig(String startDir) {
    var dir = Directory(startDir);
    while (true) {
      final file = File(p.join(dir.path, '.dart_tool', 'package_config.json'));
      if (file.existsSync()) return file;
      if (dir.parent.path == dir.path) throw StateError('No .dart_tool/package_config.json found from $startDir');
      dir = dir.parent;
    }
  }

  static Iterable<String> directiveUris(File file) => _directiveRegex
      .allMatches(file.readAsStringSync())
      .expand((directive) => _uriRegex.allMatches(directive.group(1)!).map((uri) => uri.group(1)!));

  /// Returns the import chains from [entrypoint] to every reachable sfera testing library.
  List<String> sferaTestingReachableFrom(String entrypoint) {
    final sferaTestingEnabledDir = p.join(_appDir, 'lib', 'sfera_testing', 'enabled');
    final start = p.normalize(p.join(_appDir, entrypoint));
    final parents = <String, String?>{start: null};
    final queue = [start];
    final violations = <String>[];

    String chain(String last) {
      final result = [last];
      for (var current = parents[last]; current != null; current = parents[current]) {
        result.add(current);
      }
      return result.reversed.map((it) => p.isWithin(_appDir, it) ? p.relative(it, from: _appDir) : it).join(' -> ');
    }

    while (queue.isNotEmpty) {
      final current = queue.removeLast();
      for (final uri in directiveUris(File(current))) {
        if (uri.startsWith('package:$_sferaTestingPackage/')) {
          parents.putIfAbsent(uri, () => current);
          violations.add(chain(uri));
          continue;
        }

        final resolved = _resolve(current, uri);
        if (resolved == null || parents.containsKey(resolved)) continue;
        parents[resolved] = current;

        if (p.isWithin(sferaTestingEnabledDir, resolved)) {
          violations.add(chain(resolved));
          continue;
        }
        if (File(resolved).existsSync()) queue.add(resolved);
      }
    }
    return violations;
  }

  String? _resolve(String fromFile, String uri) {
    if (uri.startsWith('dart:')) return null;
    if (uri.startsWith('package:')) {
      final segments = uri.substring('package:'.length).split('/');
      final libDir = _workspacePackageLibs[segments.first];
      return libDir == null ? null : p.normalize(p.joinAll([libDir, ...segments.skip(1)]));
    }
    return p.normalize(p.join(p.dirname(fromFile), uri));
  }
}
