import { expect, test } from "bun:test";
import { readFileSync } from "node:fs";
import ts from "typescript";
import { makeStreamingFixtureSubscribe } from "../../apps/madbridge/src/fixture/harness";
import { clientSnapshotToProjection } from "../../apps/madbridge/src/tui/live/projection";
import { paneSnapshot } from "./pane-client";

function fixtureExecutionIds() {
  const path = new URL("../../apps/madbridge/src/tui/main.tsx", import.meta.url);
  const source = ts.createSourceFile("main.tsx", readFileSync(path, "utf8"), ts.ScriptTarget.Latest, true, ts.ScriptKind.TSX);
  const make = source.statements.find(node => ts.isFunctionDeclaration(node) && node.name?.text === "makeFixtureSnapshot");
  if (!make || !ts.isFunctionDeclaration(make) || !make.body) throw new Error("Missing fixture constructor");
  const byName = new Map<string, string>();
  let participants: readonly string[] = [];
  for (const statement of make.body.statements) {
    if (ts.isVariableStatement(statement)) {
      for (const declaration of statement.declarationList.declarations) {
        if (!ts.isIdentifier(declaration.name) || !declaration.initializer || !ts.isObjectLiteralExpression(declaration.initializer)) continue;
        for (const prop of declaration.initializer.properties) {
          if (ts.isPropertyAssignment(prop) && prop.name.getText(source) === "execution_id" && ts.isStringLiteral(prop.initializer)) {
            byName.set(declaration.name.text, prop.initializer.text);
          }
        }
      }
    }
    if (ts.isReturnStatement(statement) && statement.expression && ts.isObjectLiteralExpression(statement.expression)) {
      for (const prop of statement.expression.properties) {
        if (ts.isPropertyAssignment(prop) && prop.name.getText(source) === "executions" && ts.isArrayLiteralExpression(prop.initializer)) {
          participants = prop.initializer.elements.map(item => item.getText(source));
        }
      }
    }
  }
  return participants.map(name => {
    const id = byName.get(name);
    if (id === undefined) throw new Error("Fixture participant has no execution ID");
    return id;
  }).sort();
}

test("Both streamed fixture actors belong to the snapshot executions", async () => {
  const snapshotIds = fixtureExecutionIds();
  const base = clientSnapshotToProjection(paneSnapshot());
  const actors = new Set<string>();
  const both = Promise.withResolvers<void>();
  const stop = makeStreamingFixtureSubscribe(base)(snapshot => {
    for (const row of snapshot.eventLog) actors.add(row.actor);
    if (actors.size === 2) both.resolve();
  });
  try {
    await both.promise;
    expect(snapshotIds).toHaveLength(2);
    expect([...actors].sort()).toEqual(snapshotIds);
  } finally { stop(); }
});
