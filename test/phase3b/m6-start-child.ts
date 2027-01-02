import { readdirSync } from "node:fs";
import { join } from "node:path";
import { runCli } from "../../apps/madbridge/src/cli";

let unexpectedSpawns = 0;
const refuseSpawn = () => {
  unexpectedSpawns++;
  throw new Error("unexpected child from start");
};
Bun.spawn = refuseSpawn;
Bun.spawnSync = new Proxy(Bun.spawnSync, {
  apply(target, receiver, args) {
    const [command] = args;
    if (Array.isArray(command) && command.length === 2 && command[0] === "/usr/bin/sw_vers"
        && (command[1] === "-productVersion" || command[1] === "-buildVersion")) {
      return Reflect.apply(target, receiver, args);
    }
    return refuseSpawn();
  },
});
const [root, ...args] = process.argv.slice(2);
if (root === undefined) throw new Error("missing disposable root");
const paths = () => readdirSync(root, { withFileTypes: true, recursive: true })
  .map(entry => join(entry.parentPath, entry.name)).sort();
const before = paths();
const result = await runCli(args, { cwd: process.cwd(), stdin: "" });
const pathsChanged = JSON.stringify(before) !== JSON.stringify(paths());
process.stdout.write(JSON.stringify({ result, unexpectedSpawns, pathsChanged }));
