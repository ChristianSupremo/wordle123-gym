# NEWYOU Architecture Refactor Proposal

## Status

This document proposes an incremental architecture refactor for NEWYOU. It is a review document, not a completed migration.

**No production PHP, JavaScript, CSS, database, or routing behavior is changed by this proposal.** The existing `main` branch remains untouched.

## Recommendation

Keep the current stack:

- PHP 8.2
- MySQL/MariaDB through PDO
- Server-rendered HTML
- Vanilla JavaScript and the existing CSS
- XAMPP-compatible local development

Do not introduce Laravel, Composer, npm, a frontend framework, or a build step as part of the first refactor. The repository already has useful separation in `api/`, `controllers/`, `includes/`, `includes/helpers/`, and `member/`. The goal is to make that separation consistent and gradually move business logic out of large page scripts.

In this proposal, “framework” means a consistent application structure and request-handling pattern built with the tools the project already uses. It does not mean replacing the application with a new third-party framework.

## Current structure

The project currently mixes several patterns:

- Top-level PHP pages often handle the request, query the database, and render the page.
- `api/` contains JSON endpoints, mostly read endpoints plus a few writes.
- `controllers/` contains some JSON write endpoints and some handlers included by pages.
- `includes/` contains shared layout, helpers, authentication, and modal markup.
- `member/` contains the member portal and its own authentication flow.
- `config/` contains the database connection.
- `assets/` contains the existing CSS, JavaScript, and public assets.

This is a workable foundation. A gradual refactor is safer than moving every file at once.

## Proposed target structure

The following is a target to approach in small, reviewable steps. It is not a request to move all existing files immediately.

```text
/
├── app/
│   ├── Controllers/       # Request handling and response decisions
│   ├── Services/          # Business rules and workflows
│   ├── Repositories/      # PDO queries and persistence
│   └── Support/           # Shared application utilities
├── config/                # Database and application configuration
├── public/                # Future web document root (later phase only)
│   ├── assets/
│   └── index.php
├── resources/
│   └── views/             # Reusable page/view templates
├── routes/                # Route definitions (only if routing is introduced)
├── storage/
│   └── private/           # Private uploads and logs; never public URLs
├── database-uploads/
├── docs/
├── tests/
├── api/                   # Keep current endpoints working during migration
├── controllers/           # Legacy entry points, retired gradually
├── includes/              # Legacy shared files, retired gradually
├── member/                # Member portal, migrated separately and carefully
└── existing page scripts  # Kept working until each page is migrated
```

The future `public/` document root and private `storage/` directory are later deployment changes. They should not be introduced until local XAMPP paths, upload handling, and hosting configuration are planned and tested.

## Proposed request flow

For a migrated feature, use this flow:

1. A page or endpoint receives the HTTP request.
2. A controller validates the request shape, checks authentication/authorization, and chooses a response.
3. A service applies the feature's business rules.
4. A repository performs database reads and writes through PDO.
5. A view renders HTML, or the controller returns JSON for an API request.

Not every small feature needs all four layers. Avoid creating empty classes or abstractions that add complexity without improving clarity.

## Refactor phases

### Phase 1 — Foundation and conventions

- Document the current architecture and the target structure.
- Establish naming, include-path, response, and error-handling conventions.
- Keep existing entry points and URLs working.
- Add or identify a repeatable PHP syntax/test check before moving behavior.

### Phase 2 — Shared application foundation

- Centralize safe configuration loading without committing production secrets.
- Introduce a small bootstrap for shared setup (database, sessions, helpers).
- Preserve the current staff and member authentication boundaries.
- Keep CSRF checks and role/permission checks on every state-changing or protected request.

### Phase 3 — Migrate one feature at a time

Start with a contained feature, then review and test it before applying the pattern elsewhere. Extract its request handling, business rules, and PDO queries into the appropriate layers. Keep the old URL as a thin compatibility entry point while needed.

Suggested order: a small read-only endpoint, then a staff CRUD workflow, then a more complex workflow only after the pattern is proven.

### Phase 4 — Member portal and payment workflows

- Migrate member portal code separately from staff pages.
- Preserve the distinction between staff RBAC and member authentication.
- Preserve the manual GCash review process: member submissions stay pending until authorized staff review; a reference number or uploaded proof must never be treated as automatic payment verification.
- Keep proof uploads private and serve them only through the existing authorized access checks.

### Phase 5 — Deployment hardening and legacy cleanup

- Plan any move to a dedicated public document root separately.
- Verify private upload paths, permissions, and direct-access restrictions.
- Run regression checks for login, permissions, members, memberships, payments, attendance, staff management, member portal, and GCash review.
- Remove legacy files only after all callers have been migrated and verified.

## Non-negotiable compatibility and safety rules

- Do not change the database schema or delete/replace database dumps as part of the initial architecture work.
- Do not remove or weaken CSRF, authentication, authorization, or upload validation.
- Do not change existing page URLs or form/API contracts without a separate migration plan.
- Do not expose private GCash proof images or other private uploads under a public static directory.
- Do not change the GCash workflow into a gateway or automatic verification flow.
- Do not merge a phase until its diff has been reviewed and its relevant checks have passed.

## Review checklist for this proposal

- [ ] Confirm that keeping plain PHP + PDO is preferred over adopting Laravel.
- [ ] Confirm that the target structure is understandable for the current team.
- [ ] Agree on the first feature to migrate.
- [ ] Approve a separate implementation PR for Phase 1/Phase 2 after this proposal is reviewed.

## What this PR contains

This PR adds this proposal document only. It intentionally does not restructure production files yet. Once the direction is approved, implementation can proceed in small PRs so each change is easy to inspect, test, and revert.
