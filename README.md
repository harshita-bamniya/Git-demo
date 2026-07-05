# Git Automation Demo

A simple project to learn git automation using Claude Code.

## What This Project Covers

1. **Auto commit messages** — Claude reads your diff and writes semantic commits
2. **CI/CD Pipeline** — GitHub Actions runs tests on every push
3. **Auto-push commits** — Claude commits and pushes in one command
4. **Branch protection** — main branch is protected via GitHub settings
5. **PR checks** — tests must pass before merging any PR

## Project Structure

```
git-automation-demo/
├── src/
│   └── calculator.js       # Sample app code
├── tests/
│   └── calculator.test.js  # Jest tests
├── scripts/
│   └── auto-commit.sh      # Claude-powered commit script
├── .github/
│   └── workflows/
│       ├── ci.yml           # Runs tests on every push/PR
│       └── auto-push.yml    # Auto-push after commit
└── README.md
```

## How to Use

```bash
# Install dependencies
npm install

# Run tests
npm test

# Use the auto-commit script
bash scripts/auto-commit.sh "your message here"
```
