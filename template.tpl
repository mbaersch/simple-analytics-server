___TERMS_OF_SERVICE___

By creating or modifying this file you agree to Google Tag Manager's Community
Template Gallery Developer Terms of Service available at
https://developers.google.com/tag-manager/gallery-tos (or such other URL as
Google may provide), as modified from time to time.


___INFO___

{
  "type": "TAG",
  "id": "cvt_temp_public_id",
  "version": 1,
  "securityGroups": [],
  "displayName": "Simple Analytics (unofficial)",
  "categories": [
    "ANALYTICS"
  ],
  "brand": {
    "id": "mbaersch",
    "displayName": "mbaersch",
    "thumbnail": "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAEAAAABABAMAAABYR2ztAAAAMFBMVEX//////v7//P3/9PX/3eH/uMH/anz/W27/Umb/UWX/UGX/UGT/T2T/TGH/SV//RFsCqK6YAAAA2klEQVR42u3VMW7CMBTG8f97pNkqpQydGELaAyAKN+A6jNyFqRPHYGKsaMtcQWpxgMYLbNidEEOiN8GC4tH6yXp6n58ta+yltOA6IGnaDI7CBJ03KhN8OMa5AfbrjaTkRpGnz2+7SOmKDWKlt2tUyaVFjWCUxV8LyNzLzBs1rH6W77320hpZhMcputhbYW1daqf5JAcbxOrYPiBXGRztPgNKDmi/YXj/XAqE8gEIpdbB6FU9WTIRISaTywly/i8KgiO+wFeG5pQ1sPOdAey8DOG0kWENtGneAfgH83M18jp42hcAAAAASUVORK5CYII="
  },
  "description": "Unofficial Simple Analytics server tag: sends page views and events from GA4 and other clients, with settings like the Simple Analytics web tag (ignore pages, UTMs, metadata).",
  "containerContexts": [
    "SERVER"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "CHECKBOX",
    "name": "collectPageviews",
    "checkboxText": "Collect page views",
    "simpleValueType": true,
    "defaultValue": true,
    "help": "page_view events are sent as page views. Path, referrer, UTM codes and unique visits come from page_location and page_referrer."
  },
  {
    "type": "CHECKBOX",
    "name": "enableEvents",
    "checkboxText": "Use events",
    "simpleValueType": true,
    "defaultValue": true,
    "help": "All other events are sent as events. Simple Analytics stores event names with letters, numbers and underscores only, like sa_event: other characters become underscores."
  },
  {
    "type": "GROUP",
    "name": "eventsGroup",
    "displayName": "",
    "groupStyle": "NO_ZIPPY",
    "subParams": [
      {
        "type": "CHECKBOX",
        "name": "enableAutomatedEvents",
        "checkboxText": "Use automated events",
        "simpleValueType": true,
        "defaultValue": true,
        "help": "Converts GA4 enhanced measurement events to automated events of Simple Analytics: file_download to download_<file name>, outbound click to outbound_<domain>, clicks on mailto: and tel: links to email_<address> and phone_<number>."
      },
      {
        "type": "RADIO",
        "name": "paramsMode",
        "displayName": "Event parameters as metadata",
        "radioItems": [
          {
            "value": "none",
            "displayValue": "None"
          },
          {
            "value": "all",
            "displayValue": "All (except GA4 and request internals)"
          },
          {
            "value": "list",
            "displayValue": "Selected parameters"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "none",
        "help": "Metadata values must be text, numbers or booleans. Other values, e.g. items, are dropped."
      },
      {
        "type": "TEXT",
        "name": "paramsExcluded",
        "displayName": "Excluded parameters",
        "simpleValueType": true,
        "valueHint": "e.g. debug_mode, page_title",
        "help": "Comma separated.",
        "enablingConditions": [
          {
            "paramName": "paramsMode",
            "paramValue": "all",
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "paramsIncluded",
        "displayName": "Parameters",
        "simpleValueType": true,
        "valueHint": "e.g. form_id, method",
        "help": "Comma separated.",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "enablingConditions": [
          {
            "paramName": "paramsMode",
            "paramValue": "list",
            "type": "EQUALS"
          }
        ]
      }
    ],
    "enablingConditions": [
      {
        "paramName": "enableEvents",
        "paramValue": true,
        "type": "EQUALS"
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "advancedSettingsSection",
    "displayName": "Simple Analytics – Advanced settings",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "CHECKBOX",
        "name": "collectDnt",
        "checkboxText": "Collect Do Not Track page views",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "By default, we do not collect page views and events from visitors with Do Not Track enabled (DNT header of the request). Enable this option to collect data from all visitors."
      },
      {
        "type": "CHECKBOX",
        "name": "hostnameToggle",
        "checkboxText": "Overwrite domain name",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "By default, the domain name of page_location is collected.\n\nYou can overwrite it for a few reasons:\n1. Keep data in the same website property after a domain change.\n2. Combine multiple domains into one website property in your dashboard.\n3. Collect data under a different domain than the one shown in the browser.\n\nIf you're not sure what this means, leave this disabled."
      },
      {
        "type": "TEXT",
        "name": "hostname",
        "displayName": "Enter hostname, such as example.com",
        "simpleValueType": true,
        "valueHint": "example.com",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "enablingConditions": [
          {
            "paramName": "hostnameToggle",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "ignoreMetricsToggle",
        "checkboxText": "Ignore metrics",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "Only non-personal data is collected. If you want to limit data collection even further, you can ignore specific metrics here. Session IDs, time on page, scrolled and viewport size are not available on the server."
      },
      {
        "type": "CHECKBOX",
        "name": "ignoreMetricReferrer",
        "checkboxText": "Referrer (referrer)",
        "simpleValueType": true,
        "defaultValue": false,
        "enablingConditions": [
          {
            "paramName": "ignoreMetricsToggle",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "ignoreMetricUtm",
        "checkboxText": "UTM codes (utm)",
        "simpleValueType": true,
        "defaultValue": false,
        "enablingConditions": [
          {
            "paramName": "ignoreMetricsToggle",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "ignoreMetricCountry",
        "checkboxText": "Country from time zone (country)",
        "simpleValueType": true,
        "defaultValue": false,
        "enablingConditions": [
          {
            "paramName": "ignoreMetricsToggle",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "ignoreMetricUseragent",
        "checkboxText": "User agent (useragent)",
        "simpleValueType": true,
        "defaultValue": false,
        "enablingConditions": [
          {
            "paramName": "ignoreMetricsToggle",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "ignoreMetricScreensize",
        "checkboxText": "Screen size (screensize)",
        "simpleValueType": true,
        "defaultValue": false,
        "enablingConditions": [
          {
            "paramName": "ignoreMetricsToggle",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "ignoreMetricLanguage",
        "checkboxText": "Language (language)",
        "simpleValueType": true,
        "defaultValue": false,
        "enablingConditions": [
          {
            "paramName": "ignoreMetricsToggle",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "ignorePagesToggle",
        "checkboxText": "Ignore pages",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "Pages to exclude from page views, as in the script: exact path or * as wildcard, e.g. /admin/*. In GTM, this is usually done with triggers, but it is supported here as well."
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "ignorePages",
        "displayName": "Pages to ignore",
        "simpleTableColumns": [
          {
            "defaultValue": "/page-xxx",
            "displayName": "Page path",
            "name": "path",
            "type": "TEXT",
            "isUnique": true,
            "valueHint": "Make sure it starts with a slash.",
            "valueValidators": [
              {
                "type": "REGEX",
                "args": [
                  "^\\/(.*)$"
                ],
                "errorMessage": "The page should start with a slash (/)"
              }
            ]
          }
        ],
        "enablingConditions": [
          {
            "paramName": "ignorePagesToggle",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "strictUtm",
        "checkboxText": "Enable Strict UTMs",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "By default, UTM parameters without the utm_ prefix are accepted as well, and ref counts as utm_source. Enable this option if you only want to collect parameters with the utm_ prefix."
      },
      {
        "type": "SELECT",
        "name": "mode",
        "displayName": "Page view tracking mode",
        "macrosInSelect": false,
        "selectItems": [
          {
            "value": "normal",
            "displayValue": "Normal mode (default)"
          },
          {
            "value": "hash",
            "displayValue": "Hash mode"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "normal",
        "help": "By default, everything after a ? or # is removed from the path, because it may contain private information such as search terms. In hash mode, the hash of page_location is part of the path."
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "metadata",
        "displayName": "Simple Analytics metadata",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Key",
            "name": "key",
            "type": "TEXT"
          },
          {
            "defaultValue": "",
            "displayName": "Value",
            "name": "value",
            "type": "TEXT"
          }
        ],
        "help": "Add custom metadata to all page views and events sent by this tag. Values can be static text or GTM variables.\n\nExample: plan = {{Plan}}, variant = A."
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "serverSection",
    "displayName": "Server-side settings",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "TEXT",
        "name": "timezone",
        "displayName": "Time zone",
        "simpleValueType": true,
        "valueHint": "{{Event Data timezone}}",
        "help": "Simple Analytics derives the country from the time zone of the visitor, e.g. Europe/Berlin. GA4 does not send it: add it as event parameter (e.g. from Intl.DateTimeFormat().resolvedOptions().timeZone) or use a variable. Empty: event parameter timezone, if any."
      },
      {
        "type": "TEXT",
        "name": "timeout",
        "displayName": "Timeout (ms)",
        "simpleValueType": true,
        "valueHint": "2000",
        "valueValidators": [
          {
            "type": "POSITIVE_NUMBER"
          }
        ],
        "defaultValue": "2000"
      }
    ]
  }
]


___SANDBOXED_JS_FOR_SERVER___

const getAllEventData = require('getAllEventData');
const getRequestHeader = require('getRequestHeader');
const getType = require('getType');
const JSON = require('JSON');
const logToConsole = require('logToConsole');
const makeNumber = require('makeNumber');
const makeString = require('makeString');
const Object = require('Object');
const parseUrl = require('parseUrl');
const sendHttpRequest = require('sendHttpRequest');

const ENDPOINT = 'https://queue.simpleanalyticscdn.com/events';

// Event data keys that are mapped to Simple Analytics fields or only describe the request.
const INTERNAL_KEYS = ['event_name', 'page_location', 'page_referrer', 'page_title', 'page_hostname', 'page_path',
  'ip_override', 'user_agent', 'client_id', 'user_id', 'language', 'screen_resolution', 'engagement_time_msec',
  'ga_session_id', 'ga_session_number', 'session_engaged', 'timezone', 'items'];

const UTM_FIELDS = ['source', 'medium', 'campaign', 'content', 'term'];

const eventData = getAllEventData();

/* ---------- helpers ---------- */

// makeString() turns undefined into "undefined"; empty fields must stay empty.
function str(value) {
  return value === undefined || value === null ? '' : makeString(value);
}

function isSet(value) {
  return str(value).trim() !== '';
}

function splitList(value) {
  return str(value).split(',')
    .map(function (s) { return s.trim(); })
    .filter(function (s) { return s !== ''; });
}

function tableColumn(rows, column) {
  return (rows || []).map(function (row) { return str(row[column]).trim(); }).filter(isSet);
}

function isInternalKey(key) {
  return INTERNAL_KEYS.indexOf(key) >= 0 || key.indexOf('x-') === 0 || key.indexOf('x_') === 0;
}

function ignored(metric) {
  return data.ignoreMetricsToggle === true && data[metric] === true;
}

// Same cleaning as sa_event() of the Simple Analytics script: only letters, numbers and underscores.
function cleanEventName(name) {
  const chars = str(name).split('');
  let result = '';
  let underscore = false;
  chars.forEach(function (c) {
    const lower = c.toLowerCase();
    const isAlnum = (lower >= 'a' && lower <= 'z') || (c >= '0' && c <= '9');
    if (isAlnum) {
      result += c;
      underscore = false;
    } else if (!underscore) {
      result += '_';
      underscore = true;
    }
  });
  if (result.charAt(0) === '_') result = result.slice(1);
  if (result.charAt(result.length - 1) === '_') result = result.slice(0, -1);
  return result;
}

// Metadata values must be plain: strings, numbers and booleans.
function addMetadata(target, key, value) {
  const type = getType(value);
  if (type === 'string' || type === 'number' || type === 'boolean') {
    if (value !== '') target[key] = value;
  }
}

/* ---------- page ---------- */

const page = parseUrl(str(eventData.page_location).trim()) || {};

function hostname() {
  if (data.hostnameToggle === true && isSet(data.hostname)) return str(data.hostname).trim();
  return str(page.hostname || eventData.page_hostname).trim();
}

function pagePath() {
  let path = page.pathname || str(eventData.page_path).split('?')[0] || '/';
  if (data.mode === 'hash' && page.hash) path += page.hash.split('?')[0];
  return path;
}

// Same matching as the script: exact path or * as wildcard, case insensitive.
function matchesPattern(path, pattern) {
  const p = (pattern.charAt(0) === '/' ? pattern : '/' + pattern).toLowerCase();
  const value = path.toLowerCase();
  if (p.indexOf('*') < 0) return value === p;
  const parts = p.split('*');
  if (value.indexOf(parts[0]) !== 0) return false;
  let pos = parts[0].length;
  for (let i = 1; i < parts.length; i++) {
    const part = parts[i];
    if (i === parts.length - 1) {
      return part === '' || (value.length - part.length >= pos && value.slice(value.length - part.length) === part);
    }
    const found = value.indexOf(part, pos);
    if (found < 0) return false;
    pos = found + part.length;
  }
  return true;
}

function isIgnoredPage(path) {
  if (data.ignorePagesToggle !== true) return false;
  return tableColumn(data.ignorePages, 'path').some(function (pattern) { return matchesPattern(path, pattern); });
}

function queryValue(name) {
  const params = page.searchParams || {};
  const value = params[name];
  return str(getType(value) === 'array' ? value[0] : value).trim();
}

// UTM parameters with or without utm_ prefix, ref as source; with strict UTMs only utm_ parameters.
function addUtm(payload) {
  if (ignored('ignoreMetricUtm')) return;
  UTM_FIELDS.forEach(function (field) {
    let value = queryValue('utm_' + field);
    if (value === '' && data.strictUtm !== true) {
      value = queryValue(field);
      if (value === '' && field === 'source') value = queryValue('ref');
    }
    if (value !== '') payload[field] = value;
  });
}

function referrerHost(referrer) {
  const host = str((parseUrl(referrer) || {}).hostname).toLowerCase();
  return host.indexOf('www.') === 0 ? host.slice(4) : host;
}

// Like the script: a visit is unique if it does not come from the same site.
function isUnique() {
  const referrer = str(eventData.page_referrer).trim();
  if (referrer === '') return true;
  const own = str(page.hostname).toLowerCase();
  return referrerHost(referrer) !== (own.indexOf('www.') === 0 ? own.slice(4) : own);
}

// Referrer without query and hash, which may contain personal data.
function cleanReferrer() {
  const ref = parseUrl(str(eventData.page_referrer).trim());
  if (!ref || !ref.hostname) return '';
  return ref.protocol + '//' + ref.hostname + (ref.pathname || '');
}

/* ---------- payload ---------- */

function userAgent() {
  const host = hostname();
  // Default user agents of request libraries count as bots, so an own one is used without the visitor's.
  const fallback = 'ServerSide/1.0 (+https://' + host + '/)';
  if (ignored('ignoreMetricUseragent')) return fallback;
  return str(eventData.user_agent || getRequestHeader('user-agent')).trim() || fallback;
}

function language() {
  const parts = str(eventData.language).trim().split('-');
  if (parts[0] === '') return '';
  return parts[0].toLowerCase() + (parts.length > 1 ? '-' + parts[1].toUpperCase() : '');
}

function timezone() {
  return str(isSet(data.timezone) ? data.timezone : eventData.timezone).trim();
}

function baseMetadata() {
  const metadata = {};
  (data.metadata || []).forEach(function (row) {
    const key = str(row.key).trim();
    if (key !== '') addMetadata(metadata, key, row.value);
  });
  return metadata;
}

function eventMetadata(metadata) {
  const mode = data.paramsMode;
  if (mode === 'all') {
    const excluded = splitList(data.paramsExcluded);
    Object.keys(eventData).forEach(function (key) {
      if (!isInternalKey(key) && excluded.indexOf(key) < 0) addMetadata(metadata, key, eventData[key]);
    });
  } else if (mode === 'list') {
    splitList(data.paramsIncluded).forEach(function (key) { addMetadata(metadata, key, eventData[key]); });
  }
  return metadata;
}

function linkHost(url) {
  const host = str((parseUrl(url) || {}).hostname);
  return host.indexOf('www.') === 0 ? host.slice(4) : host;
}

function prefixed(prefix, value) {
  const clean = cleanEventName(value);
  return clean === '' ? '' : prefix + '_' + clean;
}

// GA4 enhanced measurement events as automated events of the Simple Analytics script.
function automatedEvent(name, metadata) {
  const url = str(eventData.link_url).trim();
  if (name === 'file_download') {
    const file = isSet(eventData.file_name) ? str(eventData.file_name) : str((parseUrl(url) || {}).pathname);
    if (url !== '') metadata.url = url;
    return prefixed('download', file.split('/').pop());
  }
  if (name === 'click' && url.indexOf('mailto:') === 0) {
    const email = url.slice(7).split('?')[0];
    metadata.email = email;
    return prefixed('email', email);
  }
  if (name === 'click' && url.indexOf('tel:') === 0) {
    const phone = url.slice(4).split('?')[0];
    metadata.phone = phone;
    return prefixed('phone', phone);
  }
  if (name === 'click' && (eventData.outbound === true || eventData.outbound === 'true')) {
    if (url !== '') metadata.url = url;
    return prefixed('outbound', isSet(eventData.link_domain) ? eventData.link_domain : linkHost(url));
  }
  return '';
}

function buildPayload() {
  const host = hostname();
  if (host === '') return { error: 'hostname is missing (no page_location)' };
  const name = str(eventData.event_name).trim();
  const path = pagePath();
  const payload = { hostname: host, path: path, ua: userAgent() };
  if (page.protocol) payload.https = page.protocol === 'https:';
  const metadata = baseMetadata();

  if (name === 'page_view') {
    if (data.collectPageviews === false) return { skip: 'page views are not collected' };
    if (isIgnoredPage(path)) return { skip: 'page ' + path + ' is ignored' };
    payload.type = 'pageview';
    payload.event = 'pageview';
    payload.unique = isUnique();
    if (!ignored('ignoreMetricReferrer') && cleanReferrer() !== '') payload.referrer = cleanReferrer();
    addUtm(payload);
  } else {
    if (data.enableEvents === false) return { skip: 'events are not collected' };
    payload.type = 'event';
    let event = data.enableAutomatedEvents !== false ? automatedEvent(name, metadata) : '';
    if (event === '') {
      eventMetadata(metadata);
      event = cleanEventName(name);
    }
    if (event === '') return { error: 'event name is missing' };
    payload.event = event;
  }
  if (Object.keys(metadata).length > 0) payload.metadata = metadata;
  if (!ignored('ignoreMetricLanguage') && language() !== '') payload.language = language();
  if (!ignored('ignoreMetricCountry') && timezone() !== '') payload.timezone = timezone();
  if (!ignored('ignoreMetricScreensize')) {
    const size = str(eventData.screen_resolution).split('x');
    const width = makeNumber(size[0]);
    const height = makeNumber(size[1]);
    if (size.length === 2 && width > 0 && height > 0) {
      payload.screen_width = width;
      payload.screen_height = height;
    }
  }
  return { payload: payload };
}

function log(msg, value) {
  if (value === undefined) {
    logToConsole('[Simple Analytics tag] ' + msg);
  } else {
    logToConsole('[Simple Analytics tag] ' + msg, value);
  }
}

// Like the script: no data from visitors with Do Not Track, unless enabled.
const dnt = data.collectDnt !== true && str(getRequestHeader('dnt')).trim() === '1';
const request = dnt ? { skip: 'Do Not Track is enabled' } : buildPayload();

if (request.skip) {
  log('Not sent: ' + request.skip);
  data.gtmOnSuccess();
} else if (request.error) {
  log('ERROR: request not sent: ' + request.error);
  data.gtmOnFailure();
} else {
  sendHttpRequest(ENDPOINT, function (statusCode, headers, responseBody) {
    if (statusCode >= 200 && statusCode < 300) {
      data.gtmOnSuccess();
    } else {
      log('ERROR: Simple Analytics responded with status ' + statusCode, responseBody);
      data.gtmOnFailure();
    }
  }, {
    headers: { 'content-type': 'application/json' },
    method: 'POST',
    timeout: makeNumber(data.timeout) || 2000
  }, JSON.stringify(request.payload));
}


___SERVER_PERMISSIONS___

[
  {
    "instance": {
      "key": {
        "publicId": "read_event_data",
        "versionId": "1"
      },
      "param": [
        {
          "key": "eventDataAccess",
          "value": {
            "type": 1,
            "string": "any"
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "send_http",
        "versionId": "1"
      },
      "param": [
        {
          "key": "allowedUrls",
          "value": {
            "type": 1,
            "string": "specific"
          }
        },
        {
          "key": "urls",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "https://queue.simpleanalyticscdn.com/events"
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "read_request",
        "versionId": "1"
      },
      "param": [
        {
          "key": "headerWhitelist",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "headerName"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "user-agent"
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "headerName"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "dnt"
                  }
                ]
              }
            ]
          }
        },
        {
          "key": "headersAllowed",
          "value": {
            "type": 8,
            "boolean": true
          }
        },
        {
          "key": "requestAccess",
          "value": {
            "type": 1,
            "string": "specific"
          }
        },
        {
          "key": "headerAccess",
          "value": {
            "type": 1,
            "string": "specific"
          }
        },
        {
          "key": "queryParameterAccess",
          "value": {
            "type": 1,
            "string": "any"
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "logging",
        "versionId": "1"
      },
      "param": [
        {
          "key": "environments",
          "value": {
            "type": 1,
            "string": "debug"
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  }
]


___TESTS___

scenarios:
- name: Page view with path, referrer, UTM codes, language and screen size
  code: |-
    runCode(mockData);

    assertThat(requests.length).isEqualTo(1);
    assertThat(requests[0].url).isEqualTo('https://queue.simpleanalyticscdn.com/events');
    assertThat(requests[0].options.method).isEqualTo('POST');
    assertThat(requests[0].body).isEqualTo({hostname: 'shop.example', path: '/p/shirt', ua: 'Mozilla/5.0 Test',
      https: true, type: 'pageview', event: 'pageview', unique: true, referrer: 'https://www.google.com/search',
      source: 'newsletter', medium: 'email', campaign: 'xmas', language: 'de-DE', timezone: 'Europe/Berlin',
      screen_width: 1920, screen_height: 1080});
    assertApi('gtmOnSuccess').wasCalled();
- name: Internal referrer is not unique
  code: |-
    eventData.page_referrer = 'https://www.shop.example/start?q=secret';
    eventData.page_location = 'https://www.shop.example/p';

    runCode(mockData);

    assertThat(requests[0].body.unique).isEqualTo(false);
    assertThat(requests[0].body.referrer).isEqualTo('https://www.shop.example/start');
- name: No referrer is unique
  code: |-
    eventData.page_referrer = undefined;

    runCode(mockData);

    assertThat(requests[0].body.unique).isEqualTo(true);
    assertThat(requests[0].body.referrer).isEqualTo(undefined);
- name: UTM parameters without prefix and ref, strict UTMs
  code: |-
    eventData.page_location = 'https://shop.example/?ref=partner&medium=social&utm_campaign=c1';
    runCode(mockData);
    mockData.strictUtm = true;
    runCode(mockData);

    assertThat(requests[0].body.source).isEqualTo('partner');
    assertThat(requests[0].body.medium).isEqualTo('social');
    assertThat(requests[0].body.campaign).isEqualTo('c1');
    assertThat(requests[1].body.source).isEqualTo(undefined);
    assertThat(requests[1].body.medium).isEqualTo(undefined);
    assertThat(requests[1].body.campaign).isEqualTo('c1');
- name: Overwritten hostname, hash mode and metadata
  code: |-
    eventData.page_location = 'https://staging.shop.example/app#/settings?tab=1';
    mockData.hostnameToggle = true;
    mockData.hostname = ' shop.example ';
    mockData.mode = 'hash';
    mockData.metadata = [{key: 'plan', value: 'pro'}, {key: 'obj', value: {a: 1}}];

    runCode(mockData);

    assertThat(requests[0].body.hostname).isEqualTo('shop.example');
    assertThat(requests[0].body.path).isEqualTo('/app#/settings');
    assertThat(requests[0].body.metadata).isEqualTo({plan: 'pro'});
- name: Ignored pages with wildcards are skipped
  code: |-
    mockData.ignorePagesToggle = true;
    mockData.ignorePages = [{path: '/admin/*'}, {path: '/P/*irt'}];
    runCode(mockData);
    eventData.page_location = 'https://shop.example/admin/users';
    runCode(mockData);
    eventData.page_location = 'https://shop.example/p/other';
    runCode(mockData);

    assertThat(requests.length).isEqualTo(1);
    assertThat(requests[0].body.path).isEqualTo('/p/other');
    assertApi('gtmOnFailure').wasNotCalled();
- name: Ignored metrics are not sent and user agent is replaced
  code: |-
    mockData.ignoreMetricsToggle = true;
    mockData.ignoreMetricReferrer = true;
    mockData.ignoreMetricUtm = true;
    mockData.ignoreMetricCountry = true;
    mockData.ignoreMetricUseragent = true;
    mockData.ignoreMetricScreensize = true;
    mockData.ignoreMetricLanguage = true;

    runCode(mockData);

    assertThat(requests[0].body).isEqualTo({hostname: 'shop.example', path: '/p/shirt',
      ua: 'ServerSide/1.0 (+https://shop.example/)', https: true, type: 'pageview', event: 'pageview',
      unique: true});
- name: Ignored metrics need the toggle
  code: |-
    mockData.ignoreMetricLanguage = true;

    runCode(mockData);

    assertThat(requests[0].body.language).isEqualTo('de-DE');
- name: Do Not Track skips data unless collected
  code: |-
    dnt = '1';
    runCode(mockData);
    assertThat(requests.length).isEqualTo(0);
    assertApi('gtmOnSuccess').wasCalled();

    mockData.collectDnt = true;
    runCode(mockData);
    assertThat(requests.length).isEqualTo(1);
- name: Event with cleaned name and selected parameters as metadata
  code: |-
    eventData.event_name = 'Sign-up (newsletter)';
    eventData.method = 'form';
    eventData.items = [{item_id: 'A'}];
    mockData.paramsMode = 'list';
    mockData.paramsIncluded = 'method, items, missing';

    runCode(mockData);

    assertThat(requests[0].body).isEqualTo({hostname: 'shop.example', path: '/p/shirt', ua: 'Mozilla/5.0 Test',
      https: true, type: 'event', event: 'Sign_up_newsletter', metadata: {method: 'form'}, language: 'de-DE',
      timezone: 'Europe/Berlin', screen_width: 1920, screen_height: 1080});
- name: All parameters as metadata without internals
  code: |-
    eventData.event_name = 'generate_lead';
    eventData.value = 10;
    eventData.debug_mode = true;
    eventData.form_id = 'f1';
    eventData['x-ga-measurement_id'] = 'G-1';
    mockData.paramsMode = 'all';
    mockData.paramsExcluded = 'debug_mode';
    mockData.metadata = [{key: 'plan', value: 'pro'}];

    runCode(mockData);

    assertThat(requests[0].body.metadata).isEqualTo({plan: 'pro', value: 10, form_id: 'f1'});
- name: Automated events from GA4 enhanced measurement
  code: |-
    eventData.event_name = 'file_download';
    eventData.file_name = '/files/Price List.pdf';
    eventData.link_url = 'https://shop.example/files/Price%20List.pdf';
    runCode(mockData);
    eventData.event_name = 'click';
    eventData.file_name = undefined;
    eventData.link_url = 'https://www.partner.example/offer';
    eventData.link_domain = 'www.partner.example';
    eventData.outbound = true;
    runCode(mockData);
    eventData.link_domain = undefined;
    eventData.outbound = undefined;
    eventData.link_url = 'mailto:info@shop.example?subject=Hi';
    runCode(mockData);
    eventData.link_url = 'tel:+49 30 123';
    runCode(mockData);

    assertThat(requests[0].body.event).isEqualTo('download_Price_List_pdf');
    assertThat(requests[0].body.metadata).isEqualTo({url: 'https://shop.example/files/Price%20List.pdf'});
    assertThat(requests[1].body.event).isEqualTo('outbound_www_partner_example');
    assertThat(requests[2].body.event).isEqualTo('email_info_shop_example');
    assertThat(requests[2].body.metadata).isEqualTo({email: 'info@shop.example'});
    assertThat(requests[3].body.event).isEqualTo('phone_49_30_123');
- name: Automated events can be switched off
  code: |-
    eventData.event_name = 'file_download';
    eventData.file_name = 'list.pdf';
    mockData.enableAutomatedEvents = false;

    runCode(mockData);

    assertThat(requests[0].body.event).isEqualTo('file_download');
    assertThat(requests[0].body.metadata).isEqualTo(undefined);
- name: Page views and events can be switched off
  code: |-
    mockData.collectPageviews = false;
    runCode(mockData);
    eventData.event_name = 'login';
    mockData.enableEvents = false;
    runCode(mockData);

    assertThat(requests.length).isEqualTo(0);
    assertApi('gtmOnFailure').wasNotCalled();
- name: Missing hostname or event name and error status fail
  code: |-
    eventData.page_location = undefined;
    runCode(mockData);
    eventData.page_location = 'https://shop.example/';
    eventData.event_name = '---';
    runCode(mockData);
    assertThat(requests.length).isEqualTo(0);

    eventData.event_name = 'page_view';
    responseStatus = 400;
    runCode(mockData);
    assertApi('gtmOnFailure').wasCalled();
    assertApi('gtmOnSuccess').wasNotCalled();
- name: Time zone from field and user agent from request
  code: |-
    eventData.timezone = undefined;
    eventData.user_agent = undefined;
    mockData.timezone = 'Europe/Vienna';

    runCode(mockData);

    assertThat(requests[0].body.timezone).isEqualTo('Europe/Vienna');
    assertThat(requests[0].body.ua).isEqualTo('Request UA');
setup: |-
  const JSON = require('JSON');

  let requests = [];
  let responseStatus = 200;
  let dnt;

  const eventData = {
    event_name: 'page_view',
    page_location: 'https://shop.example/p/shirt?utm_source=newsletter&utm_medium=email&utm_campaign=xmas&q=secret',
    page_title: 'Shirt',
    page_referrer: 'https://www.google.com/search?q=shirt',
    ip_override: '203.0.113.7',
    user_agent: 'Mozilla/5.0 Test',
    client_id: '123.456',
    language: 'de-de',
    screen_resolution: '1920x1080',
    timezone: 'Europe/Berlin'
  };

  const mockData = {
    collectPageviews: true,
    enableEvents: true,
    enableAutomatedEvents: true,
    paramsMode: 'none',
    mode: 'normal'
  };

  mock('getAllEventData', function () {
    return eventData;
  });

  mock('getRequestHeader', function (name) {
    if (name === 'user-agent') return 'Request UA';
    if (name === 'dnt') return dnt;
    return undefined;
  });

  mock('sendHttpRequest', function (url, callback, options, body) {
    requests.push({url: url, options: options, body: JSON.parse(body)});
    callback(responseStatus, {}, '{}');
  });


___NOTES___

Created on 08.12.2026, 19:12:17
