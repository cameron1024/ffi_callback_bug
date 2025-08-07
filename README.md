# Reproduction for Dart FFI Callback deadlock bug

Steps:

- `(cd rust_core && cargo build --release)`
- `dart run` (JIT mode)
- `dart compile exe bin/ffi_callback_bug && bin/ffi_callback_bug.exe` (AOT mode)

On my machine, JIT mode works fine. AOT mode works while there is one thread,
but hangs when 10 threads are spawned.
