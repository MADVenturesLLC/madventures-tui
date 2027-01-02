import { expect, test } from "bun:test";
import { malformedObservation } from "./malformed-observation";
import { transportSurfaces } from "./transport";

test("malformed payloads and unknown tags interrupt each live monitor without client bytes", async () => {
  for (const surface of transportSurfaces) {
    for (const fault of ["payload", "unknown"] as const) {
      const result = await malformedObservation(surface, fault);
      expect(result.active).toBe("active");
      expect(result.decodeError).toBe(fault === "payload"
        ? "MalformedFrameError: ready carries no payload" : "MalformedFrameError: unknown fact tag 255");
      expect(result.cause).toBe(surface + (surface === "claude-code" ? " attestation_malformed" : " identity_mismatch"));
      if (surface === "madv-surface") expect(result.parserReason).toBe("malformed_stream");
      expect(result.interruptions).toEqual(["identity_mismatch"]);
      expect(result.endPhase).toBe("closing");
      expect(result.eventTypes).toContain("session_closing");
      expect(result.eventTypes).not.toContain("session_closed");
      expect(result.frames).toEqual([[32, 9]]);
    }
  }
}, 30000);
