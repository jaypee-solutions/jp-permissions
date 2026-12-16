---
type: concept
title: Page meta capabilities
description: Verified WordPress page capability mapping and user capability-filter behavior.
tags: [wordpress, capabilities, pages]
timestamp: "2026-10-27T00:00:00Z"
sources:
  - id: cap-mapping
    resource: "WordPress 7.1.3 source: wp-includes/capabilities.php"
    title: "WordPress 7.1.3 — cap mapping"
  - id: user-caps
    resource: "WordPress 7.1.3 source: wp-includes/class-wp-user.php"
    title: "WordPress 7.1.3 — user caps"
  - id: adr-0003
    resource: "https://github.com/jaypee-solutions/jp-permissions/blob/371ece4660fb35e56f20fcba7c3c3fd23ba174ed/docs/adr/0003-branch-editor-role-and-membership-capabilities.md"
    title: "ADR 0003 — branch editor role and membership capabilities"
  - id: adr-0008
    resource: "https://github.com/jaypee-solutions/jp-permissions/blob/371ece4660fb35e56f20fcba7c3c3fd23ba174ed/docs/adr/0008-layered-server-side-enforcement.md"
    title: "ADR 0008 — layered server side enforcement"
---

# Meta capability mapping

`map_meta_cap` receives `($caps, $cap, $user_id, $args)` through the filter. Nested `map_meta_cap('edit_post')` calls from non-public/non-private `read_post` checks and post-meta capability checks pass through the filter again. Edit and read checks for revisions resolve to the parent post. Page edit requirements depend on author and status: editing another user's published page requires `edit_others_pages` and `edit_published_pages`; another user's private page additionally requires `edit_private_pages`. Privacy-policy pages add `manage_privacy_options`. Deleting the front page or posts page requires `manage_options`.[^cap-mapping]

# User capabilities

`user_has_cap` receives `($allcaps, $caps, $args, $user)`. Multisite super administrators bypass this filter. On single-site, `is_super_admin` means the user has `delete_users`.[^user-caps][^cap-mapping]

# Design implications

- Repository ADR `docs/adr/0003-branch-editor-role-and-membership-capabilities.md` uses membership-driven primitive grants while retaining object-level checks.[^adr-0003]
- Repository ADR `docs/adr/0008-layered-server-side-enforcement.md` accounts for nested meta-capability mapping and revision resolution.[^adr-0008]

[^cap-mapping]: `wp-includes/capabilities.php:188-289, 214-220, 314-318, 436-445, 879` (WordPress 7.1.3).
[^user-caps]: `wp-includes/class-wp-user.php:824` (WordPress 7.1.3).
[^adr-0003]: Repository ADR `docs/adr/0003-branch-editor-role-and-membership-capabilities.md`.
[^adr-0008]: Repository ADR `docs/adr/0008-layered-server-side-enforcement.md`.
