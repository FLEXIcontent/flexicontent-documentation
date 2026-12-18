---
sidebar_position: 12
title: Custom H1 headings
description: Replace the item or category H1 with a custom string, a language key or a field-based template.
---

# Custom H1 headings

**Audience**: editors and template designers.  
**Time**: 5–10 minutes.  
**Added after 5.5** by PR [#1518](https://github.com/FLEXIcontent/flexicontent-cck/pull/1518).

A **Custom H1** replaces the title used in the `<h1>` of an item or category page. When it is empty, the page behaves exactly as before. Content types can also define an **H1 template** used by all their items.

## 1. Item custom H1

1. Open an item in the administrator or frontend form.
2. In the **Metadata** section, fill **Custom H1** (`custom_h1`).
3. Save. The value is used instead of the title in the H1.

The item value accepts:

- plain text;
- a **language string key**, for example `COM_MYSITE_DOWNLOAD_HEADING`;
- `{field_name}` placeholders, replaced by the value of that field, e.g. `{title}`, `{price}`;
- `<span class="…">` markup for styling.

Multiple values are joined with commas. Example:

```text
Download LANG_STRING {title}
```

:::note[Precedence]
An item's own **Custom H1** wins over the content type **H1 template**. If both are empty, the item title is used.
:::

## 2. Content type H1 template

1. Go to **Components → FLEXIcontent → Content types** and edit a type.
2. Set **H1 template** (`h1_template`) to the same kind of value as the item Custom H1.
3. Save. Items of this type that have no Custom H1 now use the template.

This is useful for a consistent prefix or suffix, for example `Product: {title}` on every product page.

## 3. Category custom H1

1. Open **Components → FLEXIcontent → Categories** and edit the category.
2. In the metadata options, fill **Custom H1** (`custom_h1`).
3. Optionally use a language key in **Alternative Page Title** as well, so the page title can be translated too.

Categories accept plain text and language keys. Field placeholders are not available for categories.

## 4. Allowed markup and heading levels

For security, only `<span class="…">` is allowed in a custom H1. All other markup is escaped. Language keys are resolved in the current site language.

When a custom H1 is printed, the existing page title is rendered as an **H2** instead of an H1, so the page keeps a single H1.

## 5. Template overrides

The bundled FLEXIcontent layouts already print `$item->custom_h1` / `$category->custom_h1` and switch the page heading to H2.

If your template provides its own `item.php` or `category_category.php`, it must do the same. Use the already-built, safe value:

```php
<?php if (!empty($item->custom_h1)) : ?>
    <?php echo $item->custom_h1; ?>
<?php endif; ?>
```

For a category:

```php
<?php if (!empty($this->category->custom_h1)) : ?>
    <?php echo $this->category->custom_h1; ?>
<?php endif; ?>
```

Do not run a language-key lookup or field substitution yourself in the template: `FlexicontentCustomH1::build()` has already done it. SEO layout files in `seo/item/layouts/title.php` and `seo/category/layouts/title.php` may modify the value before output.

## See also

- [Content types — options](../content-types/options.md)
- [Categories — options](../categories/options.md)
- [Templates — structure](../templates/structure.md)
