---
type: concept
title: Block editor page UI
description: Verified WordPress page editor panel, parent-option, query, and UI creation facts.
tags: [wordpress, gutenberg, pages]
timestamp: "2026-10-27T00:00:00Z"
sources:
  - id: editor-panel
    resource: "WordPress 7.1.3 source: wp-includes/js/dist/editor.js"
    title: "WordPress 7.1.3 — editor panel"
  - id: rest-query
    resource: "WordPress 7.1.3 source: wp-includes/rest-api/endpoints/class-wp-rest-posts-controller.php"
    title: "WordPress 7.1.3 — rest query"
  - id: editor-links
    resource: "WordPress 7.1.3 source: wp-includes/js/dist/block-library.js, wp-includes/js/dist/editor.js"
    title: "WordPress 7.1.3 — editor links"
  - id: adr-0010
    resource: "https://github.com/jaypee-solutions/jp-permissions/blob/371ece4660fb35e56f20fcba7c3c3fd23ba174ed/docs/adr/0010-gutenberg-parent-ui-hiding.md"
    title: "ADR 0010 — gutenberg parent ui hiding"
  - id: adr-0008
    resource: "https://github.com/jaypee-solutions/jp-permissions/blob/371ece4660fb35e56f20fcba7c3c3fd23ba174ed/docs/adr/0008-layered-server-side-enforcement.md"
    title: "ADR 0008 — layered server side enforcement"
---

# Page attributes panel

The `page-attributes` panel renders `ParentRow`; `removeEditorPanel` is available. Parent options are fetched 100 per page without permission filtering. The server-side `rest_page_query` filter is applied to the page REST query.[^editor-panel][^rest-query]

# Other editor paths

The Link UI's create-page flow posts a title and draft status without a parent. A DataViews `parent` field exists in post fields, but whether it renders as an editable control in the post editor is **UNVERIFIED**.[^editor-links]

# Design implications

- Repository ADR `docs/adr/0010-gutenberg-parent-ui-hiding.md` hides the page-attributes panel for restricted users as a UI convenience only.[^adr-0010]
- Repository ADR `docs/adr/0008-layered-server-side-enforcement.md` requires server enforcement independent of editor UI state.[^adr-0008]

[^editor-panel]: `wp-includes/js/dist/editor.js:83129-83146, 78150-78157, 79181, 82930-82955` (WordPress 7.1.3).
[^rest-query]: `wp-includes/rest-api/endpoints/class-wp-rest-posts-controller.php:420-447` (WordPress 7.1.3).
[^editor-links]: `wp-includes/js/dist/block-library.js:13154-13182`; `wp-includes/js/dist/editor.js:74416-74434, 78156` (WordPress 7.1.3).
[^adr-0010]: Repository ADR `docs/adr/0010-gutenberg-parent-ui-hiding.md`.
[^adr-0008]: Repository ADR `docs/adr/0008-layered-server-side-enforcement.md`.
