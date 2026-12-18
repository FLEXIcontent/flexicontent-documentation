---
sidebar_position: 9
title: Multilingual reviews and machine translation
description: Configure DeepL, Google Translate, OpenAI or Anthropic, then translate items and reviews or send review notifications.
---

# Multilingual reviews and machine translation

**Audience**: administrators and content managers.  
**Time**: 15–20 minutes.  
**Added after 5.5** by PR [#1506](https://github.com/FLEXIcontent/flexicontent-cck/pull/1506).

FLEXIcontent can translate **items** and **reviews** with a configurable translation service. Reviews are also language-aware: the ratings of the translated versions of an item are shared, and a review translation can be shown with a link back to the original.

## 1. Choose a translation engine

1. Go to **Components → FLEXIcontent → Options → Basic → Multi-language → Machine translation**.
2. Set **Translation engine** (`translation_engine`):
   - `None (manual translation)` — no automatic translation;
   - `DeepL`, `Google Translate`, `OpenAI` or `Anthropic`.
3. Enable each service you want to keep available with **Use DeepL / Use Google Translate / Use OpenAI / Use Anthropic**. A service can be switched off without deleting its keys.

| Service | Credentials | Notes |
| --- | --- | --- |
| DeepL | **DeepL API key** (`translation_deepl_key`) | Use an API plan key (free-plan keys end in `:fx`), not a DeepL Translator subscription. |
| Google Translate | **Google API key** (`translation_google_key`) | Google Cloud project with Cloud Translation API enabled and billing configured. |
| OpenAI | **OpenAI API key**, **OpenAI models** | API-platform key with a paid balance and access to the Responses API. Models are entered one per line; the first is the default. |
| Anthropic | **Anthropic API key**, **Anthropic models** | Claude Console key with a paid balance. Models are entered one per line. |

Keys are checked when the Options page opens and again while they are typed. **Test** translates a short sample and reports usage; DeepL usage is shown in the settings and in the translation window.

### Rotation and HTML

| Option | Recommended value | Purpose |
| --- | --- | --- |
| `translation_rotation` | `No` for one key, `Keys within a service` or `All enabled services` | With rotation, the next key is used after the failures selected below. The key that worked is tried first next time. |
| `translation_deepl_switch`, `translation_google_switch` | `limit, key, other` | Failures that move to the next key/service: limit reached, refused key, other service or connection errors. |
| `translation_preserve_html` | `Yes` | Keeps HTML tags in place. Reviews are plain text, so their line breaks are preserved. |
| `translation_openai_reasoning`, `translation_anthropic_reasoning` | `Model default` | Lower effort is faster and cheaper; translation rarely needs more. A value the model refuses stops the translation with the service's answer. |
| `translation_anthropic_fallback` | `Yes` | On supported models, Anthropic retries a declined text on another recommended model. |
| `translation_llm_prompt` | Default is fine | Instructions sent to OpenAI/Anthropic. `{lang}` is the target language, `{source}` the original. The answer format is added automatically. |

:::warning[Language models and rotation]
OpenAI and Anthropic do **not** take part in key rotation. List several model IDs if you want to choose another one when translating items.
:::

Long texts are split at service limits; with HTML preservation, splits are made between elements. An answer that damages tags, links, classes, IDs or curly-bracket constructs is refused and nothing is saved.

## 2. Translate items in bulk

1. Open **Components → FLEXIcontent → Items**.
2. Select the items and choose **Translate selected items** (also available as *Translate (many items) to 1 language*).
3. Choose the **target language**, the engine and, for a language model, the model.
4. Select what to translate: **Title**, **Description**, **SEO** metadata, **Alias** and the desired text fields.
5. Optionally enable **Remember** to keep the choices for the next translation. The **Translate on/off** control can temporarily disable translation without clearing the choices.
6. Run the task. Existing translations are skipped; usage is refreshed after each request.

The item translation writes to the translation associated with the target language. It does not create a new association for you.

## 3. Enable multilingual reviews

1. Edit the **Voting** field and open the review settings:
   - **Multilingual reviews** (`reviews_multilang`) = `Yes`;
   - **Show untranslated reviews** (`reviews_show_untranslated`) = `No` to show only the page language and available translations;
   - **Automatic translation on publication** (`reviews_auto_translate`) = `Yes` if moderators approve reviews in several languages.
2. In **Components → FLEXIcontent → Reviews**, use the language filter and the quick view to inspect review translations.
3. Use the **Translate** button in a review edit form to translate its title and text without saving yet; batch translation is available from the reviews list.

On the site, a translated review carries a button to switch back to the original text. A visitor who already voted on another language version changes that vote instead of adding a second one.

## 4. Get review notifications by email

1. Go to **Options → Workflow → Notifications → Review notifications**.
2. Set **Enable review notifications** (`enable_review_notifications`) to `Yes`. It is off by default.
3. Choose the events:
   - **New reviews** (`rv_notify_new`) — on by default;
   - **Edited reviews** (`rv_notify_edited`) — off by default;
   - **Which reviews** (`rv_notify_scope`) — all reviews, or only those waiting for approval. This depends on the Voting field's approval setting.
4. Choose recipients in **User groups** (`usergrps_notify_review`) or the **User id/names list** (`userlist_notify_review`) — IDs or usernames, comma separated.
5. **Send emails as BCC** (`rv_nf_send_as_bcc`) hides recipients from each other and uses the site administrator address as main recipient.
6. Add optional **Extra custom text** (`text_notify_review`).

The two Joomla mail templates are **Review submitted** and **Review edited**. Edit them in **System → Mail Templates**, filtering on **FLEXIcontent**. Useful tags include `{ITEM_TITLE}`, `{ITEM_URL}`, `{REVIEW_TITLE}`, `{REVIEW_TEXT}`, `{REVIEW_RATING}`, `{REVIEW_STATUS}`, `{REVIEW_LANGUAGE}`, `{REVIEWER_NAME}`, `{REVIEW_URL_BE}` and `{NOTIFY_TEXT}`. The *edited* template also has `{REVIEW_TITLE_OLD}` and `{REVIEW_TEXT_OLD}`. Conditional `{if ...}...{/if}` blocks support `rating`, `approved`, `guest`, `catid`, `lang`, `type_id`, `item_id`, `author_id` and `editor_id`.

The email is sent as soon as the review is stored, before automatic translation. A sending failure is logged but never prevents the review from being saved. Blocked users and invalid addresses are skipped.

## Troubleshooting

| Symptom | Check |
| --- | --- |
| `No translation engine is selected` | Set `translation_engine` in Options → Basic → Multi-language. |
| `The API key of … is empty` | Enter the key of the selected service, then press **Test**. |
| `All N keys failed` | Check the key, its balance and the failures selected in the rotation switches. |
| A model refuses the reasoning value | Choose `Model default` or a value accepted by that model. |
| Damaged translation error | Lower the text complexity or disable HTML preservation only for plain-text fields; nothing was saved. |
| No email on a new review | Confirm `enable_review_notifications`, the event switches and the recipients; check the Joomla mail templates. |

## See also

- [Collect votes and reviews](./reviews-and-votes.md)
- [Options — general configuration](../configuration/options.md)
- [Workflow](../configuration/workflow.md)
