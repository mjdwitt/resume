# Resume repo — agent instructions

## PR workflow

After pushing commits to a PR or opening a new one:
1. Call `subscribe_pr_activity` for the PR so CI events wake this session
2. When the `Build PDF (PR)` check completes successfully, notify the user and link them to the draft release at `github.com/mjdwitt/resume/releases` (tagged `draft-{PR_NUMBER}-{DATE}`)
3. If the check fails, diagnose from the job logs and push a fix

## Build

Compile locally with:
```sh
xelatex cv_3.tex && xelatex cv_3.tex
```
Output: `cv_3.pdf`. Build artifacts (`*.aux`, `*.log`, `*.out`) and top-level PDFs are gitignored.
