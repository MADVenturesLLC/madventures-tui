import { expect, test } from "bun:test";
import { founderLocalControls, noApprovalControls, pendingControls } from "./m4-guard";

function checkEmpty(step: Awaited<ReturnType<typeof founderLocalControls>>) {
  expect(step.decision).toBe(false);
  expect(step.resolutions).toEqual([]);
  expect(step.seats).toEqual([0, 0, 0]);
  expect(step.requests).toEqual([]);
  expect(step.pickerOpened).toBe(true);
  expect(step.pickerClosed).toBe(true);
  expect(step.pinned).toBe(true);
}

test("Approvals outside governance are inert and a bound approval uses only the callback", async () => {
  for (const key of ["y", "n"] as const) {
    const outcome = await pendingControls(false, key);
    for (const other of outcome.outside) {
      expect(other.resolutions).toBe(0);
      expect(other.requests).toBe(0);
      expect(other.visible).toBe(true);
    }
    expect(outcome.armed).toBe(true);
    expect(outcome.resolutions).toEqual([key === "y" ? "accept" : "reject"]);
    expect(outcome.resolutionRequests).toEqual([]);
  }
  checkEmpty(await founderLocalControls());
}, 20000);

test("An incident disarms the pending decision and takes precedence", async () => {
  const outcome = await pendingControls(true);
  expect(outcome.armed).toBe(true);
  expect(outcome.incident).toBe(true);
  expect(outcome.decision).toBe(false);
  expect(outcome.resolutions).toEqual([]);
  expect(outcome.resolutionRequests).toEqual([]);
  checkEmpty(await founderLocalControls());
}, 20000);

test("Empty approvals leave both keys inert with the test and founder clients", async () => {
  checkEmpty(await noApprovalControls());
  checkEmpty(await founderLocalControls());
}, 20000);

test("Catalog and seat actions stay local with the test and founder clients", async () => {
  checkEmpty(await noApprovalControls());
  checkEmpty(await founderLocalControls());
}, 20000);
