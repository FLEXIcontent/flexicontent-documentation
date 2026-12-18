---
sidebar_position: 40
---

# Item actions

Print, email, PDF, edit, state, delete and approval buttons rendered as a field, so they can be placed anywhere in an item template.

:::info[Source]
This page documents the `item_actions` field plugin added after FLEXIcontent 5.5 (commit `1bbdea1b4`).
:::

## Viewing

| Option | Description | Type | Values | Default |
| --- | --- | --- | --- | --- |
| `frontend_hidden` | Hidden from the frontend item form. | `hidden` | — | `1` |
| `backend_hidden` | Hidden from the backend item form. | `hidden` | — | `1` |

### Display

| Option | Description | Type | Values | Default |
| --- | --- | --- | --- | --- |
| **Show in clients**<br />`show_in_clients` | Desktop, tablet, mobile. | `fccheckbox` | — | all |
| **Show in views**<br />`show_in_views` | Item, category lists, module, backend. | `fccheckbox` | — | all |

### Label and access

| Option | Description | Type | Values | Default |
| --- | --- | --- | --- | --- |
| **Display label**<br />`display_label` | Show the field label. | `radio` | `0` = No<br />`1` = Yes | `0` (No) |
| **Show no access message**<br />`show_acc_msg` | Show a message when access is denied. | `multilist` | `0` = No<br />`1` = Yes | `0` (No) |
| **No access message**<br />`no_acc_msg` | Custom no-access message. | `text` | — | — |

### Export

| Option | Description | Type | Values | Default |
| --- | --- | --- | --- | --- |
| **Include in CSV export**<br />`include_in_csv_export` | Export raw or rendered values. | `multilist` | `0` = No<br />`1` = Raw values<br />`2` = Rendered values | `0` (No) |

## Layout

| Option | Description | Type | Values | Default |
| --- | --- | --- | --- | --- |
| **Values layout**<br />`viewlayout` | Layout used to render the buttons. | `fclayout` | `value_default` | `value_default` |

### Display options

| Option | Description | Type | Values | Default |
| --- | --- | --- | --- | --- |
| **Display mode**<br />`display_mode` | *Auto* respects the component/menu `btn_grp_dropdown` setting. The other modes force a dropdown or inline row. | `multilist` | `0` = Auto<br />`1` = Force dropdown<br />`2` = Force inline | `0` (Auto) |
| **Dropdown icon class**<br />`btn_grp_dropdown_class` | Icon class for the dropdown toggle. Empty uses the existing parameter or `icon-options`. | `text` | — | empty |
| **Container CSS class**<br />`container_class` | Extra class added to the buttons container, in addition to `buttons`. | `text` | — | empty |

### Buttons to include

Each switch defaults to **Yes**. Normal FLEXIcontent permissions still apply; legacy `show_*_icon` settings are enabled when the corresponding switch is on.

| Option | Description | Type | Default |
| --- | --- | --- | --- |
| **Print button**<br />`show_print` | Show the print button. | `radio` | `1` (Yes) |
| **Email button**<br />`show_email` | Show the email button. | `radio` | `1` (Yes) |
| **PDF button**<br />`show_pdf` | Show the PDF button. | `radio` | `1` (Yes) |
| **Edit button**<br />`show_edit` | Show the edit button. | `radio` | `1` (Yes) |
| **State button**<br />`show_state` | Show the publish/state button. | `radio` | `1` (Yes) |
| **Delete button**<br />`show_delete` | Show the delete button. | `radio` | `1` (Yes) |
| **Approval button**<br />`show_approval` | Show the approval button (controlled by state and ACL). | `radio` | `1` (Yes) |

### Compatibility

| Option | Description | Type | Values | Default |
| --- | --- | --- | --- | --- |
| **Prevent legacy duplicate**<br />`use_legacy_guard` | Mark the item when this field renders buttons, so patched legacy templates do not also print their hardcoded buttons. | `radio` | `0` = No<br />`1` = Yes | `1` (Yes) |

## Good to know

- In dropdown mode the labels are shown next to the icons (`show_icons = 2`).
- A PDF or email fallback link is generated when the core helper returns no button and the page is not already in print mode.
- Remove the field from a content type (or switch every button off) if your template already renders the hardcoded buttons and is not patched.

## See also

- [Create a field](./create-a-field.md)
- [Templates — item](../templates/item.md)
- [Buttons](../configuration/buttons.md)
