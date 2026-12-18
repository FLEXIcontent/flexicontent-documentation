---
sidebar_position: 13
title: Faster filter counts
description: Understand the optimized option counts and the two optional database migrations for large FLEXIcontent sites.
---

# Faster filter counts

**Audience**: administrators of large sites.  
**Time**: 10 minutes to understand; maintenance window to install optional database objects.  
**Changed after 5.5** by PR [#1561](https://github.com/FLEXIcontent/flexicontent-cck/pull/1561).

FLEXIcontent shows how many items match each option of a checkbox, radio, select or multiple-select filter. The fast count path has been widened and now expires counts at scheduled publication boundaries. Two optional database changes can further reduce work on very large sites; neither is created by a normal install or upgrade.

## 1. What changed without any database change

The built-in fast path now:

- accepts up to **32 options** (previously six), with printable option codes up to **64 bytes**;
- keeps the counts for leftover values — options renamed or removed from the field but still stored on items — and groups only those remaining rows in one narrow query;
- expires cached counts when an item's publication start or end date is crossed, instead of waiting for an unrelated cache refresh;
- accepts a field only when every value group seen in the database is accounted for exactly once.

It falls back to the standard `GROUP BY` query when codes collide under the database collation, a value is longer than 64 bytes, there are more than 50 leftover values, an extra filter predicate is active, or the visible ID list is too fragmented. The regular Joomla filter cache and its expiry policy are unchanged.

No setup is required: this is part of the component code.

:::note[Optional database objects still limited]
The precomputed-count table and the lookup index described below still accept only **six plain ASCII codes**. Widening to 32 printable codes applies to the query path that does not use those objects.
:::

## 2. Optional precomputed filter counts

This migration creates a separate InnoDB table `#__flexicontent_filter_blocks` and three triggers on the field-relations table. Each row stores counts for one field and 1,000 consecutive item IDs.

1. Test on a copy first. The normal installation does not create the table or triggers.
2. Back up the database and check with the DBA that trigger creation is allowed. Avoid cascading foreign keys into the source table.
3. Install the application code first. Confirm the table and trigger names are unused.
4. In `admin/installation/` of the source repository, replace `#__` with the site's table prefix (including the trailing underscore) and run, in order:
   - `filter-count-blocks.sql`
   - `filter-count-blocks-refresh.sql`
5. Verify all three triggers and compare counts with a guest and a restricted account, with the filter cache empty.

The refresh is a full rebuild in a serializable transaction and can block writes: run it during a maintenance window, never from a web request.

Inserts, updates and deletes invalidate the affected rows in the same transaction. A move invalidates both the old and new locations. Missing groups are counted live; repeat the refresh after bulk changes or when coverage drops. `TRUNCATE`, table replacement, trigger removal or a partial restore bypass invalidation — take the site offline and reinstall/refresh the optional objects before serving requests again. Never copy summary rows between sites.

To remove the feature, run `filter-count-blocks-remove.sql` during maintenance, clear the filter cache and verify the counts use the original query path.

## 3. Optional filter lookup index

This alternative adds an invisible generated column `fc_filter_value` and an index `fc_filter_lookup` to `#__flexicontent_fields_item_relations`. MySQL/MariaDB keeps the index updated; there is no scheduled rebuild and no extra service.

Before installing:

- Test on a copy with MySQL 8.0.30+ or MariaDB 10.11.19+ and InnoDB. Other engines and older versions should keep the existing count method.
- Use a field with up to six fixed ASCII codes (letters, digits, `_` or `-`), 1–64 characters long.
- Check that the table default and `value` column share the same character set and collation, and that `fc_filter_value` / `fc_filter_lookup` are unused.
- Check disk space: the index covers every row of the field-relations table and adds write overhead. On a small or effectively cached site, the cost may exceed the saving.

Back up, schedule a low-traffic window, and run the two statements from `admin/installation/filter-lookup-index.sql` once, substituting the site prefix. Verify with `SHOW FULL COLUMNS` and `SHOW INDEX`: the generated column must be invisible, carry the comment `fc_filter_value_v1`, use a matching collation, and the index must be ordered by field, value, item.

Rollback:

```sql
ALTER TABLE `#__flexicontent_fields_item_relations` DROP INDEX `fc_filter_lookup`;
ALTER TABLE `#__flexicontent_fields_item_relations` DROP COLUMN `fc_filter_value`;
```

The standard count path resumes on new requests. No option data exists only in the index.

:::warning[Choose one path at a time]
The precomputed table and the lookup index are independent opt-in changes. Install only what you have tested, and recheck after moving a site or restoring a backup. Export tools must preserve invisible generated columns and keys.
:::

## See also

- [Use advanced search](./advanced-search.md)
- [Fields](../fields/index.md)
- [Options — general configuration](../configuration/options.md)
