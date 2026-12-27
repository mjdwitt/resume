# Resume repo — agent instructions

## PR workflow

After pushing commits to a PR or opening a new one:
1. Call `subscribe_pr_activity` for the PR so CI events wake this session
2. When the `Build PDF (PR)` check completes successfully, notify the user and link them to the draft release at `github.com/mjdwitt/resume/releases` (tagged `draft-{PR_NUMBER}`)
3. If the check fails, diagnose from the job logs and push a fix

Each successful build also embeds the rendered resume in the PR description, inside a bot-managed `resume-preview` HTML-comment block. Don't write those marker strings in the description yourself.

Builds run one at a time per PR: a newer push cancels the build still in progress, so only the latest commit gets a draft release.

## Promoting a draft

Tailored resumes live on long-lived `variant/<name>` branches. Only those can be promoted, and they are never merged into main (the "Not a variant branch" check fails on them).

Comment `/promote` on a PR (as owner/member/collaborator), or run the "Promote draft release" workflow manually with the PR number, to turn its `draft-{PR_NUMBER}` into a permanent, non-latest release tagged `{branch-slug}-{YYYY-MM-DD}` with `resume-{branch-slug}.pdf` and `.svg`. It publishes the reviewed draft's assets without rebuilding, refuses if the branch has moved since that build, and replaces a same-day promotion. Unpromoted drafts are overwritten on each push and deleted when the PR closes.

## Build

Compile locally with:
```sh
xelatex cv_3.tex && xelatex cv_3.tex
```
Output: `cv_3.pdf`. Build artifacts (`*.aux`, `*.log`, `*.out`) and top-level PDFs are gitignored.
