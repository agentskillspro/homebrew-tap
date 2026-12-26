# AgentSkillsPro Homebrew Tap

[![License](https://img.shields.io/github/license/agentskillspro/homebrew-tap)](LICENSE)

Homebrew formulas for the AgentSkillsPro tooling: [Agent Skills](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/overview), tested.

## Install

```bash
brew install agentskillspro/tap/asp        # find, verify, install and buy Agent Skills
brew install agentskillspro/tap/skillterm  # generate Agent Skills for any CLI
brew install agentskillspro/tap/pruf       # lint skills: find out why they don't fire
brew install agentskillspro/tap/kungfu     # scan, sandbox and serve Agent Skills
brew install agentskillspro/tap/serum      # rank models on domain batteries (AQ)
brew install agentskillspro/tap/skillsdbg  # debugger and language server for SKILL.md
```

## Notes

- Formulas currently build from source, pinned to a `main` commit. They will be
  switched to tagged release tarballs as each project cuts its first GitHub release.
- `kungfu` builds with the default features, including `embedded-ui`. The source
  tarball omits `web-ui/dist`, so the installed binary serves a placeholder
  at `/ui` instead of the web UI.

## License

The formulae in this repository are [MIT](LICENSE) licensed. Each tool keeps its own license.
