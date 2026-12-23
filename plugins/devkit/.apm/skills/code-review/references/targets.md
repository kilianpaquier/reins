# Targets

Read every file at the target's version, and never switch branches or check out a commit for it, so that the working tree stays as it was.

## No target

- Review the current branch's changes since `git merge-base HEAD <base>`, up to the working tree, with `git diff <merge-base>`.
- Add the untracked files to the review (`git ls-files --others --exclude-standard`).
- Take as `<base>` the first ref that exists in this order: `origin/HEAD`, the local default branch, the upstream branch.
- Try `origin/HEAD` first as `<base>`, since the local default branch may have unpushed commits and the upstream may equal HEAD.
- Take `origin/<name>` as `<base>` if neither `origin/HEAD`, a local default branch nor an upstream exists, from the `ref: refs/heads/<name>` line of `git ls-remote --symref origin HEAD`.
- Take as `<base>`, as a last resort, the first of `origin/main` and `origin/master` that exists.
- End the review of an empty diff with "nothing to review".

## Merge or pull request

- Read the diff, description and head commit of the change request with read-only `glab` or `gh` commands.
- Fetch a head commit that isn't local from `origin`, with `refs/merge-requests/<n>/head` (**GitLab**) or `refs/pull/<n>/head` (**GitHub**).
- Read files with `git show <sha>:<path>` once the head commit is local.
- Read the files through the `glab` or `gh` API after a failed fetch, in one bulk read instead of one request per file.
- Trace callers yourself with `git show` at the head commit.

## Branch

- Review the branch's changes since `git merge-base <branch> <base>`, with the `<base>` of the "No target" section, and read its files at its head commit.

## Path, plan, instruction file or pasted text

- Read the files under the path as they are, or the pasted text, and review all their text, since there are no changed lines.
- Use the angles of [angles-plans.md](angles-plans.md) for a plan or an instruction file.

## Partial access

- Stop and say what is missing if you can read nothing (no repository, no access, an unknown number).
- Review the narrowest target that is safe to assume if you can read only a part, and say in the last line which one you chose and what is missing.
