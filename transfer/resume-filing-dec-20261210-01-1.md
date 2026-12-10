STEP: resume the filing of DEC-20261210-01 under its Addendum 1. This is the Founder's signed resume message 1 for this filing session.

Your filing stands as you reported it. In CI run 48546236767 at your head a766483b651f90726de32b1a3f6b1b36ad2d9048, the job Verify (macOS) passed Typecheck, Test and Test (non-UTC timezone) and was then cancelled in its step Task 34 scripts (arch + phase3a) at its limit of 15 minutes, in attempt 1 and again in attempt 2, which the Founder started. On 2026-12-10 the Founder signed DEC-20261210-01 Addendum 1. Its B1 authorizes one further commit on docs/dec-20261210-01-filing: raise the time limits of three jobs, Verify from 10 to 20 minutes and Verify (macOS) from 15 to 30 in .github/workflows/verify.yml, and validate-code-review from 10 to 20 in .github/workflows/code-review.yml, and add the addendum. Every rule of your filing prompt stays in force, except where this message changes it. Read the addendum in full before you write anything.

FIRST
Run the identity checks of your filing prompt again: pwd, gh api user --jq .login, git config user.name and user.email, and the origin remote's scheme. Any difference is a stop. Confirm counts with /usr/bin/grep, as before. Your shell is zsh: run any check that uses a loop, an array or word splitting under /bin/bash -c, so that it does not fail in form as some of your first reads did.

PRECONDITIONS (verify each, and report each result)
1. git fetch origin main docs/dec-20261210-01-filing claude/awesome-cray-vqrzbt. You are on branch docs/dec-20261210-01-filing. HEAD and origin/docs/dec-20261210-01-filing both equal a766483b651f90726de32b1a3f6b1b36ad2d9048, and the working tree is clean. Report origin/main. It must be 998bf121e7b83aeca6ed9c84618ccc632760dc82, or a descendant whose changes since that commit touch no path under docs/decisions/ or .github/. Report every changed path.
2. Find the latest commit of origin/claude/awesome-cray-vqrzbt that touches transfer/DEC-20261210-01-addendum-1-job-time-limits.md with git log -1 --format=%H origin/claude/awesome-cray-vqrzbt -- transfer/DEC-20261210-01-addendum-1-job-time-limits.md, and report its full SHA. Call it the transfer commit you found. There the file has SHA-256 0982407ccddd3a5e9e15f0ef65ccfa74754331a317493bab134850b298d00071, 45 lines, 8,185 bytes and git blob ID 013610bc162739b2cccf9224487417867397946c. If no commit touches that path, or any value differs, stop.
3. Check the addendum with grep, and report each count: Status ISSUED; the signature (Michael Daley, the Date 2026-12-10, and the founder Actor-Id line); zero bare three-hyphen lines; zero lines ending in a space; zero tabs and zero carriage returns; zero square brackets; zero runs of two or more underscores; and the word DRAFT nowhere in capitals. It holds two characters outside ASCII: one section sign (U+00A7), in B4, and the em dash (U+2014) before the name in its signature.
4. On origin/main, docs/decisions/DEC-20261210-01-addendum-1-job-time-limits.md does not exist.
5. At a766483b651f90726de32b1a3f6b1b36ad2d9048:
   a. .github/workflows/verify.yml has SHA-256 39fb44de0e2d5d121f51b49907a215a1684b9c9c1ba938133e5c9ff594b1425a, 105 lines, 3,736 bytes and git blob ID f6672ea02e2c53f63311245fbd7eff9fa917cb14; .github/workflows/code-review.yml has SHA-256 b78324a5b7f60b07291bfc3fe40f8bb06b359ca3376be16fab056ae086717e36, 244 lines, 10,124 bytes and git blob ID e8ae8e831bc9160b3d28ab08d40a0e3469b63dc9.
   b. grep -n timeout-minutes over those two files lists exactly five lines: verify.yml line 19, timeout-minutes: 10, and line 71, timeout-minutes: 15; code-review.yml line 43, timeout-minutes: 10, line 88, timeout-minutes: 5, and line 235, timeout-minutes: 2; each indented by four spaces. Line 17 of verify.yml reads name: Verify, line 69 reads name: Verify (macOS), and line 41 of code-review.yml reads name: validate-code-review, each indented by four spaces. Quote all eight lines with their line numbers.

