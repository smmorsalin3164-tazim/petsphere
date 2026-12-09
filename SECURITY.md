# Security policy

## Reporting
Do not publish vulnerabilities, private customer data, access tokens or credentials in public issues. Contact the repository owner privately through GitHub.

## Project security requirements
- Secrets belong in Cloudflare or GitHub Actions secrets, never in source files.
- Use HTTPS, secure HttpOnly cookies, SameSite protections, CSRF defence and strict role checks for authenticated mutations.
- Hash passwords with a modern password KDF and use random, revocable sessions.
- Validate and bound every user input; use parameterised SQL.
- Rate-limit authentication, lead, review, booking and report endpoints.
- Keep seller verification and listing approval manual until moderation tools are audited.
- Never store payment card numbers or CVVs.
- Do not expose seller identity documents, customer addresses or admin data to public APIs.
- Maintain audit logs for admin actions and test D1 backup restoration.
- Review dependencies and GitHub Actions permissions before release.

The current preview is not a production commerce system. Do not enter real customer credentials or accept payments until the launch checklist is complete.
