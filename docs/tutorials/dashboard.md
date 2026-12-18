---
sidebar_position: 2
title: Customize the dashboard
description: Reorganize the FLEXIcontent administration dashboard, add tiles, and export or import a layout.
---

# Customize the dashboard

**Audience**: Joomla administrators with `core.admin` on FLEXIcontent.  
**Time**: 5 to 10 minutes.  
**New in 5.5**: the dashboard can be reorganized, renamed, resized, and exported.

The dashboard is the FLEXIcontent home page (`Components > FLEXIcontent`). It gathers launch tiles for managers, waiting items, and system information.

## 1. Open the dashboard

In Joomla administration: **Components > FLEXIcontent**.

The page contains:

- top **notifications**: post-installation to complete, configuration not saved, missing categories or menu, InnoDB database engine note;
- a **block grid** with tiles and system cards.

### Default blocks

| Block | Content |
|---|---|
| **Content editing** | Items, Categories, Files, Comments |
| **Types & fields** | Types, Fields, Tags |
| **Waiting for action** | pending, revised, in progress or draft items |
| **Content display** | Templates, Search indexes, Search Logs, Statistics, Reviews |
| **Users & Groups** | Users, Groups |
| **System info** | version check, PHP/database requirements, about |
| **Expert Usage** | Import, Plugins - Fields, Plugins - System, Plugins - Flexicontent |
| **Help** | Support |

Two blocks are **always present** and cannot be deleted: **Waiting for action** and **System info**. You can still move, resize, and rename them.

:::note[Condition]
The customization button appears only after post-installation and the first configuration save, and only for users with `core.admin`.
:::

## 2. Use tiles and shortcuts

A tile opens the corresponding manager when you click its icon or label:

- **Items**, **Categories**, **Types**, **Fields**, **Tags**, **Users**, **Groups** have a “+” link next to the label: it opens creation directly.
- For **Items**, “+” first shows a type selection, then the form.
- **Search Logs**, **Plugins - Fields**, **Plugins - System**, **Plugins - Flexicontent** and **Support** open in a modal window.
- Depending on configuration, **Comments** points to JComments, Komento, or a custom URL. **Reviews** appears only when reviews are enabled and a Voting field with `allow_reviews > 0` exists.

In **Waiting for action**, expand an accordion to see the affected items, then click a title to open it in an edit modal. The **Show all (Items manager)** link opens the full list with the matching state filter:

- **Pending**: `filter_state=PE`
- **Revised version**: `filter_state=RV`
- **In progress**: `filter_state=IP`
- **Draft**: `filter_state=OQ`

**System info** displays:

- **Update check**: **OK**, **Update available** or **Check failed**;
- **PHP/DB Requirements**: **OK**, **Notice** or **Warning**;
- **About FLEXIcontent**: GPL license and credits.

## 3. Enter customization mode

Click **Customize dashboard** at the bottom of the grid.

The edit bar appears with:

| Button | Action |
|---|---|
| **Export** | downloads the current layout as `flexicontent-dashboard.json` |
| **Import** | loads a layout JSON file |
| **Add block** | creates a new empty block |
| **Default layout** | restores the original layout |
| **Cancel** | leaves without saving and reloads the page |
| **Save** | saves the layout and reloads the page |

The displayed hint is: *“Drag blocks and buttons to reorder them, rename them by clicking on their text, use the width buttons to resize blocks.”*

## 4. Reorganize blocks

1. Grab the `⋮⋮` handle at the top of a block and drag it to the desired position.
2. Click the block title and type a new name (100 characters maximum).
3. Use the width buttons **1/4**, **1/3**, **1/2**, **2/3** or **1/1**.
4. Pick a background color; the `↺` (**Reset color**) button restores the default color.
5. The `✕` button deletes a custom block, or removes a tile from a block.

:::tip[Responsive behavior]
On screens narrower than 1200 px, the grid switches to a single column: selected widths no longer have a visual effect.
:::

## 5. Add or edit a tile

### Built-in tile

1. Click **+ Add button**.
2. In **FLEXIcontent buttons** or **Standard buttons**, click the desired chip.
3. Already used chips are disabled: each built-in button can appear only once.
4. Click **Add**.

On a built-in tile, the editor `+` button shows or hides its creation link (“Show / hide the \"+\" (create) link”).

### Custom link

1. In **+ Add button**, open **Custom link**.
2. Fill **Title**, **URL**, **Icon** and **Open in**:
   - **Same window**
   - **New tab**
   - **Modal popup**
3. Click **Add**; to edit an existing link, click its pencil `✎` then **Save**.

Accepted URLs are `http://`, `https://`, `mailto:` and relative URLs. `javascript:`, `data:` and URLs starting with `//` are rejected. A URL is limited to 1000 characters.

## 6. Export, import, or reset

- **Export** creates a `flexicontent-dashboard.json` file: useful to back up your layout or copy it to another site.
- **Import** validates the file in the browser, then applies the layout in the editor. A message confirms: *“Layout imported. Review it and click Save to apply it.”* If the file is invalid: *“The file is not a valid FLEXIcontent dashboard layout”*.
- **Default layout** restores the original layout.

:::caution[Import is not save]
After importing, click **Save**. Until you save, no change is permanently applied.
:::

## 7. Related dashboard settings

In **Components > FLEXIcontent > Configuration**, **Dashboard** tab:

| Setting | Effect |
|---|---|
| **Help** (`support_url`) | Support tile URL |
| **Show version check** (`show_updatecheck`) | `Yes`: automatic check; `No`: check when opening the slide |
| **Hide buttons** (`dashboard_buttons_hide`) | Legacy setting: only applies while no custom layout has been saved |
| **Disable sliders** (`dashboard_sliders_disable`) | Hides accordions: pending, revised, in progress, draft, version |
| **Modal item edit** (`dashboard_modal_item_edit`) | Opens item edit in a popup |
| **Disable FC logo**, **Hide license and credits** | System card customization |

:::warning[Permissions are not layout]
Hiding a button does not remove access to the corresponding view; access is still controlled by Joomla permissions. The layout is **global to the component**, stored in `com_flexicontent` parameters: all `core.admin` users see the same layout.
:::

## See also

- [Customize manager lists and columns](./lists-and-columns.md)
- [Backend Managers configuration](../configuration/backend-managers.md)
