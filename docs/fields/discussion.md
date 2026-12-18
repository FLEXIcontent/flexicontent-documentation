---
sidebar_position: 39
---

# Comments / Questions

Comments or questions and answers on items, with threaded replies, moderation, likes, emoji reactions and machine translation.

:::info[Source]
This page documents the `discussion` field plugin added after FLEXIcontent 5.5. See the [step-by-step guide](../tutorials/comments-and-questions.md) for configuration examples.
:::

## Discussion

### Basic

| Option | Description | Type | Values | Default |
| --- | --- | --- | --- | --- |
| **Mode**<br />`dc_mode` | Comments: visitors comment and reply. Questions: one level of answers, with seller/author answers first and highlighted. | `multilist` | `comments` = Comments<br />`questions` = Questions | `comments` |
| **Placement**<br />`dc_placement` | Where the list and form appear. *Counter + template* prints the button at the field position and the list from the item template. | `multilist` | `0` = Inline<br />`1` = Modal window<br />`2` = Counter + template | `0` (Inline) |
| **Modal preload**<br />`dc_modal_preload` | Load the modal content before the window is opened. | `radio` | `0` = No<br />`1` = Yes | `1` (Yes) |
| **Hidden comments**<br />`dc_page_hidden` | Percentage threshold for loading comments in pages. | `number` | 0–100 | `20` |
| **Button with the number above the list**<br />`dc_counter_top` | Show a button with the comment count above the list; a click scrolls to the form. | `radio` | `0` = No<br />`1` = Yes | `1` (Yes) |
| **Number in category views and modules**<br />`dc_counter_in_lists` | Show the comment count next to each item in lists. | `radio` | `0` = No<br />`1` = Yes | `1` (Yes) |

### Posting

| Option | Description | Type | Values | Default |
| --- | --- | --- | --- | --- |
| **Who can write**<br />`dc_submit_by` | Guests provide a name and, if required, an email address. | `multilist` | `0` = Nobody<br />`1` = Anyone<br />`2` = Logged users<br />`3` = Access level | `2` |
| **Access level**<br />`dc_submit_access` | Joomla access level used when *Access level* is selected. | `accesslevel` | — | `1` |
| **Guest email**<br />`dc_guest_email` | Require an email address from guests. | `radio` | `0` = No<br />`1` = Yes | `1` (Yes) |
| **Approval**<br />`dc_approval` | Which new comments wait for a moderator. The item owner, official groups and users who can publish the item are never moderated. | `radio` | `0` = None<br />`1` = Of guests<br />`2` = All | `1` |
| **Clickable links**<br />`dc_links` | Whose external links are clickable. Links to your own site always are. | `list` | `all`, `registered`, `trusted`, `none` | `registered` |
| **Maximum length**<br />`dc_max_length` | 0 = no limit. HTML is removed; BBCode such as `[b]`, `[i]`, `[quote]`, `[code]`, `[url]` is allowed. | `number` | 0–60000 | `1000` |
| **Notify the commenters**<br />`dc_subscribe` | Offer a checkbox so commenters get replies and new comments by email, with an unsubscribe link. | `radio` | `0` = No<br />`1` = Yes<br />`2` = Yes, checked by default | `1` |
| **Reply levels**<br />`dc_reply_levels` | Indentation depth of replies. Deeper replies show whom they answer. | `list` | `0`–`5` | `2` |

### Seller / author

| Option | Description | Type | Values | Default |
| --- | --- | --- | --- | --- |
| **Groups**<br />`dc_official_groups` | Members answer on behalf of the shop/site and get an official badge. | `usergrouplist` | — | — |
| **Badge**<br />`dc_official_label` | Badge text; a language string key can be used. Empty: translated *Author*. | `text` | — | — |

### Likes and reactions

| Option | Description | Type | Values | Default |
| --- | --- | --- | --- | --- |
| **Who can like**<br />`dc_likes` | Users cannot like their own comments; guests are recognised by IP. | `multilist` | `0` = Disabled<br />`1` = Logged users<br />`2` = Anyone | `1` |
| **Buttons**<br />`dc_likes_style` | Thumb icons or Like/Dislike texts. | `radio` | `icons`, `text` | `icons` |
| **Dislikes**<br />`dc_dislikes` | Allow dislikes when likes are enabled. | `radio` | `0` = No<br />`1` = Yes | `1` (Yes) |
| **Who can react**<br />`dc_reactions` | Emoji reactions next to the likes. | `multilist` | `0` = Disabled<br />`1` = Logged users<br />`2` = Anyone | `1` |
| **Icon set**<br />`dc_reactions_icons` | Bundled icon style, or the visitor's system emoji. | `list` | `flat`, `color`, `3d`, `noto`, `hc`, `system` | `flat` |
| **Reactions offered**<br />`dc_reactions_set` | Reactions visitors may choose. Empty: the default set. | `fcdcreactions` | like, love, haha, wow, sad, angry, fire, clap, think | love, haha, wow, sad, fire, clap |

### List

| Option | Description | Type | Values | Default |
| --- | --- | --- | --- | --- |
| **Default sorting**<br />`dc_sort` | Visitors can change the order; replies stay chronological. | `list` | `newest`, `oldest`, `popular` | `newest` |
| **Comments per page**<br />`dc_page_size` | Top-level comments loaded at once. | `number` | 1–50 | `10` |
| **Replies shown**<br />`dc_replies_shown` | Replies visible before *Show more replies*. | `number` | 0–50 | `3` |

### Languages

| Option | Description | Type | Values | Default |
| --- | --- | --- | --- | --- |
| **Multilingual**<br />`dc_multilang` | Show the comments of all language translations of the item together. | `multilist` | `0` = No<br />`1` = Yes | `0` (No) |
| **Show untranslated comments**<br />`dc_show_untranslated` | Show a comment in its original language when no translation exists. | `radio` | `0` = No<br />`1` = Yes | `0` (No) |
| **Machine translation**<br />`dc_auto_translate` | Translate approved comments into the published languages with the configured engine. | `radio` | `0` = No<br />`1` = Yes | `0` (No) |
| **Translation note**<br />`dc_translation_note` | Show a note on machine-translated comments. | `radio` | `0` = No<br />`1` = Yes | `1` (Yes) |

## Viewing

The field is hidden in the item form and in the backend (`frontend_hidden = 1`, `backend_hidden = 1`).

| Option | Description | Type | Values | Default |
| --- | --- | --- | --- | --- |
| **Show in clients**<br />`show_in_clients` | Desktop, tablet, mobile. | `fccheckbox` | — | all |
| **Show in views**<br />`show_in_views` | Item, category lists, module. | `fccheckbox` | — | all |
| **Display label**<br />`display_label` | Show the field label. | `radio` | `0` = No<br />`1` = Yes | `0` (No) |
| **Show no access message**<br />`show_acc_msg` | Show a message when access is denied. | `multilist` | `0` = No<br />`1` = Yes | `0` (No) |
| **No access message**<br />`no_acc_msg` | Custom no-access message. | `text` | — | — |

## See also

- [Comments and questions](../tutorials/comments-and-questions.md)
- [Multilingual reviews and machine translation](../tutorials/machine-translation.md)
