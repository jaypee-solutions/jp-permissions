---
type: concept
title: Page write paths
description: Verified WordPress REST, autosave, revision, classic edit, and insertion behavior for pages.
tags: [wordpress, pages, rest, editor]
timestamp: "2026-10-28T00:00:00Z"
sources:
  - id: rest-posts
    resource: "WordPress 7.1.3 source: wp-includes/rest-api/endpoints/class-wp-rest-posts-controller.php"
    title: "WordPress 7.1.3 — rest posts"
  - id: rest-revisions
    resource: "WordPress 7.1.3 source: wp-includes/rest-api/endpoints/class-wp-rest-autosaves-controller.php, wp-includes/rest-api/endpoints/class-wp-rest-revisions-controller.php"
    title: "WordPress 7.1.3 — rest revisions"
  - id: editor-writes
    resource: "WordPress 7.1.3 source: wp-includes/js/dist/editor.js, wp-includes/js/dist/core-data.js, wp-includes/js/dist/block-library.js"
    title: "WordPress 7.1.3 — editor writes"
  - id: admin-edit
    resource: "WordPress 7.1.3 source: wp-admin/admin.php, wp-admin/post-new.php, wp-admin/includes/post.php, wp-admin/edit-form-blocks.php, wp-admin/post.php"
    title: "WordPress 7.1.3 — admin edit"
  - id: post-writes
    resource: "WordPress 7.1.3 source: wp-includes/post.php, wp-admin/includes/ajax-actions.php, wp-admin/includes/post.php"
    title: "WordPress 7.1.3 — post writes"
  - id: adr-0005
    resource: "https://github.com/jaypee-solutions/jp-permissions/blob/371ece4660fb35e56f20fcba7c3c3fd23ba174ed/docs/adr/0005-page-creation-via-add-subpage.md"
    title: "ADR 0005 — page creation via add subpage"
  - id: adr-0006
    resource: "https://github.com/jaypee-solutions/jp-permissions/blob/371ece4660fb35e56f20fcba7c3c3fd23ba174ed/docs/adr/0006-page-moves-admin-only.md"
    title: "ADR 0006 — page moves admin only"
  - id: adr-0008
    resource: "https://github.com/jaypee-solutions/jp-permissions/blob/371ece4660fb35e56f20fcba7c3c3fd23ba174ed/docs/adr/0008-layered-server-side-enforcement.md"
    title: "ADR 0008 — layered server side enforcement"
---

# REST writes

Page creation checks `create_posts` (`edit_pages`); setting another author requires `edit_others_pages`. Updates check `edit_post`; a supplied parent is checked for existence only. Publishing, scheduling, and private status require `publish_pages`. `rest_pre_insert_{post_type}` can abort create or update by returning `WP_Error`. REST deletion checks `delete_post`. The editor's publish action is gated by the `publish_posts` primitive.[^rest-posts][^editor-writes]

# Autosaves and revisions

Autosave permission uses the parent controller update check and the parent's database preparation path, so `rest_pre_insert_page` runs. Same-author draft/auto-draft saves update in place. The client autosave payload contains title, excerpt, content, and meta (auto-drafts send `status: "draft"`), but not parent or author; editor saves only edited fields. Revision listing requires `edit_post` on the parent, and restore applies revision fields then saves the post.[^rest-revisions][^editor-writes]

# Admin and insertion paths

`post-new.php` loads `admin.php` (and fires `load-post-new.php`) before `get_default_post_to_edit()`, which inserts an “Auto Draft” with `auto-draft` status and no parent. The block edit form replaces that title with an empty initial edit, including when opened through `post.php`. Editing an existing post through `post.php?action=edit` requires `edit_post`.[^admin-edit]

Pages do not take `wp_insert_post`'s empty-content short circuit because they lack excerpt support. `wp_insert_post_parent` filters the parent; `wp_insert_post_data` filters data but cannot return an error. `wp_update_post` merges stored values, preserving an omitted `post_parent`.[^post-writes]

Quick Edit checks `edit_post` and passes `post_parent` as `parent_id` to `edit_post()`. Bulk edit's empty or `-1` parent means no change. Classic author override is gated by `edit_others_posts`. The Link UI create-page action sends title and draft status without a parent.[^post-writes][^editor-writes]

# Slug changes

`wp_check_for_changed_slugs` returns early for hierarchical post types, so changing a published page's slug stores no `_wp_old_slug` and core adds no old-URL redirect. Because page permalinks embed ancestor slugs, renaming a page changes the URL of every descendant.[^post-writes]

# Design implications

- Repository ADR `docs/adr/0005-page-creation-via-add-subpage.md` supplies an authorized parent for the UI creation path.[^adr-0005]
- Repository ADR `docs/adr/0006-page-moves-admin-only.md` guards explicit parent changes while allowing omitted values.[^adr-0006]
- Repository ADR `docs/adr/0008-layered-server-side-enforcement.md` covers core cap checks and low-level write paths.[^adr-0008]

[^rest-posts]: `wp-includes/rest-api/endpoints/class-wp-rest-posts-controller.php:687-734, 893-940, 1446-1469, 1531, 1569-1603, 741-759, 944-963, 1065-1080` (WordPress 7.1.3).
[^rest-revisions]: `wp-includes/rest-api/endpoints/class-wp-rest-autosaves-controller.php:189-223, 230-255`; `wp-includes/rest-api/endpoints/class-wp-rest-revisions-controller.php:170-210` (WordPress 7.1.3).
[^editor-writes]: `wp-includes/js/dist/editor.js:85769-85776, 78722-78760`; `wp-includes/js/dist/core-data.js:18286-18317, 18440-18467`; `wp-includes/js/dist/block-library.js:13154-13182`; `wp-includes/js/dist/editor.js:74416-74434` (WordPress 7.1.3).
[^admin-edit]: `wp-admin/admin.php:390`; `wp-admin/post-new.php:10, 66`; `wp-admin/includes/post.php:780-818`; `wp-admin/edit-form-blocks.php:146-151`; `wp-admin/post.php:146-151` (WordPress 7.1.3).
[^post-writes]: `wp-includes/post.php:4695, 4868, 4978, 7575-7586`; `wp-admin/includes/ajax-actions.php:2099-2195`; `wp-admin/includes/post.php:21-76, 514-611` (WordPress 7.1.3).
[^adr-0005]: Repository ADR `docs/adr/0005-page-creation-via-add-subpage.md`.
[^adr-0006]: Repository ADR `docs/adr/0006-page-moves-admin-only.md`.
[^adr-0008]: Repository ADR `docs/adr/0008-layered-server-side-enforcement.md`.
