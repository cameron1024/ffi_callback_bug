import 'dart:ffi';
import 'dart:io';

typedef _SpawnDart = void Function(int, Pointer<NativeFunction<_CallbackRust>>);
typedef _SpawnRust =
    Void Function(Uint64, Pointer<NativeFunction<_CallbackRust>>);

typedef CallbackDart = void Function(int, int);
typedef _CallbackRust = Void Function(Uint64, Uint64);

class Lib {
  final DynamicLibrary _dynamicLibrary;
  Lib._(this._dynamicLibrary);

  static Future<Lib> open() async {
    final result = await Process.run("git", ["rev-parse", "--show-toplevel"]);
    final base = (result.stdout as String).trim();
    final lib = DynamicLibrary.open(
      "$base/rust_core/target/release/librust_core.dylib",
    );

    return Lib._(lib);
  }

  void spawnCaller(int id, CallbackDart callback) {
    final function = _dynamicLibrary.lookupFunction<_SpawnRust, _SpawnDart>(
      "spawn_caller",
    );

    final nativeCallable = NativeCallable<_CallbackRust>.listener(callback);

    function(id, nativeCallable.nativeFunction);
  }
}
