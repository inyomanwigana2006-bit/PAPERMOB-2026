# Contributing to CANVA MOB

Thank you for considering contributing to CANVA MOB! This document outlines how to contribute effectively.

## Code of Conduct

Be respectful, constructive, and collaborative.

## How to Contribute

### Reporting Bugs
- Use GitHub Issues
- Include steps to reproduce, expected vs actual behavior, and environment info

### Suggesting Features
- Open a GitHub Discussion or Issue with the `enhancement` label
- Describe the use case clearly

### Pull Requests

1. Fork the repository
2. Create a feature branch: `git checkout -b feature/your-feature`
3. Make changes with proper tests
4. Run the test suite: `npm test`
5. Ensure TypeScript compiles: `npm run type-check`
6. Commit with conventional commits: `feat: add new feature`
7. Push and open a PR

## Development Setup

```bash
git clone https://github.com/YOUR_ORG/canva-mob
cd canva-mob
npm run setup
cp .env.example .env
# Fill in .env values
npm run dev
```

## Project Structure

See README.md for full project structure.

## Commit Convention

We use [Conventional Commits](https://conventionalcommits.org/):
- `feat:` — new feature
- `fix:` — bug fix
- `docs:` — documentation
- `chore:` — maintenance
- `refactor:` — refactoring
- `test:` — adding tests

## Plugin Development

See `docs/PLUGIN-DEVELOPMENT.md` for how to build plugins.

## License

By contributing, you agree your contributions are licensed under the MIT License.
