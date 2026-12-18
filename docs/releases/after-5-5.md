---
sidebar_position: 3
title: Changes after FLEXIcontent 5.5
description: Post-5.5 commits — multilingual reviews, machine translation, Comments / Questions, category landing items, custom H1, item actions, and performance changes.
---

# Changes after FLEXIcontent 5.5

This page tracks the commits merged **after the `v5.5` tag** (`16f07964a`, *Bump to 5.5*, 4 December 2026) up to `1bbdea1b4` (17 December 2026). There are **57 commits** in that range.

:::note[Version status]
The extension manifest still reports version **5.5**. This page therefore documents *post-5.5* work rather than inventing a version number that has not been announced. When a new version is tagged, the relevant entries can be moved to a numbered release page.
:::

## At a glance

| Area | Change | Documentation |
| --- | --- | --- |
| Reviews and translation | Multilingual reviews, shared ratings across language associations, machine translation of reviews and items, review email notifications | [Multilingual reviews and machine translation](../tutorials/machine-translation.md), [Collect votes and reviews](../tutorials/reviews-and-votes.md) |
| Comments | New **Comments / Questions** field with threads, moderation, likes, reactions, JComment import and notifications | [Comments and questions](../tutorials/comments-and-questions.md), [Comments / Questions field](../fields/discussion.md) |
| Categories | Category **landing item** and short child URLs | [Use a category landing item](../tutorials/category-landing-page.md) |
| Headings | **Custom H1** for items and categories, plus an H1 template per content type | [Custom H1 headings](../tutorials/custom-h1.md) |
| Fields | New **Item actions** field for print/email/PDF/edit/state/delete/approval buttons | [Item actions field](../fields/item_actions.md) |
| Flexisyspro | Six features moved into the core; Flexisyspro kept for shortcodes | [Flexisyspro features now in core](../tutorials/flexisyspro-to-core.md), [System — Flexisyspro](../plugins/system-flexisyspro.md) |
| Performance | Faster filter-option counts, counts that follow scheduled publication, non-blocking frontend assets | [Faster filter counts](../tutorials/filter-counts.md), [Options](../configuration/options.md) |
| Compatibility | Less jQuery on site and in administration, language packs made installable, Joomla/PHP fixes | [Options](../configuration/options.md) |

## New features and options

### Multilingual reviews, machine translation and review notifications

