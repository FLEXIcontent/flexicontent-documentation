---
sidebar_position: 17
---

# System — Flexisyspro

FLEXIcontent shortcodes: display fields, items and links anywhere in content.

:::info[Source]
This page reflects the `flexisyspro` system plugin after PR [#1554](https://github.com/FLEXIcontent/flexicontent-cck/pull/1554). The features that used to require the plugin for CSV export, imports, collaboration email and expiry mail are now in core; see [Flexisyspro features now in core](../tutorials/flexisyspro-to-core.md).
:::

## Installation and state

The plugin is included in the FLEXIcontent package but is **disabled by default** on new installs and is not enabled automatically on update. Enable it from **Extensions → Plugins** only if your content uses shortcodes. Joomla preserves its state on future updates.

The plugin description links to its bundled shortcode examples (`plugins/system/flexisyspro/docs/description.html`).

## Options

| Option | Description | Values | Default |
| --- | --- | --- | --- |
| **Replace FIELDs anywhere**<br />`replace_fields` | Replace field shortcodes in content. | `0` = No<br />`1` = Yes | `1` (Yes) |
| **Replace ITEMs anywhere**<br />`replace_items` | Replace item shortcodes in content. | `0` = No<br />`1` = Yes | `1` (Yes) |
| **Replace LINKs anywhere**<br />`replace_links` | Replace link shortcodes in content. | `0` = No<br />`1` = Yes | `1` (Yes) |
| **Debug replacements**<br />`debug_replacements` | Show messages when a field name/id or item id is not found. | `0` = No<br />`1` = Yes | `0` (No) |

Keep **Debug replacements** off in production: it is intended for finding wrong shortcode names.

## Shortcode reference

Shortcodes are replaced anywhere in the site's HTML output (component and modules). They are processed in two passes: during `onBeforeCompileHead` the fields/items/links are rendered (so a field can still add CSS/JS to the page head), and during `onAfterRender` the shortcode text is replaced with the rendered HTML.

:::note[Scope]
Replacements run on the **site** only, for HTML documents. They are skipped in the administrator, for non-HTML documents (feed, JSON, raw, etc.) and on the item edit form. Field and item shortcodes inside a rendered shortcode are not replaced recursively.
:::

### `{flexi_field:…}` — display a field

```text
{flexi_field:%field name or id%  item:%item_id | current%  method:%method_name%}
```

| Property | Required | Meaning |
| --- | --- | --- |
| target (after `:`) | yes | Field **name** (e.g. `field29`) or numeric field **ID** (e.g. `29`). IDs are resolved against `#__flexicontent_fields`. |
| `item` | yes | Item ID, or `current`. With `current`, the item is taken from the request `id` in item view, from `authorid` in category view, and no item is used elsewhere. |
| `method` | no | Field display method passed to `FlexicontentFields::renderFields()`. Defaults to `display`. The value is sanitized to CMD characters (letters, digits, `-`, `_`). |

```text
{flexi_field:field29  item:117}
{flexi_field:field29  item:117  method:display}
{flexi_field:29       item:117  method:display}
{flexi_field:29       item:current  method:display}
```

### `{flexi_item:…}` — render an item

```text
{flexi_item:%item_id%  ilayout:%template_name%}
{flexi_item:profile  user:%user_id%  ilayout:%template_name%}
{flexi_item:profile  author_of:%item_id% | current%  ilayout:%template_name%}
```

| Form | Meaning |
| --- | --- |
| `{flexi_item:4444 ilayout:mydefault}` | Render item **4444** with the item layout `mydefault` (same as `flexicontent_html::renderItem()`). `ilayout` is optional and CMD-filtered; omit it to use the default layout. |
| `{flexi_item:profile user:137 ilayout:mydefault}` | Render the **profile item** of user 137. The item ID comes from the user's `authordescr_itemid` setting in `#__flexicontent_authors_ext`. |
| `{flexi_item:profile author_of:441 ilayout:mydefault}` | Render the profile item of the **author of item 441**. |
| `{flexi_item:profile author_of:current}` | Render the profile item of the author of the currently viewed item (only meaningful in item view). |

### `{flexi_link:…}` — item or category link

```text
{flexi_link:[item | cat]  [id | alias | title]:value  linktext:[_title_ | _noclose_ | "custom text"]}
```

| Property | Meaning |
| --- | --- |
| target (after `:`) | `item` for an item link, `cat` for a category link. |
| `id` | Numeric ID of the item/category. |
| `alias` | Item/category alias, e.g. `alias:my-article`. |
| `title` | Exact item/category title; use quotes when it contains spaces, e.g. `title:"My article"`. |
| `linktext` | `_title_` or omitted: use the target's title. `_noclose_`: do not write `</a>`; supply your own HTML and close with `{/flexi_link}`. Any other quoted string becomes the link text. |

The URL is built with `FlexicontentHelperRoute::getItemRoute()` / `getCategoryRoute()`, so SEF settings and language-specific menu items are respected.

```text
{flexi_link:cat   id:38   linktext:_title_}
{flexi_link:item  id:577  linktext:_title_}
{flexi_link:item  alias:my-article  linktext:_title_}
{flexi_link:item  id:577  linktext:_noclose_} Some HTML {/flexi_link}
{flexi_link:item  id:577  linktext:"Some custom text"}
{flexi_link:item  title:"Title of item 577"}
{flexi_link:cat   title:"Title of category 38"}
```

### Troubleshooting replacements

- Enable **Debug replacements** temporarily: an unresolved shortcode is replaced by `REPLACEMENT NOT FOUND: …` instead of being removed silently.
- Check that the matching **Replace FIELDs / ITEMs / LINKs** switch is enabled.
- For `item:current` and `author_of:current`, make sure the shortcode is displayed on an item page (or a category view with `authorid` for `item:current`).
- A `profile` shortcode needs the author to have a profile item set (`authordescr_itemid` in the author settings).
- Titles in `{flexi_link:… title:…}` must match the stored title exactly, including case and accents.

## Migration note

If you used Flexisyspro only for CSV features, import mappings, *Collaborate (email)* or expiry emails, you can leave the plugin disabled. Configure those features in FLEXIcontent instead:

- [CSV export](../configuration/csv-export.md)
- [Import and export content](../tutorials/import-export.md)
- [Workflow](../configuration/workflow.md)

## See also

- [Flexisyspro features now in core](../tutorials/flexisyspro-to-core.md)
- [Plugins](./index.md)
