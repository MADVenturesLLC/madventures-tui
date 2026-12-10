import { expect, test } from "bun:test";
import {
  CapabilityRecordError, capabilityRecordFilename, evaluateCapabilityFreshness, parseCapabilityRecord,
  type CapabilityRecordV1, type ObservedSurfaceFacts,
} from "../src/capability-record";
import { capability, linuxHost, macHost } from "../../../test/phase3b/h3-capability";

test("Linux records reject a non-enumerable macOS host field", () => {
  const host = { ...linuxHost };
  Object.defineProperty(host, "macos_build", { value: "fixture-build", enumerable: false });
  expect(() => parseCapabilityRecord({ ...capability(), host })).toThrow(CapabilityRecordError);
});

test("Mixed Linux and macOS observations make a macOS record stale", () => {
  const record = capability({ host: macHost });
  const observed = { binary_sha256: record.binary_sha256, cli_version: record.cli_version,
    host: { ...macHost, os_name: linuxHost.os_name } } as unknown as ObservedSurfaceFacts;
  expect(evaluateCapabilityFreshness(record, record.evaluated_at, observed)).toEqual({ fresh: false, reason: "host_changed" });
});

test("Linux filenames reject empty and non-string host values", () => {
  const record = capability();
  for (const field of Object.keys(linuxHost)) {
    for (const invalid of ["", 7, null, undefined]) {
      const host = { ...linuxHost, [field]: invalid } as CapabilityRecordV1["host"];
      expect(() => capabilityRecordFilename({ ...record, host })).toThrow(CapabilityRecordError);
    }
  }
});

test("Filename construction reads record.host once", () => {
  const record = capability();
  let reads = 0;
  const name = capabilityRecordFilename({ ...record, get host() { reads++; return linuxHost; } });
  expect(reads).toBe(1);
  expect(name).toBe(capabilityRecordFilename(record));
});

test("Filename construction reads each Linux host value once", () => {
  const reads = new Map<string, number>();
  const host = { ...linuxHost };
  for (const [field, value] of Object.entries(linuxHost)) {
    Object.defineProperty(host, field, { enumerable: true, get() {
      reads.set(field, (reads.get(field) ?? 0) + 1);
      return value;
    } });
  }
  const record = capability();
  const name = capabilityRecordFilename({ ...record, host });
  for (const field of Object.keys(linuxHost)) expect(reads.get(field)).toBe(1);
  expect(name).toBe(capabilityRecordFilename(record));
});

test("Valid macOS and Linux records keep their filenames", () => {
  const record = capability();
  const mac = capability({ host: macHost });
  expect(capabilityRecordFilename(mac)).toBe("2026-09-01T00:00:00.000Z-aaaaaaaaaaaa.json");
  expect(capabilityRecordFilename(record)).toBe("2026-09-01T00:00:00.000Z-" + "a".repeat(64)
    + "-linux-3b77cf2a5a57c8457e1d9da40f1224ff76053dfd4a376abb4784e9dcb58de0b1.json");
});
