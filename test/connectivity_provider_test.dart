import 'package:flutter_test/flutter_test.dart';
import 'package:flashmind/providers/connectivity_provider.dart';

void main() {
  group('ConnectivityProvider', () {
    test('status awal online dan tidak menampilkan banner pulih', () {
      final provider = ConnectivityProvider(
        checker: () async => true,
        autoStart: false,
      );
      addTearDown(provider.dispose);

      expect(provider.isOnline, isTrue);
      expect(provider.isOffline, isFalse);
      expect(provider.showBackOnlineBanner, isFalse);
    });

    test('berubah ke offline saat pengecekan koneksi gagal', () async {
      final provider = ConnectivityProvider(
        checker: () async => false,
        autoStart: false,
      );
      addTearDown(provider.dispose);

      await provider.checkNow();

      expect(provider.isOnline, isFalse);
      expect(provider.isOffline, isTrue);
      expect(provider.showBackOnlineBanner, isFalse);
    });

    test('menampilkan banner pulih sementara saat kembali online', () async {
      var connected = false;
      final provider = ConnectivityProvider(
        checker: () async => connected,
        backOnlineDuration: const Duration(milliseconds: 50),
        autoStart: false,
      );
      addTearDown(provider.dispose);

      await provider.checkNow();
      expect(provider.isOffline, isTrue);

      connected = true;
      await provider.checkNow();
      expect(provider.isOnline, isTrue);
      expect(provider.showBackOnlineBanner, isTrue);

      await Future<void>.delayed(const Duration(milliseconds: 80));
      expect(provider.showBackOnlineBanner, isFalse);
    });
  });
}
