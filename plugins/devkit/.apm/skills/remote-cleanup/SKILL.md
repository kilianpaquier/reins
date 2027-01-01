---
argument-hint: "[refs to delete]"
description: |
  Use when asked to delete tags, branches or releases on a remote, or when a delete is refused by a protection rule, push rule, ruleset or hook.
license: MIT
name: remote-cleanup
user-invocable: true
---

# Remote cleanup

Delete branches, tags and releases on a remote, and turn off each **guard** that protects them only with the user's approval, then turn it back on.

- A **change request** is a merge request on **GitLab** and a pull request on **GitHub**.
- Find the forge with `git remote get-url origin` and use its section, [**GitLab**](#gitlab) or [**GitHub**](#github), or ask the user about an unknown host.
- Never delete the default branch or a branch with an open change request.

## 1. Inventory

- List the **targets**, which are the refs the user names, with the release of each named tag.
- Take as targets, for a request that names no ref, the merged branches of `git branch -r --merged origin/<default>` after `git fetch --prune`.
- Remove `origin/HEAD`, the default branch and each branch with an open change request from the list of branches to delete.
- List every guard on the targets as the forge section says, [**GitLab**](#gitlab) or [**GitHub**](#github), and write down its current value, so that you can restore it.

Done when each target and each guard is listed with its current value.

## 2. Plan

- Plan in this order: turn off each guard, delete, restore each guard, verify.
- Show the targets and the plan, and wait until the user approves the targets and each guard to turn off, since only the user can decide to turn off a guard.
- Ask once whether to delete with `git push --delete` or with the forge API, since a hook in the user's setup may block one of them.

Done when the user approved the targets and each guard to turn off, and chose how to delete.

## 3. Delete

- Turn off one guard per call, through the forge API, once the user approved turning off that guard.
- Delete the tags and the branches in one `git push origin --delete <refs>` or one API call per ref, always in calls that only delete.
- Delete a release only after its tag, so that the release isn't lost if the forge refuses to delete the tag.
- Restore each guard right after the deletes, even after a failed one, and report the command and the message of a refused delete.

Done when every target is deleted or its refusal reported, and every guard is restored.

## 4. Verify

- Read the targets and the guards again, and compare each guard with the value you wrote down.

Done when every target is gone or its refusal is reported, and every guard has the value it had before.

## Forges

### GitLab

- Guards, read with `glab api projects/:id/<guard>`: `protected_tags`, `protected_branches`, `remote_mirrors` (key `enabled`) and `push_rule` (key `deny_delete_tag`).
- The push rule exists on Premium and Ultimate only.
- Turn off a protected tag with `glab api -X DELETE projects/:id/protected_tags/<name>`.
- Restore a protected tag with `glab api -X POST projects/:id/protected_tags -F name=<name>` and every field you wrote down for the tag (*e.g.* `create_access_level`).
- Turn off a protected branch with `glab api -X DELETE projects/:id/protected_branches/<name>`.
- Restore a protected branch with `glab api -X POST projects/:id/protected_branches -F name=<name>` and every field you wrote down for the branch (*e.g.* `push_access_level`).
- Turn off the push rule with `glab api -X PUT projects/:id/push_rule -F deny_delete_tag=false`, and restore it with the value it had.
- Turn off a mirror with `glab api -X PUT projects/:id/remote_mirrors/<mirror id> -F enabled=false`, and restore it with the value it had.
- Delete by API with `glab api -X DELETE projects/:id/repository/branches/<branch>` or `glab api -X DELETE projects/:id/repository/tags/<tag>`, with URL-encoded names.
- Release: **GitLab** deletes a release along with its tag.

### GitHub

- Guards: the rulesets of target `tag` and `branch` with a `deletion` rule, from `gh api repos/{owner}/{repo}/rulesets`, then `rulesets/<id>` for the rules of each.
- Show the user each ruleset of the organization (`source_type` is `Organization`), and never turn it off, since it protects other repositories too.
- Branch protections: read every rule and its branches with this command, and count as a guard each rule that matches a target and has `allowsDeletions` at `false`:

  ```sh
  gh api graphql -F owner='{owner}' -F name='{repo}' -f query='query($owner: String!, $name: String!) {
    repository(owner: $owner, name: $name) {
      branchProtectionRules(first: 100) { nodes { id pattern allowsDeletions matchingRefs(first: 100) { nodes { name } } } }
    }
  }'
  ```

- Turn off a branch protection with this command, and restore the protection with `allow=false`:

  ```sh
  gh api graphql -F id=<rule id> -F allow=true -f query='mutation($id: ID!, $allow: Boolean) {
    updateBranchProtectionRule(input: {branchProtectionRuleId: $id, allowsDeletions: $allow}) {
      branchProtectionRule { id allowsDeletions }
    }
  }'
  ```

- Write down the whole answer of `gh api repos/{owner}/{repo}/branches/<branch>/protection` before you turn off a branch protection, to compare the other settings after the restore.
- Turn off a ruleset with `gh api -X PUT repos/{owner}/{repo}/rulesets/<id> -f enforcement=disabled`, and restore it with the value it had (`active` or `evaluate`).
- Delete by API with `gh api -X DELETE repos/{owner}/{repo}/git/refs/tags/<tag>` or `gh api -X DELETE repos/{owner}/{repo}/git/refs/heads/<branch>`.
- Delete a release with `gh release delete <tag> -y`.
