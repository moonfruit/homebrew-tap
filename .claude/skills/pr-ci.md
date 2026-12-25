# Wait for PR CI in moonfruit/homebrew-tap

Use the PR number and pushed SHA recorded by the calling skill. Apply this
procedure only to PR checks before labeling or merging. Never rerun the
publication workflow or push another commit to obtain a runner.

## Decide on every attempt

1. Read the open PR's **current head and all checks**. Stop if the PR closed,
   the SHA changed, or the user stopped the task. Use the latest result for
   each job, including successes retained from previous attempts.
2. Inspect **every** failed, timed-out or cancelled check. Only a completed
   job with an explicit runner assignment error from GitHub qualifies,
   e.g. `The job was not acquired by Runner of type hosted even after multiple attempts`.
   Check the job's annotations when there is no log. Where job metadata is
   available, confirm an unassigned runner (`runner_id` zero or null) and
   `steps: []`. A queue delay, capacity warning or cancellation alone is
   insufficient. **Stop on any other failure**, even alongside a qualifying
   timeout. This includes a step timeout, manual or fail-fast cancellation,
   and an unknown cause.
3. If checks are registering, queued or running, keep waiting. A local watch
   timeout only interrupts observation. Never rerun an active job or treat
   missing or incomplete checks as success.
4. If the only failures are confirmed runner timeouts, recheck the open PR,
   SHA and job identities immediately before retrying. Request a rerun only
   for the affected jobs, at most once per job ID and attempt. Resume
   watching and return to step 1 on each new attempt, **with no local retry limit**.
   If the old result is still visible or a rerun is already underway, wait
   for the new attempt. If GitHub refuses the rerun (e.g. permissions or
   platform limit), stop and report the error.
5. Return success only after a fresh read confirms the same open PR and SHA,
   the complete `brew test-bot` matrix passed and all other applicable checks
   passed. Ignore intentionally skipped, inapplicable checks. Only then
   continue the calling skill's label or merge step.

## Use the host's PR tools

- **T3 Code** — use `pull_request_read` with `include: ["checks"]`, then
  `ci_logs` with the exact check name. Inspect the scheduler detail even if
  GitHub returned no job log. Use `ci_rerun` with the PR number and exact
  `check` name. Verify the returned `rerun` flag and detail. Refresh before
  acting on another job in the same run. When waiting, use `watch_pull_request`
  and end the turn. On wake, resume at step 1 with the existing watch.
  Do not poll or re-register it. Use `unwatch_pull_request` before final handback.
- **Without native PR tools** — use `gh pr view <PR> --json state,headRefOid,statusCheckRollup`
  and `gh pr checks <PR> --watch --interval 30`. Resume an interrupted watch
  or retry if checks have yet to register. Inspect individual conclusions
  even if the command exits zero. For the affected run, get the latest jobs
  with `gh api repos/{owner}/{repo}/actions/runs/<run-id>/jobs --paginate`.
  Match the check by name and SHA, then read
  `gh api "<check_run_url>/annotations"` using that job's `check_run_url`.
  Use `gh run rerun --job <job-id>` with the job's API `id`. For multiple
  qualifying jobs in one run, use `gh run rerun <run-id> --failed` once
  only after verifying every unsuccessful job in that run qualifies.
