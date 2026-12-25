import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/app/configuration/app_config.dart';

part 'network_status.g.dart';

/// Whether the TravLuv API is reachable.
///
/// connectivity_plus reports interface changes cheaply, but a connected Wi-Fi
/// can still have no internet. Reachability is therefore probed, only when the
/// interface changes, and against our own API instead of third-party hosts.
///
/// This drives the offline banner only. Requests are never blocked by it,
/// because the answer can be stale.
@Riverpod(keepAlive: true)
Stream<bool> isOnline(Ref ref) async* {
  final checker = InternetConnection.createInstance(
    useDefaultOptions: false,
    customCheckOptions: [
      InternetCheckOption(
        uri: Uri.parse('${ref.watch(appConfigProvider).apiBaseUrl}/health'),
        // Any HTTP answer proves that the server can be reached.
        responseStatusFn: (_) => true,
      ),
    ],
  );
  final connectivity = Connectivity();

  Future<bool> probe(List<ConnectivityResult> interfaces) async =>
      !interfaces.every((item) => item == ConnectivityResult.none) &&
      await checker.hasInternetAccess;

  yield await probe(await connectivity.checkConnectivity());
  yield* connectivity.onConnectivityChanged.asyncMap(probe).distinct();
}
