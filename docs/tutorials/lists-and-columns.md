---
sidebar_position: 3
title: Customize manager lists and columns
description: Hide, resize, reorder and sort columns in FLEXIcontent manager tables.
---

# Customize manager lists and columns

**Audience**: editors, content managers and administrators.  
**Time**: 5 minutes.  
**New in 5.5**: the same column tools are available in 11 managers, with resizing, reordering and a context menu.

All FLEXIcontent managers display results as a table: **Items**, **Categories**, **Fields**, **Tags**, **File manager**, **Types**, **Templates**, **Groups**, **Users**, **Search** and **Reviews**. You can adapt each table to your workflow.

## 1. Open the column picker

In a manager, click the **Columns** button (`icon-contract`) above the table. A badge shows the total number of columns.

The box opens to the right of the button. It contains an eye chip for each column:

- **Hide column**: hides a visible column;
- **Show column**: shows a hidden column.

Two buttons complete the box:

- **Reset widths**: restores default widths;
- **Reset columns**: restores order and visibility, then reloads the page.

Close the box with **Escape** or by clicking outside.

## 2. Act directly on the header

| Gesture | Result |
|---|---|
| Drag the right edge of a header | Resize the column |
| Double-click the right edge | **Fit width to content** |
| Drag the header | Move the column |
| Right-click the header | Context menu: **Hide column**, **Fit width to content**, **Reset widths**, **Reset columns** |

Tooltip labels are: **Drag to move the column**, **Hide column**, **Show column**, **Fit width to content**.

:::note[Limits]
The checkbox column (`cb`) always stays first and cannot be hidden. The **Title** column cannot be hidden either. The minimum column width is 48 px.
:::

If a column becomes wider than the screen, a horizontal scrollbar appears automatically. Below 992 px width, custom widths are not frozen: the table remains fluid.

## 3. Where are your settings stored?

Settings are stored **in your browser** (`localStorage`) under a key specific to each table, for example `fcTbl:adminListTableFCitems`.

They include:

- hidden columns;
- column order;
- widths.

They are **not** stored in Joomla and therefore do not follow a user from one computer to another. Separate settings can exist for:

- **Items** filtered by type (`adminListTableFCitems_type_<id>`) and all-types list;
- **advanced** and **basic** search;
- **file manager** and **file picker**.

To start over: **Reset widths** (no reload) or **Reset columns** (reload).

## 4. Practical case: the Items list

### Available columns

`Order`, checkbox, `Notes`, `Status`, `Title`, `Author`, `Language`, `Associations`, `Type name`, `Template`, custom field columns (`extra_<field>`), `Access`, `Categories`, `Tags`, `Created`, `Revised`, `Hits`, `Votes`, `Ratings`, `ID`.

Click a header to sort the list (for example `Created`, `Hits` or `Rating`). The button next to the **Title** header clears the current search; the one next to **Status** clears the state filter.

### Category and tag counters (new in 5.5)

In **Categories** and **Tags** columns, a blue badge shows the total number of linked items. Click it to filter the list immediately on that category or tag.

:::warning[Counter scope]
This counter reflects **all** items in the category or tag, regardless of the active list filters. The filter applied by the badge uses the `ALL` state.
:::

Clickable tag names open the tag edit screen if you have permission. Otherwise, the name is displayed as plain text.

### Display a custom field column

An administrator can add field columns in **Configuration > Items manager > Items manager extra fields**. Once selected, the column appears in the list (`extra_<name>`) and can be hidden, moved or resized like others.

The **Items manager columns appearance** setting can display the raw value, a check mark, or cleaned and trimmed HTML (**Clean HTML and trim**, 100 characters by default, adjustable via **Trim chars**).

The **Skip columns** setting permanently hides some columns (`Language`, `Associations`, `Categories`, `Tags`, `Template`, `Access`, `Author`, `Created`, `Modified`, `Hits`, `Votes`, `Ratings`, `ID`): unlike the **Columns** picker, the user cannot show them again.

## 5. Practical case: the file manager

The **Columns** button gives access to all manager columns: `Num`, `ID`, `Thumb`, `Title`, `Custom 1`, `Custom 2`, `State`, `Access`, `Language`, `Size`, `Hits`, `URL secure`, `Download stamping`, `Usage`, `Items`, `Uploader`, `Upload time`, `E-storage`, `Remove`.

### Custom 1 / Custom 2 columns (new in 5.5)

These columns exist only if the corresponding property is enabled, globally or in at least one File field. Their label comes from configuration; if fields use different labels, the column appears as **Custom 1** / **Custom 2** with a tooltip listing them.

:::note
Custom properties are not available in `folder_mode`.
:::

### In the file picker

The picker also provides:

- a **check-all** box in the header and toolbar;
- a selected files counter `[data-picker-count]`;
- an **Items** column showing how many items use the file (`-` for a pending file not yet linked);
- row actions **View** or **Download** and **Edit File** (or **Edited by another admin** if the file is locked).

:::caution
The check-all box selects only the current page. Bulk actions apply only to checked boxes.
:::

## 6. Sorting, filters and reordering

- **Sorting**: click a column header; hidden `filter_order` and `filter_order_Dir` fields are updated automatically.
- **Manual reordering**: up/down arrows or drag-and-drop in managers that support it (Items if `draggable_reordering=1`, Categories, Fields).
- **Filters and pagination**: each manager has its search, filters, page limit and result count. Filter buttons reset pagination to the first page.

In **Configuration > Items manager**, you can choose the type tab style (**Browser tabs**, **Hanging tabs**, **Underline**, **Flat**, **Pills**, **Bootstrap tabs**), the filter style (**Classic** or **Modern**) and their application (**Instant** or **Apply button**).

## Good to know

- Column tools are active in 11 views; older selectors (`itemelement`, `tagelement`, `fccategoryelement`, `mediadatas`) still use the old system.
- The **Notes** column is automatically hidden when all its cells are empty; it cannot be shown again while it stays empty.
- Double-clicking a header edge fits the width to content, capped at 600 px.
- **Reset columns** clears the current table settings and reloads the page.

## See also

- [Customize the dashboard](./dashboard.md)
- [Manage files and media](./files-and-media.md)
- [Backend Managers configuration](../configuration/backend-managers.md)
