# Publishing ResearchBuddy To Homebrew

## Release Inputs

- Source repository: `https://github.com/willemave/researchbuddy`
- Release tarball pattern: `https://github.com/willemave/researchbuddy/archive/refs/tags/v0.2.0.tar.gz`
- Formula file: `Formula/researchbuddy.rb`

## Release Checklist

1. Push the source tag, for example `v0.2.0`.
2. Compute the release SHA:
   ```bash
   curl -fsSL https://github.com/willemave/researchbuddy/archive/refs/tags/v0.2.0.tar.gz | shasum -a 256
   ```
3. Update `Formula/researchbuddy.rb` fields (`url`, `sha256`).
4. Validate:
   ```bash
   brew audit --strict --online ./Formula/researchbuddy.rb
   brew install --build-from-source ./Formula/researchbuddy.rb
   brew test researchbuddy
   ```
5. Commit and push the tap changes.

## Runtime Notes

- `researchbuddy` uses `codex` by default (`codex login`) or `claude` (`AGENT_EXEC_PATH=claude`).
- Required environment:
  - one search provider key (`EXA_API_KEY`, `TAVILY_API_KEY`, or `FIRECRAWL_API_KEY`) in `~/.researchbuddy/.env` or process env
  - optional override: `SEARCH_PROVIDER`
- Additional auto-detected search key sources:
  - `~/.hermes/.env`
  - `~/.openclaw/openclaw.json`
