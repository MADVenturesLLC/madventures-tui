import { mkdirSync, mkdtempSync, realpathSync, rmSync, writeFileSync } from "node:fs";
import { userInfo } from "node:os";
import { join } from "node:path";

export function privateFixture() {
  const root = realpathSync(mkdtempSync(join(userInfo().homedir, ".madbridge-h3-")));
  const folder = (name: string) => {
    const path = join(root, name);
    mkdirSync(path, { mode: 0o700 });
    return path;
  };
  const work = folder("work"), config = folder("config"), managed = folder("managed");
  const env = { HOME: root, PATH: folder("bin"), TMPDIR: folder("temp"), MADV_STORAGE_DIR: folder("storage") };
  return { root, work, config, managed, env, dispose: () => rmSync(root, { recursive: true, force: true }) };
}

export function transcript<T>(directory: string, filename: string, observation: T): T {
  writeFileSync(join(directory, filename), JSON.stringify(observation) + "\n", { mode: 0o600 });
  return observation;
}
