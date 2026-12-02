import { expect, test } from "bun:test";
import { latestFreshRecord, writeCapabilityRecord } from "../src/capability-store";
import { capability } from "../../../test/phase3b/h3-capability";
import { privateFixture } from "../../../test/phase3b/h3-fixture";

test("Linux selection distinguishes two binary hashes sharing 63 digits", () => {
  const fixture = privateFixture();
  try {
    const root = fixture.env.MADV_STORAGE_DIR;
    const older = capability();
    const newer = capability({ binary_sha256: "a".repeat(63) + "b",
      evaluated_at: "2026-09-02T00:00:00.000Z", expires_at: "2026-10-02T00:00:00.000Z" });
    for (const record of [older, newer]) writeCapabilityRecord(root, fixture.work, fixture.work, record);
    for (const record of [older, newer]) {
      const observed = { binary_sha256: record.binary_sha256, cli_version: record.cli_version, host: record.host };
      expect(latestFreshRecord(root, fixture.work, fixture.work, record.surface, newer.evaluated_at, observed)).toEqual(record);
    }
  } finally { fixture.dispose(); }
});
