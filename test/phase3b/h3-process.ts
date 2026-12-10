// This private group leader has no descendants. Its parent owns its stdin.
if (import.meta.main) {
  process.stdin.resume();
  process.stdout.write("ready\n");
}
