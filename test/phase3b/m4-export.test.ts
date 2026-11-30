import { expect, test } from "bun:test";
import { observeSanitizedExport } from "./m4-export";

test("Evidence from the composed runtime redacts the synthetic canary in every file", async () => {
  const observation = await observeSanitizedExport();
  expect(observation.sent).toBe(true);
  expect(observation.sourceContains).toBe(true);
  expect(observation.exitCode).toBe(0);
  expect(observation.files.map(file => file.name)).toEqual(["README.txt", "ledger-sanitized.json", "manifest.json"]);
  expect(observation.files.filter(file => file.containsCanary).map(file => file.name)).toEqual([]);
  expect(observation.files.find(file => file.name === "ledger-sanitized.json")?.replaced).toBe(true);
}, 20000);
