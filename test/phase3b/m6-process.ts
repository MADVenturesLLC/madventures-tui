process.on("SIGTERM", () => process.exit(0));
process.stdin.resume();
process.stdout.write("ready\n");
