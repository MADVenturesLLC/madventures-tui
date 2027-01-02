import { readFileSync, realpathSync } from "node:fs";
import { arch, release } from "node:os";
import type { ObservedSurfaceFacts } from "@madventures/protocol";

export class HostFactError extends Error {
  constructor(readonly field: string) {
    super(`Host fact unavailable: ${field}`);
    this.name = "HostFactError";
  }
}

function required(field: string, read: () => string | undefined): string {
  try {
    const value = read();
    if (value !== undefined && value !== "") return value;
  } catch { /* Keep the underlying input out of the error. */ }
  throw new HostFactError(field);
}

export function parseOsRelease(text: string) {
  const fields = new Map<string, string>();
  for (const line of text.split("\n")) {
    const separator = line.indexOf("=");
    if (separator < 0) continue;
    const key = line.slice(0, separator);
    if (key === "NAME" || key === "VERSION_ID") {
      fields.set(key, line.slice(separator + 1).replace(/^"/, "").replace(/"$/, ""));
    }
  }
  return {
    os_name: required("os_name", () => fields.get("NAME")),
    os_version: required("os_version", () => fields.get("VERSION_ID")),
  };
}

function macVersion(field: string, flag: "-productVersion" | "-buildVersion"): string {
  return required(field, () => {
    const result = Bun.spawnSync(["/usr/bin/sw_vers", flag], { env: {}, stdout: "pipe", stderr: "pipe" });
    return result.exitCode === 0 ? result.stdout.toString().trim() : "";
  });
}

export function observeHostFacts(platform: string, environment: Record<string, string | undefined>) {
  if (platform !== "darwin" && platform !== "linux") return undefined;
  const term = required("term", () => environment.TERM);
  const shell = required("shell", () => environment.SHELL);
  const bun_path = required("bun_path", () => realpathSync(process.execPath));
  const common = {
    arch: required("arch", arch), bun_version: required("bun_version", () => Bun.version),
    bun_path, bun_sha256: required("bun_sha256", () => new Bun.CryptoHasher("sha256").update(readFileSync(bun_path)).digest("hex")),
    term, shell,
  };
  const host: ObservedSurfaceFacts["host"] = platform === "darwin" ? {
    ...common,
    macos_version: macVersion("macos_version", "-productVersion"),
    macos_build: macVersion("macos_build", "-buildVersion"),
  } : {
    ...common,
    ...parseOsRelease(required("os_name", () => readFileSync("/etc/os-release", "utf8"))),
    kernel_release: required("kernel_release", release),
  };
  return { host, hostCapabilities: { pty: true, processGroups: true, termination: true, timing: true } };
}
