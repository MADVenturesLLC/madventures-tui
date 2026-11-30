import { expect, test } from "bun:test";
import { observeApprovalResolution } from "./m4-approval";

test("A legal missing approval writes no ledger row and earlier refusals keep their code", async () => {
  const result = await observeApprovalResolution();
  expect(result.pending).toBe(0);
  expect(result.legal).toBe("approval_not_pending");
  expect(result.rows[1]).toBe(result.rows[0]!);
  expect(result.wrongSession).toBe("session_mismatch");
  expect(result.rows[2]).toBe(result.rows[0]!);
  expect(result.heads[0]).toBeTruthy();
  expect(new Set(result.heads).size).toBe(1);
  expect(result.phase).toBe("active");
}, 20000);
