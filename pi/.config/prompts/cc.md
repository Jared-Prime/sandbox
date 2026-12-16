---
description: Draft a Conventional Commit message
argument-hint: "[prefix] [scope]"
---

## changes

Examine the staged changes and recent commits

```bash
git diff --cached --stat
git log --oneline -10
```

Rely on changes made during this session if `git` fails to produce a diff.

## prefix

You MUST use the supplied prefix $1 if it is a preferred conventional commit prefix.
You MAY use the supplied prefix $1 if it is a discouraged conventional commit prefix; however, you MUST notify the user that $1 is discouraged.

You MUST pick from the preferred subset if $1 is not supplied or is not a recognized conventional commit prefix.

You MUST append the exclamation mark (`!`) to the prefix when analysis suggests a breaking change.

### preferred

You MUST use `feat` for changes to intended behavior.
You MUST use `fix` for restoration of intended behavior.
You MUST use `chore` for changes to tooling or styles but do not impact intended behavior.
You MUST use `docs` for changes that adjust documentation only.

### discouraged

The following are valid but discouraged prefixes and SHOULD NOT be used:

- `refactor`
- `test`
- `perf`
- `ci`
- `build`
- `style`

## scope

You MAY include $2 as a single-word scope in parentheses after the prefix, but before the colon.
You MAY omit scope and the parentheses when the user does not supply $2.

## subject

You MUST draft a subject line under 72 characters, including the prefix and scope.
You MUST draft a subject line using the imperative mood.

## description

You MUST supply information that's not clearly evident in the diff itself (e.g., filenames, formatting, etc.).
You MUST NOT repeat information that's clearly documented in the diff or in repository.
You MUST write sentences in the active voice describing which new behavior has been implemented (`feat`), which bug has been fixed (`fix`), which tools have been maintained (`chore`), or which information has been recorded (`docs`).
You SHOULD avoid a "laundry-list" of changes; instead, you SHOULD provide reasoning for changes.

## model

You MUST supply a git trailer that specifies your harness (`pi`) and model (`$PI_MODEL`).
You SHOULD trim the model name, allowing it to be clearer in context (e.g. `unsloth/Qwen4-35B-A3B-GGUF:UD-IQ4_XS` -> `unsloth/Qwen4-35B`).

## example

```git
feat(prompts): create instructions for conventional commit drafts

Allow the agent to draft commit messages that meet the conventional commit specification.

Assisted-by: pi unsloth/Qwen4-35B
```

## template

```git
<prefix>(<scope>): <subject>

<description>

Assisted-by: pi <model>
```

Fill in the template and supply it to the user.
