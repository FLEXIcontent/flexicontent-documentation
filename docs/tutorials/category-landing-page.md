---
sidebar_position: 11
title: Use a category landing item
description: Display an item at a category address and enable short child URLs such as /news/school-reopens.
---

# Use a category landing item

**Audience**: category managers.  
**Time**: 5 minutes.  
**Added after 5.5** by PR [#1508](https://github.com/FLEXIcontent/flexicontent-cck/pull/1508).

A FLEXIcontent category can display an **item at the category address** instead of the normal category listing. A second option produces short URLs for the items of that category.

## 1. Set the landing item

1. Go to **Components → FLEXIcontent → Categories** and edit the category.
2. In the basic parameters, set **Landing item** (`landing_item_id`) to the item that should be shown at the category URL.
3. Save and visit the category menu link.

Requirements and behaviour:

- The selected item must have this category as its **main category**. An item that only has the category as a secondary category is not eligible.
- For a **shared category** (language association), FLEXIcontent uses the item associated with the visitor's language.
- Clear the selection to return to the ordinary category listing.
- URLs of other items in the category keep working normally; the landing item replaces only the category page itself.

:::tip[Use case]
Use a landing item for a category "News" whose menu entry should show a featured story, while the other stories remain reachable from the listing and from navigation modules.
:::

## 2. Enable short child URLs

In the same category, set **Short child URLs** (`short_child_urls`) to **Yes**.

Articles whose **main category** is this category then use the category's menu address followed directly by their alias:

```text
/news/school-reopens
```

Instead of the longer route that includes the category and item slugs.

- The option applies with or without a landing item.
- It does **not** change items that merely share the category as a secondary category.
- It uses the site's existing SEF settings and language-specific menu items; it does not create new menu entries.

## 3. Check the result

1. Empty the Joomla cache if the site uses page caching.
2. Open the category link: the landing item should appear, with its own metadata and breadcrumbs resolved through the category.
3. Open an article link and confirm the short URL resolves and that print/SEF redirects still work.
4. On a multilingual site, repeat in each language to confirm the associated landing item is used.

## Troubleshooting

| Symptom | Cause |
| --- | --- |
| The category listing is still displayed | No landing item selected, or the selected item's main category is different. |
| The wrong language item appears | The language associations are missing; associate the landing item with the other translations. |
| Short URLs are not applied | The item's main category is not the category with the option, or SEF/URL rewriting is disabled in Joomla. |
| Old links return 404 | The site has cached routes; rebuild the Joomla cache and check menu item aliases. |

## See also

- [Categories — options](../categories/options.md)
- [Category views](../configuration/category-views.md)
- [Menu links](../menu-links/index.md)