PR [#1506](https://github.com/FLEXIcontent/flexicontent-cck/pull/1506) adds a common translation service with four back ends: **DeepL**, **Google Translate v2**, **OpenAI** (Responses API) and **Anthropic** (Messages API). It also makes reviews language-aware and adds review notification emails.

- Reviews are shared across Joomla language associations: a vote given on one translation is not counted twice on another. Review translations are stored in `#__flexicontent_reviews_translations`.
- The Voting field gains `reviews_multilang`, `reviews_show_untranslated` and `reviews_auto_translate`, plus an optional compact star display.
- Items can be translated in bulk from the Items manager with **Translate selected items**, choosing the parts (title, description, SEO, alias and text fields), the engine/model and the target languages.
- Review and item translations use the same configured engine, with key rotation and HTML-preserving translation.
- **Options → Workflow → Notifications** gains *Review notifications* with two Joomla mail templates: *Review submitted* and *Review edited*.

See [Multilingual reviews and machine translation](../tutorials/machine-translation.md) and the updated [Collect votes and reviews](../tutorials/reviews-and-votes.md).

### Comments / Questions field

PR [#1512](https://github.com/FLEXIcontent/flexicontent-cck/pull/1512) introduces the `discussion` field type. It supports comments or questions, threaded replies, guest posting, moderation, likes/dislikes, emoji reactions, quoting, multilingual comments with machine translation, and a JComment importer. A new manager lists comments awaiting moderation, and two more Joomla mail templates notify moderators.

See [Comments and questions](../tutorials/comments-and-questions.md) and the [field reference](../fields/discussion.md). The same PR makes lightbox, voting and discussion CSS/JS non-blocking in the frontend (`FLEXI_DEFER_FRONTEND_ASSETS`).

### Category landing item and short child URLs

PR [#1508](https://github.com/FLEXIcontent/flexicontent-cck/pull/1508) adds two category parameters:

- `landing_item_id` — display an item at the category address instead of the category listing;
- `short_child_urls` — use URLs such as `/news/school-reopens` for items whose main category is the category.

See [Use a category landing item](../tutorials/category-landing-page.md).

### Custom H1 headings

PR [#1518](https://github.com/FLEXIcontent/flexicontent-cck/pull/1518) adds a **Custom H1** metadata field to items and categories and an **H1 template** to content types. Items accept language keys and `{field_name}` placeholders; only `<span class="…">` markup is allowed. When a custom H1 is printed, the page title becomes an H2.

See [Custom H1 headings](../tutorials/custom-h1.md).

### Item actions field

Commit `1bbdea1b4` adds the `item_actions` field plugin. It renders the standard print, email, PDF, edit, state, delete and approval buttons as a field, so a template can place them anywhere. The *Prevent legacy duplicate* option marks the item so patched legacy templates do not render their own hardcoded buttons.

See the [Item actions field](../fields/item_actions.md).

### Flexisyspro features moved into core

PR [#1554](https://github.com/FLEXIcontent/flexicontent-cck/pull/1554) moves filtered CSV export in batches, import mappings and automatic values, the administrator *Collaborate by email* button and opt-in expiry emails into FLEXIcontent core. Flexisyspro is now optional and remains useful for shortcodes. The plugin is added to the package but installed disabled by default (`27cc79ecc`).

See [Flexisyspro features now in core](../tutorials/flexisyspro-to-core.md).

### Faster filter counts

PR [#1561](https://github.com/FLEXIcontent/flexicontent-cck/pull/1561) extends the fast filter-option count path to **32 options** with printable codes up to 64 bytes, keeps counts for leftover values (renamed/removed options) and expires stored counts at scheduled publication boundaries. The optional precomputed-count table and lookup index remain opt-in and still use six plain codes.

See [Faster filter counts](../tutorials/filter-counts.md).

### Other user-visible improvements

- **Voting**: star rows are drawn with CSS masks and a compact display is available in item view and in lists (`586e61dc3`, `51d76adbb`).
- **Search modules**: the filter and advanced search modules no longer load jQuery; accordion state, anchor scrolling and the CSS scroller use native JavaScript (`51d76adbb`).
- **Administration**: administrator pages start without the shared jQuery loader (`48fdd704b`), the New Item dialog works without jQuery (`27a3f2343`).
- **CSV export**: category view settings and the current list filters, ordering and pagination are carried into CSV links (`92a60892c`, `2917547d3`).
- **Language packs**: missing translation files were added and packs can be installed (`2b500e783`).
- **Files and media**: the file manager, text search and module lists were sped up on large sites (`522081742`), image-picker memory is bounded (`23a82118a`), and the empty preview box is hidden when no file is selected (`8bb3c67d9`).
- **Uploads**: when an uploader is not available, the item form now explains why instead of showing a broken uploader (`231ba2f05`).
- **Routing and links**: strict SEF redirects, print links for embedded items and bare numeric item IDs were fixed (`67cdfbdc4`, `f2f757cb9`).

## Change index

| Commit | Summary | Docs impact |
| --- | --- | --- |
| [`7c9b1a618`](https://github.com/FLEXIcontent/flexicontent-cck/commit/7c9b1a618) | Multilingual reviews, machine translation of reviews and items, review notifications | New tutorial, updated review guide and options |
| [`f769679ed`](https://github.com/FLEXIcontent/flexicontent-cck/commit/f769679ed) | Category landing item and short child URLs | New tutorial, category options |
| [`da007b8ee`](https://github.com/FLEXIcontent/flexicontent-cck/commit/da007b8ee) | Comments / Questions field, review improvements, non-blocking frontend assets | New tutorial and field page, updated options |
| [`51d76adbb`](https://github.com/FLEXIcontent/flexicontent-cck/commit/51d76adbb) | Custom H1, no jQuery in search modules | New tutorial, content type/category options |
| [`dd727b8b2`](https://github.com/FLEXIcontent/flexicontent-cck/commit/dd727b8b2) | Six Flexisyspro features moved into core | New tutorial and plugin page, workflow/CSV options |
| [`95420cc1c`](https://github.com/FLEXIcontent/flexicontent-cck/commit/95420cc1c) | Faster filter counts, scheduled-publication expiry | New tutorial |
| [`1bbdea1b4`](https://github.com/FLEXIcontent/flexicontent-cck/commit/1bbdea1b4) | `item_actions` field plugin | New field page |
| [`586e61dc3`](https://github.com/FLEXIcontent/flexicontent-cck/commit/586e61dc3) | Voting stars drawn with CSS masks | Updated review guide |
| [`92a60892c`](https://github.com/FLEXIcontent/flexicontent-cck/commit/92a60892c) | Category view settings applied to CSV exports and author profiles | Updated CSV guide |
| [`48fdd704b`](https://github.com/FLEXIcontent/flexicontent-cck/commit/48fdd704b) | Administrator pages without shared jQuery loader | Compatibility note |
| [`2b500e783`](https://github.com/FLEXIcontent/flexicontent-cck/commit/2b500e783) | Missing translation files, installable language packs | Packaging note |
| Remaining commits | Bug fixes, security hardening and internal maintenance | No separate page |

The remaining commits fix routing, SEF/print links, uploads, imports, FaLang forms, filters, cache rebuilds, ordering, permissions and manager lists. They are part of the same post-5.5 code line but do not add configuration options or workflows that need their own documentation.
