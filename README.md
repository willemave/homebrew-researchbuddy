# homebrew-researchbuddy

Homebrew tap for [researchbuddy](https://github.com/willemave/researchbuddy).

## Install

```bash
brew tap willemave/researchbuddy
brew trust willemave/researchbuddy
brew install researchbuddy
```

If another formula with the same name ever exists, use the fully qualified name:

```bash
brew install willemave/researchbuddy/researchbuddy
```

Set `EXA_API_KEY`, `TAVILY_API_KEY`, or `FIRECRAWL_API_KEY` in `~/.researchbuddy/.env` (or reuse an existing Hermes/OpenClaw key), then run `researchbuddy doctor`.

## Update the formula for a new ResearchBuddy release

1. Create and push a new tagged release in the source repo, for example `v0.2.0`.
2. Download the release tarball and compute its SHA256:
   ```bash
   curl -fsSL https://github.com/willemave/researchbuddy/archive/refs/tags/v0.2.0.tar.gz | shasum -a 256
   ```
3. Update `Formula/researchbuddy.rb` with the new `url` and `sha256`.
4. Validate locally:
   ```bash
   brew audit --strict --online willemave/researchbuddy/researchbuddy
   brew install --yes --build-from-source willemave/researchbuddy/researchbuddy
   brew test willemave/researchbuddy/researchbuddy
   ```
5. Commit and push the tap repo.

## Skill

This tap also ships a maintainer skill at:

```text
skills/researchbuddy-tap-maintainer
```

Use it when an agent needs to bump the formula or validate the tap release.