ALLOWED SCOPE
One new commit, whose parent is a766483b651f90726de32b1a3f6b1b36ad2d9048, with exactly three paths:
  docs/decisions/DEC-20261210-01-addendum-1-job-time-limits.md (new, byte for byte from its transfer blob)
  .github/workflows/verify.yml
  .github/workflows/code-review.yml
Before committing, git status --porcelain must list only those three paths.

THE CHANGE
Run exactly these three commands, from the clone's top folder:
/usr/bin/sed -i '' -e '19s/^    timeout-minutes: 10$/    timeout-minutes: 20/' -e '71s/^    timeout-minutes: 15$/    timeout-minutes: 30/' .github/workflows/verify.yml
/usr/bin/sed -i '' -e '43s/^    timeout-minutes: 10$/    timeout-minutes: 20/' .github/workflows/code-review.yml
git show TRANSFER_COMMIT:transfer/DEC-20261210-01-addendum-1-job-time-limits.md > docs/decisions/DEC-20261210-01-addendum-1-job-time-limits.md
In the third, write in place of TRANSFER_COMMIT the full SHA of the transfer commit you found in precondition 2.
Afterwards:
- The SHA-256 values are b79aec5cbb65fc9931f1dac385f6989cfa549412d48c719c65711db1f7bfda23 (verify.yml, 105 lines, 3,736 bytes, git blob ID 4ddb9ec515c7b2aeeda65f6f092bb38d29aa3c72) and 3849b9c50e367741dfd9868f8359b13ea79096a1f63fe4473d4ab46e66c6a9a4 (code-review.yml, 244 lines, 10,124 bytes, git blob ID 151b81b8079cb0e5b37ff025c4aa73e5feca50b5), and the addendum has the SHA-256 of precondition 2.
- grep -n timeout-minutes over the two workflows lists verify.yml line 19 with 20 and line 71 with 30, and code-review.yml line 43 with 20, line 88 with 5 and line 235 with 2.
- git diff --numstat of the two workflows prints 2 and 2 for verify.yml and 1 and 1 for code-review.yml: three lines removed and three added, each pair differing only in its number of minutes. Show that diff in full.
If any value differs, stop.

COMMIT
- Subject: ci: raise the CI job time limits, and file DEC-20261210-01 Addendum 1
- The body says:
  - the Founder signed DEC-20261210-01 Addendum 1 on 2026-12-10;
  - in CI run 48546236767 at a766483b651f90726de32b1a3f6b1b36ad2d9048, Verify (macOS) passed Typecheck, Test and Test (non-UTC timezone) and was cancelled at its limit of 15 minutes in its step Task 34 scripts (arch + phase3a), in attempt 1 and in attempt 2;
  - this commit raises the limit of Verify from 10 to 20 minutes and of Verify (macOS) from 15 to 30 in verify.yml, and of validate-code-review from 10 to 20 in code-review.yml, under B1 of the addendum, and changes no other line of those files;
  - it adds the addendum unchanged, from the transfer commit the session found, named by its full SHA;
  - nothing else changes.
  Then the Co-Authored-By line your tooling adds, and the three trailers of your filing prompt.
- As before:
  - run the CONTRIBUTING.md secret scan over the staged diff;
  - run the attribution-shaped-line grep on the commit message;
  - cmp the committed addendum against its transfer blob, and report that its blob ID equals 013610bc162739b2cccf9224487417867397946c;
  - report that git rev-parse HEAD^{tree} prints c7b2b1211629d61c901e8fb31191ba36f9b62047, and that git diff --name-status a766483b651f90726de32b1a3f6b1b36ad2d9048 HEAD lists exactly the three paths of ALLOWED SCOPE, the addendum added and the two workflows modified;
  - run .github/scripts/attribution-shape-check.sh in pr mode on the branch, from 998bf121e7b83aeca6ed9c84618ccc632760dc82 to the new head.
- Push with git push origin docs/dec-20261210-01-filing. Do not force-push. If the push is refused, stop and report the commit SHA and the error text.

