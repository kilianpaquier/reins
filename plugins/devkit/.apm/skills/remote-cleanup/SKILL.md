---
argument-hint: "[refs to delete]"
description: |
  Use when asked to delete tags, branches or releases on a remote, or when a delete is refused by a protection rule, push rule, ruleset or hook.
license: MIT
name: remote-cleanup
user-invocable: true
---

# Remote cleanup

Delete remote refs through the **guards** that protect them, lifting each only with the user's approval and restoring it after.

- A **change request** is a merge request on **GitLab** and a pull request on **GitHub**.
- Read the forge from `git remote get-url origin` and use its section, [**GitLab**](#gitlab) or [**GitHub**](#github), or ask when the host is unknown.
- Keep the default branch and each branch with an open change request out of the targets.

## 1. Inventory

- List the targets: the refs the user names with the release of each named tag, else the remote branches merged into the default branch.
- Read the merged branches with `git branch -r --merged origin/<default>` after `git fetch --prune`, leaving out `origin/HEAD`.
- List every guard on them as the forge section states, [**GitLab**](#gitlab) or [**GitHub**](#github), and record each guard's current value for the restore.

Done when each target and each guard is listed with its current value.

## 2. Plan

- Order the plan: lift each guard, delete, restore each guard, verify.
- Present the targets and the plan, and wait for the user's approval of the targets and of each lift, since a guard is the user's to lift.
- Ask once how the deletes run, by `git push --delete` or by the forge API, since a hook in the user's setup may deny one of them.

Done when the user approved the targets and each lift, and chose the delete route.

## 3. Delete

- Lift one guard per call, through the forge API, after its approval.
- Delete the releases, then the targets, as their own call: one `git push origin --delete <refs>` on the push route, one API call per ref on the API route.
- Restore each guard right after the deletes, whether they succeeded or not.
- Report a refused delete with its command and the refusal's message.

Done when every target is deleted or its refusal reported, and every guard is restored.

## 4. Verify

- Read the targets and the guards back, and compare each guard with its recorded value.

Done when every target is gone or its refusal is reported, and every guard carries its recorded value.

## Forges

### GitLab

- Guards, read with `glab api projects/:id/<guard>`: `protected_tags`, `protected_branches`, `remote_mirrors` (key `enabled`) and `push_rule` (key `deny_delete_tag`).
- The push rule exists on Premium and Ultimate only.
- Lift a protected tag with `glab api -X DELETE projects/:id/protected_tags/<name>`.
- Restore it with `glab api -X POST projects/:id/protected_tags -F name=<name>` and every field recorded for it (*e.g.* `create_access_level`).
- A protected branch works the same through `protected_branches`, with its recorded `push_access_level` and `merge_access_level`.
- Lift and restore the push rule with `glab api -X PUT projects/:id/push_rule -F deny_delete_tag=false`, then the recorded value.
- A mirror works the same with `glab api -X PUT projects/:id/remote_mirrors/<mirror id> -F enabled=false`, then the recorded value.
- Delete by API with `glab api -X DELETE projects/:id/repository/branches/<branch>` or `glab api -X DELETE projects/:id/repository/tags/<tag>`, names URL-encoded.
- Delete a release with `glab release delete <tag>`.

### GitHub

- Guards: the rulesets of target `tag` and `branch` with a `deletion` rule, from `gh api repos/{owner}/{repo}/rulesets`.
- Lift and restore a ruleset with `gh api -X PUT repos/{owner}/{repo}/rulesets/<id> -f enforcement=disabled`, then the recorded value (`active` or `evaluate`).
- Delete by API with `gh api -X DELETE repos/{owner}/{repo}/git/refs/tags/<tag>` or `gh api -X DELETE repos/{owner}/{repo}/git/refs/heads/<branch>`.
- Delete a release with `gh release delete <tag> -y`.
