---
sidebar_position: 10
title: Comments and questions
description: Add threaded comments or questions to items, moderate them, enable reactions and import JComment comments.
---

# Comments and questions

**Audience**: site editors and moderators.  
**Time**: 15 minutes.  
**Added after 5.5** by PR [#1512](https://github.com/FLEXIcontent/flexicontent-cck/pull/1512).

The **Comments / Questions** field (`discussion`) adds visitor comments or product questions to an item. It supports threaded replies, guest posting, moderation, likes/dislikes, emoji reactions, quoting, multilingual comments and email notifications. See the [field reference](../fields/discussion.md) for every option.

## 1. Create the field

1. Go to **Components → FLEXIcontent → Fields → New** and choose type **Comments / Questions**.
2. Set the main options:

| Option | Recommended value | Meaning |
| --- | --- | --- |
| `dc_mode` | `Comments` or `Questions` | Questions have one level of answers. Answers from the item owner and official groups are shown first with a badge. |
| `dc_placement` | `Inline` | Inline renders the list and form where the field is placed. Other choices are *Modal window* and *Counter + template*. |
| `dc_submit_by` | `Logged in users` or `Anyone` | Guests give a name and, if required, an email address. |
| `dc_approval` | `Of guests` | None, guests only, or all comments. The item owner and moderators are never moderated. |
| `dc_max_length` | `1000` | `0` means no limit. HTML is removed; BBCode such as `[b]`, `[i]`, `[quote]`, `[code]` and `[url]` is allowed. |
| `dc_reply_levels` | `2` | Depth of indented replies in comments mode. |
| `dc_page_size` | `10` | Top-level comments loaded at once; the rest use **Show more**. |
| `dc_official_groups` | Your support/seller group | Members get an official badge; their answers are first in questions mode. |

3. Assign the field to the relevant content types and place it in an item field position. Inline placement needs no template change.

### Counter + template placement

With `dc_placement = 2`, the button with the comment count is rendered at the field position and the list is rendered by the item template. Default FLEXIcontent templates print it after the reviews. In a custom template, add where the list should appear:

```php
<?php echo $item->fields['comments']->display_list; ?>
```

Replace `comments` with the field name. The field must be in a template field position or in the `renderonly` position.

## 2. Likes, reactions and quoting

- **Likes** (`dc_likes`): disabled, logged users or anyone. Users cannot like their own comments; guests are recognised by IP. Choose icons or *Like*/*Dislike* text with `dc_likes_style`.
- **Dislikes** (`dc_dislikes`): on by default when likes are enabled.
- **Reactions** (`dc_reactions`): emoji reactions with icon sets `flat` (default), `color`, `3d`, `noto`, `hc` or `system` (the visitor's own emoji font). Pick the offered reactions in `dc_reactions_set`. A user can give one reaction per comment; giving the same one again removes it.
- **Quoting**: use *Quote* on a comment to insert a selected fragment into a reply. moderator and official badges are shown next to the author name.

## 3. Notify moderators and commenters

### Moderator emails

1. Go to **Options → Workflow → Notifications → Comment and question notifications**.
2. Enable **Enable discussion notifications** (`enable_discussion_notifications`).
3. Choose **New comments and questions** (`dc_notify_new`) and **Replies and answers** (`dc_notify_replies`). Replies written by managers in the backend are not sent.
4. Select **User groups** (`usergrps_notify_discussion`) or a **User id/names list** (`userlist_notify_discussion`).
5. Use **Send emails as BCC** (`dc_nf_send_as_bcc`) to hide recipient addresses.

The templates are **Comment or question submitted** and **Reply or answer submitted**, editable in **System → Mail Templates** (filter on FLEXIcontent). They support tags such as `{ITEM_TITLE}`, `{ITEM_URL}`, `{COMMENT_URL}`, `{COMMENT_KIND}`, `{COMMENT_TEXT}`, `{COMMENT_STATUS}`, `{AUTHOR_NAME}`, `{COMMENT_URL_BE}` and `{NOTIFY_TEXT}`, plus `{if ...}` blocks with variables including `approved`, `guest`, `reply`, `questions` and `official`.

### Subscriber emails

Set **Notify the commenters** (`dc_subscribe`) to `Yes` or `Yes, checked by default`. A commenter then receives an email when someone replies to their comment and when new comments are posted on the item. Every email contains an unsubscribe link. These emails also use Joomla mail templates.

## 4. Moderate comments

Open **Components → FLEXIcontent → Comments / Questions**. The manager offers threaded and flat views, filters by state/kind/item, approval, inline editing and batch translation. The FLEXIcontent dashboard includes a button and a list of comments awaiting moderation.

On the site, a moderator or official author can allow or disable external links for a single comment; links to your own site are always clickable. The **Clickable links** field option (`dc_links`) controls who else may post clickable URLs: everyone, logged users, moderators/official authors or nobody.

## 5. Multilingual comments and import

- **Multilingual** (`dc_multilang`) shows the comments of all translations of the item together. Each comment keeps its language.
- **Show untranslated comments** (`dc_show_untranslated`) = `Yes` shows comments that have no translation in the page language.
- **Machine translation** (`dc_auto_translate`) translates approved comments into published languages with the engine configured in [machine translation](./machine-translation.md).
- **Import from JComment**: use the **Import** button in the comments manager. Existing JComment likes and reactions are displayed.

## Good to know

- The field is hidden from the item form and from the backend (`frontend_hidden` and `backend_hidden` are set to `1`): it only renders on the frontend.
- The default counter in category views and modules is controlled by `dc_counter_in_lists`.
- The lightbox, voting script and discussion styles are loaded without blocking the first paint. Custom scripts that call `GLightbox()` during page load must wait for `DOMContentLoaded`.

## See also

- [Comments / Questions field reference](../fields/discussion.md)
- [Multilingual reviews and machine translation](./machine-translation.md)
- [Customize the dashboard](./dashboard.md)
