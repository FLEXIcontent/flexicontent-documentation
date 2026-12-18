---
sidebar_position: 14
title: Flexisyspro features now in core
description: Configure the features that moved out of Flexisyspro into FLEXIcontent core, and keep the plugin only for shortcodes.
---

# Flexisyspro features now in core

**Audience**: administrators upgrading from sites that used Flexisyspro.  
**Time**: 10 minutes.  
**Changed after 5.5** by PR [#1554](https://github.com/FLEXIcontent/flexicontent-cck/pull/1554).

Several features that previously required the **Flexisyspro** system plugin now run in FLEXIcontent core. The plugin remains available for **shortcodes** and is added to the package, but it is installed **disabled by default** (`27cc79ecc`). You no longer need to enable it for the features below.

## What moved into core

| Former Flexisyspro feature | Where it is now | What to configure |
| --- | --- | --- |
| Filtered CSV export in batches | Items manager / CSV export | Existing **CSV export** options; the current list filters, ordering and pagination are preserved between batches. |
| Import mappings and automatic values | CSV import | Existing field import settings. PHP evaluator code is shared between field types and still requires Super User rights. Invalid transformations abort the import instead of saving incomplete data. |
| *Collaborate (email)* button | Item form and component options | **Options → Workflow → Collaborate by email** (`enable_collaboration_email`). |
| Item expiry emails | Component options and the standard system plugin | **Options → Workflow → Item expiry emails** (`expiration_notifications`). |
| Field/value processing used by shortcodes | FLEXIcontent core | No separate option; core handles the field processing. |

Flexisyspro itself now only **replaces FIELD, ITEM and LINK shortcodes** anywhere in content. Its `debug_replacements` option is off by default.

## 1. Enable collaboration by email

1. Go to **Options → Workflow** and set **Collaborate by email** (`enable_collaboration_email`) to **Yes**. It is off by default.
2. In the administrator item form, an editor with item-edit permission can use **Email a co-author a link to edit this item**.
3. Enter the co-author's address, an optional subject/message and submit with a valid POST token.

The email uses Joomla's mailer and the **signed-in editor's reply address**. The recipient still needs permission to edit the item. Blocking the plugin no longer removes this feature; blocking the component option does.

## 2. Enable expiry notifications

1. Go to **Options → Workflow → Notifications** and set **Item expiry emails** (`expiration_notifications`) to **Yes**.
2. Set **Days before or after expiry** (`expiration_notify_days`), e.g. `30,15,7,2,0,-1` (default). Negative values are days after expiry.
3. Choose whether to **Notify the item owner** (`expiration_notify_owner`, default Yes) and which **user groups** (`expiration_notify_groups`) receive a copy.
4. With **Hide group email addresses using BCC** (`expiration_send_as_bcc`, default Yes), set **Main recipient for BCC** (`expiration_main_recipient`) or leave it blank to use the site sender address.

Checks run when a page loads, at most once every 15 minutes, through the standard FLEXIcontent system plugin. Owner and group deliveries are tracked separately, including items that have been rescheduled.

## 3. CSV export and import

- CSV export uses the existing administrator export setting and the Items model query. Filtering and ordering are kept across batches, and the execution budget is measured in seconds.
- The **Items title filter** is used when no search scope is selected, matching what the Items manager shows.
- CSV links keep the current filters, ordering and pagination (PR [#1532](https://github.com/FLEXIcontent/flexicontent-cck/pull/1532)).
- Import mappings and automatic values no longer depend on Flexisyspro; see [Import and export content](./import-export.md).
- If no fields are configured for export, the interface now explains why (PR [#1526](https://github.com/FLEXIcontent/flexicontent-cck/pull/1526)).

## 4. Upgrade checklist

1. Update FLEXIcontent. Flexisyspro is installed/updated but left disabled if it was not already enabled.
2. Enable **Collaborate by email** and/or **Item expiry emails** only if you used those features before.
3. Test one filtered CSV export and one import with mappings on a copy of the site.
4. Enable Flexisyspro only if your content uses `[FIELD …]`, `[ITEM …]` or `[LINK …]` shortcodes. Keep its debug option off in production.

:::warning[Shortcodes after upgrade]
Joomla preserves the plugin's enabled state on updates. If shortcodes stop working, check that Flexisyspro is enabled and that the three replacement switches are still on. All accepted call formats are listed in the [shortcode reference](../plugins/system-flexisyspro.md#shortcode-reference); the same examples are linked from the plugin description in **Extensions → Plugins**.
:::

## See also

- [System — Flexisyspro](../plugins/system-flexisyspro.md)
- [Workflow](../configuration/workflow.md)
- [CSV export](../configuration/csv-export.md)
- [Import and export content](./import-export.md)
