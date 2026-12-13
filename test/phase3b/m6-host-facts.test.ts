import { expect, test } from "bun:test";
import { readFileSync, realpathSync } from "node:fs";
import { arch } from "node:os";
import { HostFactError, observeHostFacts, parseOsRelease } from "../../apps/madbridge/src/commands/host-facts";

const environment = { TERM: "synthetic-terminal", SHELL: "/synthetic/shell" };

test("Running-platform host facts use the Bun binary and the correct OS sources", () => {
  const observed = observeHostFacts(process.platform, environment);
  expect(observed).toBeDefined();
  const { host, hostCapabilities } = observed!;
  const path = realpathSync(process.execPath);
  expect(host).toMatchObject({
    arch: arch(), bun_version: Bun.version, bun_path: path,
    bun_sha256: new Bun.CryptoHasher("sha256").update(readFileSync(path)).digest("hex"),
    term: environment.TERM, shell: environment.SHELL,
  });
  expect(hostCapabilities).toEqual({ pty: true, processGroups: true, termination: true, timing: true });
  const nonempty = (field: string | undefined) => {
    expect(field).toBeDefined();
    expect(field).not.toBe("");
    expect(field).toBe(field!.trim());
  };
  if (process.platform === "darwin") {
    nonempty(host.macos_version);
    nonempty(host.macos_build);
    expect(host.macos_version).toMatch(/^\d+\.\d+(?:\.\d+)?$/);
    expect(host.macos_build).toMatch(/^\d+[A-Z]\d+[a-z]?$/);
    expect(host.os_name).toBeUndefined();
    expect(host.os_version).toBeUndefined();
    expect(host.kernel_release).toBeUndefined();
  } else {
    expect(process.platform).toBe("linux");
    nonempty(host.os_name);
    nonempty(host.os_version);
    nonempty(host.kernel_release);
    expect(host.kernel_release).toMatch(/^\d+\.\d+/);
    expect(host.macos_version).toBeUndefined();
    expect(host.macos_build).toBeUndefined();
  }
});

test("Unsupported host platform returns no facts and reads nothing", () => {
  expect(observeHostFacts("unsupported", environment)).toBeUndefined();
  expect(observeHostFacts("unsupported", {
    get TERM(): string { throw new Error("unexpected environment read"); },
    get SHELL(): string { throw new Error("unexpected environment read"); },
  })).toBeUndefined();
});

test("The os-release parser preserves the last exact assignments and rejects missing fields", () => {
  expect(parseOsRelease([
    "# synthetic fixture", "", "NAME=first", "VERSION_ID=1", "VERSION=ignored",
    'NAME="second = name"', 'VERSION_ID="2.0"', "",
  ].join("\n"))).toEqual({ os_name: "second = name", os_version: "2.0" });
  expect(parseOsRelease("NAME=synthetic\nVERSION_ID=3=4\n")).toEqual({ os_name: "synthetic", os_version: "3=4" });
  for (const [text, field] of [
    ["VERSION_ID=1", "os_name"], ['NAME=""\nVERSION_ID=1', "os_name"],
    ["NAME=synthetic\nVERSION=ignored", "os_version"], ['NAME=synthetic\nVERSION_ID=""', "os_version"],
  ] as const) {
    let failure;
    try { parseOsRelease(text); } catch (error) { failure = error; }
    expect(failure).toBeInstanceOf(HostFactError);
    expect(failure).toHaveProperty("field", field);
  }
});
