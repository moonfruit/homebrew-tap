# Wait for PR CI in moonfruit/homebrew-tap

Use the PR number and pushed SHA recorded by the calling skill. Apply this
procedure only to PR checks before labeling or merging. Never rerun the publication
workflow or push another commit to restart CI.

## Decide whether a rerun can help

Use the check's logs, annotations and scheduler details to identify the
cause. A failure, cancellation, timeout or empty log alone is inconclusive.

- **Both skills** retry confirmed runner acquisition timeouts. Look for
  GitHub's assignment error, e.g. `The job was not acquired by Runner of type hosted even after multiple attempts`.
  When available, verify an unassigned runner (`runner_id` zero or null)
  and `steps: []`. A capacity warning alone is insufficient.
- **publish** also retries other transient failures when the evidence
  indicates rerunning the unchanged job can fix them. Examples include
  a hosted runner losing contact, a connection reset during a download,
  a registry returning 503, or a temporary rate limit with a reset time.
  Respect any retry delay. A job that already started can qualify here.
  Reassess the cause each time, even if the same job failed before.
- **rebuild** only retries the confirmed acquisition timeouts above.

Stop on a substantive audit finding, checksum mismatch, compilation error,
failed assertion, permissions problem, manual cancellation or unknown cause.
For `publish`, a fail-fast cancellation can be retried alongside its cause
only when the evidence explicitly links it to a retryable job. A step
timeout needs independent evidence of a transient cause.

## Decide on every attempt

1. Read the open PR's **current head and all checks**. Stop if the PR closed,
   the SHA changed, or the user stopped the task. Use the latest result for
   each job, including successes retained from previous attempts.
2. Diagnose **every** completed failure, timeout and cancellation using the
   calling skill's policy above. Check annotations when there is no log.
   If any failure needs intervention, stop before retrying, labeling or merging,
   even when another job is retryable.
3. If checks are registering, queued or running, keep waiting. A local watch
   timeout only interrupts observation. Never rerun an active job or treat
   missing or incomplete checks as success.
4. If all failures qualify, recheck the open PR, SHA and job identities
   immediately before each rerun. Automatically rerun only affected jobs.
   Allow at most one accepted rerun per job ID and attempt. If the prior
   result is still visible or a rerun may already be underway, reconcile
   the attempt status before sending another request. Resume watching and
   return to step 1 on every new attempt **without a retry cap**. For
   `publish`, retry transient API errors after backoff. Stop and report
   a blocked rerun such as a permissions denial or a hard platform limit.
5. Return success only after a fresh read confirms the same open PR and SHA,
   the complete job matrix defined by `.github/workflows/tests.yml` and all
   other applicable checks have passed. The no-bottle path runs different
   steps within the same matrix. Ignore intentionally skipped, inapplicable
   checks. Only then continue the calling skill's label or merge step.

## Use the host's PR tools

- **T3 Code** — use `pull_request_read` with `include: ["checks"]`. Follow
  `passedAndSkippedRunsCursor` when present to verify the full matrix.
  Use `ci_logs` with the exact check name. Inspect the scheduler detail even if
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
  Match the check by name and SHA, inspect the failed log with
  `gh run view --job <job-id> --log-failed`, then read
  `gh api "<check_run_url>/annotations"` using that job's `check_run_url`.
  Use `gh run rerun --job <job-id>` with the job's API `id`. For multiple
  qualifying jobs in one run, use `gh run rerun <run-id> --failed` once
  only after verifying every unsuccessful job in that run qualifies.
