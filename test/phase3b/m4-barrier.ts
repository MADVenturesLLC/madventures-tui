import { writeFileSync } from "node:fs";
import { join } from "node:path";
import { composeLiveSession } from "../../apps/madbridge/src/tui/live/composition";
import { prepareM2 } from "./m2-offline";

export async function observeBarrier() {
  const fixture = prepareM2("claude-code", false, "Founder close");
  try {
    writeFileSync(join(fixture.storageRootOverride, "sessions"), "offline obstruction");
    let presented = false;
    const result = await composeLiveSession({ ...fixture.start, present() { presented = true; } });
    if (result.exitCode === 0 && typeof result.close === "function") await result.close();
    return { code: result.exitCode, component: result.exitCode ? result.component : "", presented };
  } finally { fixture.dispose(); }
}
