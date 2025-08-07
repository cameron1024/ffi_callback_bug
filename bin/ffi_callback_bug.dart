import 'package:ffi_callback_bug/ffi_callback_bug.dart';

Future<void> main(List<String> arguments) async {
  final lib = await Lib.open();

  lib.spawnCaller(0, (thread, count) {
    print("thread $thread - $count");
  });

  await Future.delayed(Duration(seconds: 5));

  for (final i in Iterable.generate(10)) {
    lib.spawnCaller(i + 1, (thread, count) {
      print("thread $thread - $count");
    });
  }

  await Future.delayed(Duration(seconds: 5));

  for (final i in Iterable.generate(100)) {
    lib.spawnCaller(i + 11, (thread, count) {
      print("thread $thread - $count");
    });
  }
}
