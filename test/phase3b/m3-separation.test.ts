import { expect, test } from "bun:test";
import { readdirSync, readFileSync } from "node:fs";
import { join, relative } from "node:path";
import ts from "typescript";

const root = join(import.meta.dir, "../..");

function* sources(directory: string): Generator<string> {
  for (const entry of readdirSync(directory, { withFileTypes: true })) {
    if (["node_modules", "test", "tests", "dist", ".git"].includes(entry.name)) continue;
    const file = join(directory, entry.name);
    if (entry.isDirectory()) yield* sources(file);
    else if (/\.[cm]?[jt]sx?$/.test(entry.name) && !/\.(test|spec)\./.test(entry.name)) yield file;
  }
}

test("production imports no private broker test seam", () => {
  const offenders: string[] = [];
  const target = /(?:^|\/)(?:in-process-client|pty-host-supervisor)(?:\.[cm]?[jt]s)?$/;
  for (const dir of ["apps", "packages"]) {
    for (const path of sources(join(root, dir))) {
      const source = readFileSync(path, "utf8");
      if (!source.includes("in-process-client") && !source.includes("pty-host-supervisor")) continue;
      const tree = ts.createSourceFile(path, source, ts.ScriptTarget.Latest, true);
      for (const node of tree.statements) {
        if (!ts.isImportDeclaration(node) && !ts.isExportDeclaration(node)) continue;
        if (!node.moduleSpecifier || !ts.isStringLiteral(node.moduleSpecifier) || !target.test(node.moduleSpecifier.text)) continue;
        const bindings = ts.isImportDeclaration(node) ? node.importClause?.namedBindings : node.exportClause;
        if (!bindings || ts.isNamespaceImport(bindings) || ts.isNamespaceExport(bindings) ||
            bindings.elements.some(e => /^(unsafeTestOnly)|ForTest$/.test((e.propertyName ?? e.name).text))) {
          offenders.push(relative(root, path));
        }
      }
    }
  }
  expect(offenders).toEqual([]);
});
