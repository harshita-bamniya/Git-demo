# Claude Instructions for This Project

## Project Overview
A Node.js calculator app with full CI/CD automation via GitHub Actions.

## Stack
- Runtime: Node.js 20
- Testing: Jest
- CI/CD: GitHub Actions
- Repo: https://github.com/harshita-bamniya/Git-demo

## Branch Rules
- `main` is protected — never push broken code directly
- Always create a feature branch for new work: `git checkout -b feat/your-feature`
- PRs must pass CI before merging

## Commit Message Format (Conventional Commits)
- `feat:` → new feature
- `fix:` → bug fix
- `chore:` → maintenance (deps, config)
- `test:` → adding/fixing tests
- `docs:` → documentation only

Examples:
  feat: add square root function
  fix: handle negative number input
  test: add edge cases for divide function

## Before Every Commit — Checklist
1. Run `npm test` locally — all tests must pass
2. Make sure new functions are exported in `module.exports`
3. Make sure new functions are imported in the test file

## File Structure
- src/calculator.js        → app logic (add functions here)
- tests/calculator.test.js → Jest tests (add tests here)
- .github/workflows/       → CI/CD pipelines (do not modify unless asked)
- scripts/auto-commit.sh   → commit + push automation script

## Testing Rules (Claude must follow these every time)

### For every new function, always write 4 test cases:
1. **Happy path**     → normal valid input works correctly
2. **Zero**           → how does the function handle zero?
3. **Negative input** → throw Error("Input must be positive")
4. **Edge case**      → very large number, decimal, etc.

### Error message format (must be exact):
- Division by zero   → "Cannot divide by zero"
- Negative input     → "Input must be positive"
- Zero total         → "Total cannot be zero"

### Never write a function without a test.
### Never write a test without importing the function in require().

---

## How to Add a New Feature
1. Create branch: `git checkout -b feat/function-name`
2. Add function to src/calculator.js
3. Add tests to tests/calculator.test.js
4. Run npm test → must pass
5. Commit: `git add -A && git commit -m "feat: description"`
6. Push: `git push origin feat/function-name`
7. Open a PR to main on GitHub