PULL REQUEST 263, AFTER THE PUSH
- Change the title to: docs: file DEC-20261210-01 and Addendum 1 of DEC-20261201-01, enter H3, and raise three CI job time limits under DEC-20261210-01 Addendum 1
- Rewrite the body so that it describes the whole pull request:
  - both commits, with full SHAs;
  - the six paths and their committed SHA-256 values;
  - both rounds of preconditions with their results;
  - why the change of the limits was needed, quoting the annotation The job has exceeded the maximum execution time of 15m0s, and that the addendum amends C2 of the act;
  - verification, not-run items, deviations (those of your first round as before, then any of this round), not done, the governance-path sentence, now naming docs/decisions/ and .github/, the sentence that under B15 item 1 and C2 of DEC-20261210-01 M6's builder session starts only after this pull request merges, then the three trailers as the final paragraph.
  Remove the old body's sentence that this is a docs-only change that changes nothing else, its words that this change touches no code, and its statement that this pull request changes no workflow, and give the section headed Changes (one commit) a heading that names two commits. Write None of the three texts where the old body says Neither text. Keep that no test was run and nothing was installed. Keep the old body's other rules: zero square brackets, zero bare three-hyphen lines, the Claude Code line as plain text without a link, no reviewer login, and neither the login of Copilot's reviewer account nor that of the github-actions bot.
- Run the attribution-shaped-line grep and attribution-shape-check in prbody mode on the new body and title before you apply them. Apply them with gh api -X PATCH repos/MADVenturesLLC/madventures-tui/pulls/263 -f title=... -F body=@file. Report the body's SHA-256 as printed by gh api repos/MADVenturesLLC/madventures-tui/pulls/263 --jq .body | shasum -a 256.

THE JOBS
- Wait for Verify, Verify (macOS), tui-chaos (ubuntu-24.04), tui-chaos (macOS), attribution-shape, validate-code-review and code-review to complete on the new head. Check no more often than every two minutes, and for no more than 60 minutes in all. Report each name and conclusion, and each job's duration in seconds, from its started_at and completed_at as gh api repos/MADVenturesLLC/madventures-tui/actions/runs/ID/jobs prints them. For Verify (macOS), also report each step's name, conclusion and duration.
- Report CodeQL and every Analyze check, and fork-pr-notice, each with its conclusion.
- If a job fails or is cancelled, quote its first emitted ##[error] line, not a script line, and every annotation gh api repos/MADVenturesLLC/madventures-tui/check-runs/ID/annotations prints for it, and do nothing about it.
- Report the Cursor Security Agent check, if any, as before.
- The PR stays a draft. Do not re-run any job, mark it ready, merge, request a review, resolve threads, or post any comment.

STOP CONDITIONS
Return FOUNDER_DECISION_REQUIRED and do not improvise when any of these occurs. State what passed, what failed, what is unchanged, and the single next decision.
- An identity check fails, or gh returns 401.
- A precondition fails, or a hash, line count, byte count, blob ID, tree or commit differs.
- The sed leaves a different result, or any path outside the three of ALLOWED SCOPE would change.
- An attribution-shaped line cannot be rewrapped, or the secret scan finds a credential value.
- attribution-shape-check fails in pr or prbody mode.
- The push is refused.

FINAL REPORT (in this order)
1. The identity checks and the preconditions, each result with full SHAs, hashes, counts and quoted lines.
2. The commit:
   - its full SHA, its parent and its tree;
   - the three paths, the diff stat, and the full diff of the two workflows;
   - the cmp and blob-ID results;
   - the committed SHA-256 of all three files.
3. The attribution-shaped-line checks, the secret scan, and attribution-shape-check in pr and prbody modes.
4. Pull request 263:
   - its head SHA, state and new title;
   - the body's SHA-256 and its count of square brackets;
   - each job with its conclusion and duration, the steps of Verify (macOS), and any quoted line and annotation.
5. Deviations from this message, or the word none.
6. The single next decision for the Founder: marking the PR ready with the guarded command of DEC-20261015-05 B4, before the act naming this pull request's exact head that lets it merge.
