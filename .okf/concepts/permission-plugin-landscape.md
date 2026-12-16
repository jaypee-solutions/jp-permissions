---
type: concept
title: Permission plugin landscape
description: Verified facts about related WordPress permission plugins and platform support.
tags: [wordpress, plugins, permissions]
timestamp: "2026-10-27T00:00:00Z"
sources:
  - id: bu-section
    resource: "https://wordpress.org/plugins/bu-section-editing/"
    title: "BU Section Editing WordPress.org listing"
  - id: press-permit
    resource: "https://wordpress.org/plugins/press-permit-core/"
    title: "Press Permit Core WordPress.org listing"
  - id: requirements
    resource: "https://wordpress.org/about/requirements/"
    title: "WordPress requirements"
  - id: cli-config
    resource: "https://make.wordpress.org/cli/handbook/references/config/"
    title: "WP-CLI configuration handbook"
  - id: adr-0001
    resource: "https://github.com/jaypee-solutions/jp-permissions/blob/371ece4660fb35e56f20fcba7c3c3fd23ba174ed/docs/adr/0001-build-purpose-built-plugin.md"
    title: "ADR 0001 — build purpose built plugin"
  - id: adr-0008
    resource: "https://github.com/jaypee-solutions/jp-permissions/blob/371ece4660fb35e56f20fcba7c3c3fd23ba174ed/docs/adr/0008-layered-server-side-enforcement.md"
    title: "ADR 0008 — layered server side enforcement"
---

# Existing plugins

BU Section Editing was closed on WordPress.org on 2024-12-05.[^bu-section] PublishPress Permissions is Press Permit Core's free edition;[^press-permit] whether page-branch editing is available in free or Pro is **UNVERIFIED**. Nested Pages, Simple Page Ordering, and Yoast Duplicate Post write paths are **UNVERIFIED**.

# Platform facts

WordPress 7.1.3 was released on 2026-10-06. WordPress recommends PHP 8.3 or later.[^requirements] WP-CLI runs as user 0 unless `--user` is passed: **UNVERIFIED**.[^cli-config]

# Design implications

- Repository ADR `docs/adr/0001-build-purpose-built-plugin.md` records why the product is purpose-built and retains the uncertainty around existing alternatives.[^adr-0001]
- Repository ADR `docs/adr/0008-layered-server-side-enforcement.md` defines system-context trust separately from user requests.[^adr-0008]

[^bu-section]: [BU Section Editing WordPress.org listing](https://wordpress.org/plugins/bu-section-editing/) (closed 2024-12-05).
[^press-permit]: [Press Permit Core WordPress.org listing](https://wordpress.org/plugins/press-permit-core/) (PublishPress Permissions free edition).
[^requirements]: [WordPress requirements](https://wordpress.org/about/requirements/) (PHP 8.3+ recommendation).
[^cli-config]: [WP-CLI configuration handbook](https://make.wordpress.org/cli/handbook/references/config/) (user 0 behavior **UNVERIFIED**).
[^adr-0001]: Repository ADR `docs/adr/0001-build-purpose-built-plugin.md`.
[^adr-0008]: Repository ADR `docs/adr/0008-layered-server-side-enforcement.md`.
