# Simple Analytics (unofficial) – Server-side GTM Tag Template

An **unofficial** server-side Google Tag Manager tag template for [Simple Analytics](https://www.simpleanalytics.com/),
the privacy-friendly analytics. It sends page views and events from a client (e.g. GA4) via the
[Simple Analytics server-side API](https://docs.simpleanalytics.com/events/server-side), without the
Simple Analytics script in the browser.

Settings follow the official [Simple Analytics web tag](https://github.com/simpleanalytics/google-tag-manager):
ignore pages, overwrite domain name, strict UTMs, ignore metrics, hash mode and metadata work the same way, so
moving from the web tag to the server container needs as few changes as possible. GA4 enhanced measurement
events become automated events (downloads, outbound links, email and phone links) instead of custom events.

This template is not affiliated with or supported by Simple Analytics.

![Template Status](https://img.shields.io/badge/Community%20Template%20Gallery%20Status-submitted-orange) ![Repo Size](https://img.shields.io/github/repo-size/mbaersch/simple-analytics-server) ![License](https://img.shields.io/github/license/mbaersch/simple-analytics-server)

## Setup

1. Import `template.tpl` in your server container under *Templates → Tag Templates → New → ⋮ → Import*.
2. Create a tag and add a trigger for the events to send, e.g. all events of the GA4 client.

Simple Analytics needs no key: data belongs to the website in your dashboard with the same domain name as
`page_location`, or the one set with *Overwrite domain name*.

## Mapping of event data

| Event data | Simple Analytics |
|---|---|
| `page_view` | page view |
| other `event_name` | event, name cleaned to letters, numbers and underscores like `sa_event()` |
| `page_location` | `hostname`, `path` (without query and hash), `https`, UTM codes |
| `page_referrer` | `referrer` (without query and hash), `unique` |
| `user_agent`, else `user-agent` header of request | `ua` |
| `language` | `language` (e.g. `de-de` → `de-DE`) |
| `screen_resolution` | `screen_width`, `screen_height` |
| *Time zone*, else event parameter `timezone` | `timezone` – Simple Analytics derives the country from it |

**Unique visits:** like the script, a page view counts as unique if its referrer is empty or from another
site. Reloads and back navigation, which the script detects in the browser, cannot be told apart on the
server.

**Country:** GA4 does not send the time zone of the visitor. Without it, Simple Analytics shows no country.
Add it as event parameter `timezone` in your web container, e.g. with a Custom JavaScript variable
`function() { return Intl.DateTimeFormat().resolvedOptions().timeZone; }`, or set *Time zone* to a variable.

**User agent:** Simple Analytics marks default user agents of request libraries as bots. Without a visitor user
agent, or with the user agent ignored, the tag sends `ServerSide/1.0 (+https://<hostname>/)`, as recommended by
Simple Analytics.

## Events

With *Use events* (default on), all events except `page_view` are sent as events, with the same `path` as page
views. *Event parameters as metadata* adds none (default), all (except GA4 internals such as `client_id`,
`ga_session_id`, `x-ga-*`) or selected event parameters. Metadata values must be text, numbers or booleans;
other values such as `items` are dropped.

### Automated events

With *Use automated events* (default on), GA4 enhanced measurement events get the names of the automated events
of the Simple Analytics script:

| GA4 event | Simple Analytics event | Metadata |
|---|---|---|
| `file_download` | `download_<file name>` | `url` |
| `click` with `outbound` | `outbound_<link_domain>` | `url` |
| `click` with `mailto:` link | `email_<address>` | `email` |
| `click` with `tel:` link | `phone_<number>` | `phone` |

Other `click` events are sent as event `click`.

## Settings of the web tag

| Web tag | Server tag |
|---|---|
| Use events / automated events | GA4 events and enhanced measurement events, see above |
| Collect Do Not Track page views | Reads the `DNT` header of the request: without this option, nothing is sent for visitors with Do Not Track |
| Overwrite domain name | same |
| Allow additional URL parameters | not available: the documented server-side API has no field for query parameters |
| Ignore metrics | same for referrer, UTM codes, country, user agent, screen size and language, which are sent by default. Session IDs, time on page, scrolled and viewport size are only measured by the script in the browser, so they cannot be ignored here. |
| Ignore pages | same, for page views: exact path or `*` as wildcard, case insensitive |
| Enable Strict UTMs | same: without it, `source`, `medium` etc. without `utm_` prefix and `ref` count as well |
| Page view tracking mode | same: hash mode adds the hash of `page_location` to the path |
| Simple Analytics metadata | same, added to page views and events |
| Custom domain, auto collect | not needed: the tag sends to the Simple Analytics API, page views come from `page_view` events |

## Debugging

The tag fails if `page_location` (and with it the hostname) or the event name is missing, or if Simple Analytics
responds with a status other than 2xx. Skipped data (ignored page, Do Not Track, page views or events switched
off) is not an error. All of this is written to the console in preview mode, prefixed with
`[Simple Analytics tag]`.

## Permissions

| Permission | Scope |
|---|---|
| Reads event data | any |
| Sends HTTP requests | `https://queue.simpleanalyticscdn.com/events` |
| Reads request | `user-agent` and `dnt` headers |
| Logs to console | debug mode only |

## Development

The tests in the `___TESTS___` section of `template.tpl` run in the GTM template editor (*Tests → Run
tests*). For quick local checks of the template logic there is a Node runner with a minimal emulation of
the sandbox APIs:

```bash
node res/run-tests.js            # VERBOSE=1 also prints the logToConsole output
```

It does not replace the test run in GTM: the real sandbox, permissions and API behavior are only checked
there.

## License

[Apache License 2.0](LICENSE)
