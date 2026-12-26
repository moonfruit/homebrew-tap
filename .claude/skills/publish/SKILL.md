---
name: publish
description: >-
  Publish an already-edited moonfruit/tap formula or cask. Commit, push,
  open a PR, diagnose failed checks, automatically rerun transient failures
  until CI passes or needs intervention. On green, use `pr-pull` for bottled
  formulae and directly merge casks and formulae without bottles.
  Use for `$publish`, `/publish` or a request to ship an edited package in
  this tap. Use `rebuild` for a fresh bottle of an unchanged formula.
---

# publish — ship an edited formula or cask through CI

Start with the prepared formula or cask. Leave its version, URL, checksums
and implementation unchanged.

The argument is the package name (e.g. `rmux` for `Formula/rmux.rb`). If no name
was given, ask which package to publish.

## Error handling

Diagnose each failure before deciding to stop. Automatically retry the
failed operation when the evidence indicates a temporary problem that
another attempt can resolve with the same inputs. Reassess every attempt
without a fixed retry limit. Honor server retry delays and back off on
repeated service errors. Stop on user cancellation, an unexplained failure,
or a problem requiring changes to code, configuration, access or inputs.

For Git and GitHub writes, first check whether the operation already took
effect. Reuse an existing commit or PR and never duplicate a write whose
outcome is still unknown. For CI jobs use the procedure in step 6.
Only label or merge the same open PR after all applicable checks pass on the pushed SHA.

## Steps

Run everything from the tap root
(`/opt/homebrew/Library/Taps/moonfruit/homebrew-tap`). Let `<name>` be the
package name.

### 1. Identify the artifact and its change

Determine whether this is a formula or a cask by which file exists:

```bash
ls Formula/<name>.rb 2>/dev/null && echo FORMULA
ls Casks/<name>.rb Casks/**/<name>.rb 2>/dev/null && echo CASK
```

- `Formula/<name>.rb` exists → **formula**.
- `Casks/<name>.rb` (or under a subdir) exists → **cask**.
- Neither exists → STOP and report (check the name).

Confirm the working tree actually has the change to publish:

```bash
git status --porcelain
```

The target file must appear (as modified `M` or untracked `??`). If the working
tree is clean, STOP — there is nothing to publish; the file must be edited
first. If unrelated files are also dirty, note them and confirm with the user
before continuing — the tap convention is **one package per PR, single commit**.

### 2. Pre-commit checks

Catch anything CI would reject, locally and cheaply, before opening the PR:

```bash
brew style --fix moonfruit/tap/<name>
brew audit --strict --online moonfruit/tap/<name>   # add --new for a brand-new file
```

For a formula you may also run `brew test moonfruit/tap/<name>`, but a
source build can be slow — CI runs it regardless, so skipping it locally is
fine if it is too slow. Retry transient failures such as an upstream outage
during online audit. Resolve all checks before committing. Report any
remaining style, audit or test defect and stop.

### 3. Pick the version and branch

Read the version straight from the (edited) file so the commit and PR title
match what ships:

```bash
brew info --json=v2 moonfruit/tap/<name> | \
  jq -r '(.formulae[0].versions.stable // .casks[0].version)'
```

Call this `<version>`. Choose the branch:

- If you are on `main`, create a fresh branch (it carries the uncommitted change
  with it): `git checkout -b publish-<name>-<version>`.
- If you are already on a feature branch that holds this change (a common
  starting point), stay on it — do not switch.

### 4. Commit

Stage only the package change and its required metadata or README updates.
Keep both paths of a rename in the same commit.

```bash
git add Formula/<name>.rb        # or the Casks/ path
git commit -m "<name> <version>"
```

Use `<name> <version>` for a version bump or new file. For a non-version change
(e.g. fixing a `livecheck` or `uninstall`), use `<name>: <short change>` instead
— that is the tap's message convention.

### 5. Push and open the PR

In T3 Code use `pull_request_create` with base `main` and the release branch
as head. Outside T3 use the commands below.

```bash
git push -u origin <branch>
gh pr create --repo moonfruit/homebrew-tap --base main --head <branch> \
  --title "<name> <version>" \
  --body "Publish \`<name>\` <version>."
```

Record the PR number and the commit SHA you pushed (`git rev-parse HEAD`).

### 6. Watch CI

Apply the **publish** policy in the [shared PR CI instructions](../pr-ci.md)
on every attempt and watch wake. Automatically rerun eligible jobs, including
confirmed runner acquisition timeouts. Continue until the same SHA is green
(7a) or a failure needs intervention (7b).

### 7a. CI green → publish according to bottle requirements

Classify the PR's changed packages using the **pushed SHA**, even if the
local checkout has switched branches. Read `no_bottle_formulae.json` at that
SHA, e.g. `git show <pushed-sha>:no_bottle_formulae.json`. A listed or deleted
formula needs no bottle. Every other formula needs one, even when its
`bottle do` block is absent. For a rename use the destination path. Stop if
classification is uncertain or the PR mixes bottled and unbottled formulae.

Immediately before either action, including any retry, repeat the final
verification in step 6. Respect required reviews and merge protections.
If `pr-pull` is already present, check the publication status and avoid
starting a second release.

- **Only casks and/or formulae without bottles** — merge directly without
  `pr-pull`. In T3 Code use `pull_request_merge` with the PR number,
  `expectedHeadSha` set to the pushed SHA and `method: "squash"`. Outside T3
  use `gh pr merge <PR> --squash --delete-branch --match-head-commit <pushed-sha>`.
  For a multi-commit PR with one commit per package, use rebase instead of
  squash. Confirm the PR is merged before reporting success.
- **Bottled formulae, with or without casks** — add `pr-pull` once and let
  `publish.yml` publish the bottles, write checksums and merge. In T3 Code
  use `pull_request_update` with the PR number and `addLabels: ["pr-pull"]`.
  Outside T3 use `gh pr edit <PR> --add-label pr-pull`. Confirm the label,
  leave it in place and report publication as triggered until merge is verified.
  Never merge these PRs directly or toggle the label to restart publication.

Report the PR URL, CI result and action taken.

### 7b. Intervention required

Stop without labeling or merging. Report the PR URL, affected platform and
step (including a no-bottle `brew install` or `brew test`), the relevant log
lines or annotations, and why another attempt cannot resolve the issue or
the cause remains unclear. Ask how to proceed before modifying the package.
If a fix is authorized and pushed, record the new SHA and restart step 6.

## Notes

- One package per PR, single commit. Branch `publish-<name>-<version>` when
  starting from `main`; otherwise the current feature branch is fine.
- This skill never edits the package body or runs `brew bottle` locally.
- For re-bottling the same version (no content change), use the `rebuild` skill
  instead.
