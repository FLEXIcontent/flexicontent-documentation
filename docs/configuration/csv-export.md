---
sidebar_position: 11
---

# CSV export

Columns and format used when exporting items to CSV.

:::info[Source]
This page is generated from `admin/config.xml` and the official `en-GB.com_flexicontent.ini` / `fr-FR.com_flexicontent.ini` language files of FLEXIcontent 5.x.
:::

### Frontend

| Option | Description | Values | Default |
| --- | --- | --- | --- |
| **CSV export**<br />`show_csvbutton` | Enable CSV Export functionality | — | `0` |

### Backend

| Option | Description | Values | Default |
| --- | --- | --- | --- |
| **CSV export**<br />`show_csvbutton_be` | Enable CSV Export functionality | — | `0` |

### Options

| Option | Description | Values | Default |
| --- | --- | --- | --- |
| **Column Headers**<br />`csv_export_header` | — | — | `1` |

### CSV file format

| Option | Description | Values | Default |
| --- | --- | --- | --- |
| **Field (Column) separator**<br />`csv_export_field_sep` | — | — | `,` |
| **Item Separator**<br />`csv_export_item_record_sep` | Multiple characters recommended e.g : \n~~ for new line enter: \n | — | `\n` |
| **Exported fields**<br />`__exported_fields` | — | — | `0` |

#### Multi-value / multi-property fields

| Option | Description | Values | Default |
| --- | --- | --- | --- |
| **Multivalue separator**<br />`csv_export_field_multivalue_sep` | By defaut %% | — | `%%` |
| **Multi-property separator**<br />`csv_export_field_mprop_sep` | Fields that have multiple properties per value | — | `!!` |

## Changes after 5.5

- Filtered CSV export now runs in batches through the Items model. The current list filters, ordering and pagination are kept between batches, including the Items title filter when no search scope is selected (PR [#1554](https://github.com/FLEXIcontent/flexicontent-cck/pull/1554), [#1532](https://github.com/FLEXIcontent/flexicontent-cck/pull/1532)).
- Category view settings are also applied to CSV exports and author profiles (PR [#1553](https://github.com/FLEXIcontent/flexicontent-cck/pull/1553)).
- When no fields are configured for export, the interface now explains why (PR [#1526](https://github.com/FLEXIcontent/flexicontent-cck/pull/1526)).
- Import mappings and automatic values work in core; Flexisyspro is no longer required. See [Flexisyspro features now in core](../tutorials/flexisyspro-to-core.md) and [Import and export content](../tutorials/import-export.md).
