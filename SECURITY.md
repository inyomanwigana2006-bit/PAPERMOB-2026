# Security Policy

## Supported Versions

| Version | Supported |
|---------|----------|
| 1.x.x | ✅ |

## Reporting a Vulnerability

Do NOT open a public GitHub Issue for security vulnerabilities.

Instead, email: **security@canvamob.dev** (or open a private GitHub Security Advisory).

Include:
- Description of the vulnerability
- Steps to reproduce
- Potential impact
- Suggested fix (if any)

We will respond within **48 hours** and patch critical vulnerabilities within **7 days**.

## Security Practices

- Firebase Auth token verification on all protected endpoints
- Rate limiting on all APIs
- Input validation with Zod
- XSS protection via Helmet + body sanitizer
- CSRF protection
- Plugin sandbox (AST analysis)
- Non-root Docker containers
- No secrets in code (use environment variables)
- Firebase Security Rules enforcing data access control
