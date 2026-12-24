import { createHash } from "node:crypto";
import { writeFileSync } from "node:fs";
import { isAbsolute, join } from "node:path";
import { observeAllHostDrains } from "../../test/phase3b/m6-close-observation";
import { observeBoundedIteratorClose } from "../../test/phase3b/m6-iterator-observation";
import { observeFailedDrain } from "../../test/phase3b/m6-termination-observation";

const output = process.argv[2];
if (process.argv.length !== 3 || !output || !isAbsolute(output)) {
  throw new Error("An absolute evidence output directory is required");
}

const transcripts = [
  ["close-active-drains.json", await observeAllHostDrains()],
  ["terminator-stream-rejection.json", {
    direct: await observeFailedDrain("direct"),
    founder: await observeFailedDrain("founder"),
  }],
  ["terminator-iterator-close.json", await observeBoundedIteratorClose()],
] as const;

const manifest: string[] = [];
for (const [filename, transcript] of transcripts) {
  const content = JSON.stringify(transcript, null, 2) + "\n";
  const digest = createHash("sha256").update(content).digest("hex");
  writeFileSync(join(output, filename), content, { flag: "wx", mode: 0o600 });
  manifest.push(digest + "  " + filename);
}
writeFileSync(join(output, "SHA256.txt"), manifest.join("\n") + "\n", { flag: "wx", mode: 0o600 });
