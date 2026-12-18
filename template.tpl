___TERMS_OF_SERVICE___

By creating or modifying this file you agree to Google Tag Manager's Community
Template Gallery Developer Terms of Service available at
https://developers.google.com/tag-manager/gallery-tos (or such other URL as
Google may provide), as modified from time to time.


___INFO___

{
  "type": "MACRO",
  "id": "cvt_temp_public_id",
  "version": 1,
  "securityGroups": [],
  "displayName": "MENA & Arabic Data Normalizer",
  "description": "Convert Arabic and Persian digits, parse prices, format MENA phone numbers and normalize Arabic names and cities. See https://ahmed-abdelhamed.com/en/gtm-arabic-normalizer/",
  "containerContexts": [
    "WEB"
  ],
  "categories": [
    "UTILITY",
    "CONVERSIONS",
    "ANALYTICS"
  ],
  "brand": {
    "id": "elalmy",
    "displayName": "Ahmed Abdelhamed",
    "thumbnail": "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAGAAAABgCAIAAABt+uBvAAAFdUlEQVR42u3cz28bRRQH8Pdmxt6xizCV7RYk1CsSqD8UQRIo4YTgWKQiRWok0hOp1B8kkVIUp6hUCkhcKKrKAQQXrqiOC6oMpBfKqbQX/oiCSEOdOIrtOLMzHLZ10qhO9rd30plTDrZkfTLeefv8vou5/S+DWd0XMQQGyAAZIANkgAyQATJAZhmgxAEhAkED1F2n1YbmmnL+NkCPLUpgqa7GjqVLo5mVVY2NWEQ6D+rqw/es8WGeotBeV5//0Hp2DyKCUpoBUf5MMSKdmVFeb6jVFgwdYVkLb94VVhq120chA23ofMDrqwoBKIFGC4YO62oUJtAWnc51h6DGRqEBddN5eBZsMpq/I9IMdTn+wwHaXmez0dGDLJ8jf/wlCHlqjnk3Os5SChCh8BwignpK6iD3OsKGfA4rt9bPXW5oVBaxOHXmfl8//3WDp5EQbQoiFrNOOoWUgIxehxACAErJgP8Jtit1ELHRaCpQGc4RUQVAIrtPhzG6dH/xk+mPrl6eXV5adrzi20HJ1/lvYbE0Mznz8VkAWFtrn524sHdvDsDnPvJWB+mhMz3+2aXzwrZtW74+0Fcs5MuVaibDATBaII10bNumhFBKhRCD/X3Fon8jt0B66RBCnOsOISSgkSsgRKh1Ohj66HTO+yBGOwMRhFZbnT5uTY3wekOhVjpbjQr5cvlG2rKI61tBt6/L5wijIKV+Oo9eyYQQp0+Nfv/tl7Zth1kHSQVWCi9+1/ymspbPoS310+ncKgPAC8/vI4S4P/LdXoN4Gm/eFVkLhw6zRuuxH3O00BFCpFKsXKm+f2KMMeb+K+b2FEME60lGuugwxsrXqydOnuGcM8ZC3kHdjKTUSmf0jGVZlFIpZVSV9IYRx6MH2R6Oc7d2s46flqtjNP+nyOfIvUU5eaVhpXetDgCgjzFgRJBy48hndNfq+OwHKQWEAEEABIJEASAE7UslU8d/w8xpvyPiakh9qWTqBGraU0prC6H1pZKp438Hhd6XSqaOzx8Oo+hLJVPHD1BEfalk6ngGiq4vlUwdjy1XSh/cj6ovlUwdTzerWFtYLJUmXPWl/BolTcctECGk2Wxdujj16YVJYdu0++cOYpRAHU91kNq/rwAASqrtP/fD3t3Y6NWvZmu1Zaee1FTH9VdMKcbYj9d+LhbygwN9QojtG05e91Fidbxdg3iGl69Xi4X8YH+YRknW8doww0yGlyvVYjE0o4Tr+CgUwzRKvo6/W41wjGLTcfIiKt4hzoBGmTh1Wm0QQjHqs9fge8rVv9HcT7806iulUuQ6lECtrk4ft94dSP92e93ffHaQMWCfRtls5tChV76YnY5ax5m2mBrhr75EM9znDHvAOWnPRlLKN9947Z2331JKYfQ6wfMiwQfJvRkhopRSKUXIDrP2IeiEkRcJZdLes9GOHzAsneB5kbCyGt6MYtYJkhcJMe0TjlFEOr7zIuHmxYIaRarjLCkhy/Heopy/IxB7kDj0bxSDTicvMnGlwSjGv4P8G8Wm48yiWGmk1FVeJAogz0Yx6zizKC5/vosIyINRT3TcT1tEB+TKKOE6UQPtYJR8nRiAuhppoRMP0BOMbFumUhroxAa0yaiQH+zvo5Rcq1RHTiZdJ06gR0blGwcOvPj3P/8Oj5xKW5wxD73BnuRFMM5HlTq9DqdPBgpYirnUIQjNtho7Zo0P85V48yIMYlxOG8hJAjhYnt7eyYswGl9eJM6vWABZAEbx19vrWY5DR7ZmISJNROgBBL3Li2gD1Ku8iE5APcmLaAYUf15EP6CY8yKo6SPbt+RFXHa/kl4HhVpSAUEgFBRApA/X0xXIKY42h1HBPMsVzMNuDZABMkAGyCwDZIAMkAFKzPofaKsmU0O1UgoAAAAASUVORK5CYII="
  }
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "TEXT",
    "name": "inputValue",
    "displayName": "Input Value",
    "simpleValueType": true,
    "defaultValue": "",
    "help": "The text, number, price, or phone value to normalize (for example, a Data Layer Variable)."
  },
  {
    "type": "SELECT",
    "name": "mode",
    "displayName": "Normalization Mode",
    "simpleValueType": true,
    "defaultValue": "phone",
    "macrosInSelect": false,
    "selectItems": [
      {
        "value": "digits",
        "displayValue": "Digits to Western (0-9)"
      },
      {
        "value": "price",
        "displayValue": "Price / Number Parser"
      },
      {
        "value": "phone",
        "displayValue": "MENA Phone (E.164 / CAPI)"
      },
      {
        "value": "text",
        "displayValue": "Arabic Text Normalizer"
      }
    ]
  },
  {
    "type": "CHECKBOX",
    "name": "stripInvisible",
    "displayName": "Remove invisible \u0026 RTL/LTR control characters",
    "simpleValueType": true,
    "defaultValue": true,
    "help": "Strips zero-width characters, BOM, and bidirectional marks (such as LRM, RLM, ALM) and converts non-breaking spaces to regular spaces."
  },
  {
    "type": "SELECT",
    "name": "roundDecimals",
    "displayName": "Decimal Rounding",
    "simpleValueType": true,
    "defaultValue": "none",
    "macrosInSelect": false,
    "selectItems": [
      {
        "value": "none",
        "displayValue": "No rounding"
      },
      {
        "value": "0",
        "displayValue": "0 decimals (integer)"
      },
      {
        "value": "2",
        "displayValue": "2 decimals"
      },
      {
        "value": "3",
        "displayValue": "3 decimals (KWD/BHD/OMR/JOD)"
      }
    ],
    "enablingConditions": [
      {
        "type": "EQUALS",
        "paramName": "mode",
        "paramValue": "price"
      }
    ]
  },
  {
    "type": "SELECT",
    "name": "priceReturnType",
    "displayName": "Output Type",
    "simpleValueType": true,
    "defaultValue": "number",
    "macrosInSelect": false,
    "selectItems": [
      {
        "value": "number",
        "displayValue": "Number (recommended for GA4 \u0026 Meta)"
      },
      {
        "value": "string",
        "displayValue": "String"
      }
    ],
    "enablingConditions": [
      {
        "type": "EQUALS",
        "paramName": "mode",
        "paramValue": "price"
      }
    ]
  },
  {
    "type": "SELECT",
    "name": "invalidPriceBehavior",
    "displayName": "When Input Is Empty or Invalid",
    "simpleValueType": true,
    "defaultValue": "undefined",
    "macrosInSelect": false,
    "selectItems": [
      {
        "value": "undefined",
        "displayValue": "Return undefined (recommended)"
      },
      {
        "value": "zero",
        "displayValue": "Return 0"
      },
      {
        "value": "original",
        "displayValue": "Return original input"
      }
    ],
    "enablingConditions": [
      {
        "type": "EQUALS",
        "paramName": "mode",
        "paramValue": "price"
      }
    ]
  },
  {
    "type": "SELECT",
    "name": "defaultCountry",
    "displayName": "Default Country (for local numbers)",
    "simpleValueType": true,
    "defaultValue": "NONE",
    "macrosInSelect": false,
    "selectItems": [
      {
        "value": "NONE",
        "displayValue": "None (require country code)"
      },
      {
        "value": "EG",
        "displayValue": "Egypt (+20)"
      },
      {
        "value": "SA",
        "displayValue": "Saudi Arabia (+966)"
      },
      {
        "value": "AE",
        "displayValue": "United Arab Emirates (+971)"
      },
      {
        "value": "KW",
        "displayValue": "Kuwait (+965)"
      },
      {
        "value": "QA",
        "displayValue": "Qatar (+974)"
      },
      {
        "value": "BH",
        "displayValue": "Bahrain (+973)"
      },
      {
        "value": "OM",
        "displayValue": "Oman (+968)"
      },
      {
        "value": "JO",
        "displayValue": "Jordan (+962)"
      },
      {
        "value": "LB",
        "displayValue": "Lebanon (+961)"
      },
      {
        "value": "IQ",
        "displayValue": "Iraq (+964)"
      },
      {
        "value": "PS",
        "displayValue": "Palestine (+970)"
      },
      {
        "value": "YE",
        "displayValue": "Yemen (+967)"
      },
      {
        "value": "SY",
        "displayValue": "Syria (+963)"
      },
      {
        "value": "MA",
        "displayValue": "Morocco (+212)"
      },
      {
        "value": "DZ",
        "displayValue": "Algeria (+213)"
      },
      {
        "value": "TN",
        "displayValue": "Tunisia (+216)"
      },
      {
        "value": "LY",
        "displayValue": "Libya (+218)"
      },
      {
        "value": "SD",
        "displayValue": "Sudan (+249)"
      }
    ],
    "enablingConditions": [
      {
        "type": "EQUALS",
        "paramName": "mode",
        "paramValue": "phone"
      }
    ]
  },
  {
    "type": "TEXT",
    "name": "countryOverride",
    "displayName": "Dynamic Country Code Override (optional)",
    "simpleValueType": true,
    "defaultValue": "",
    "help": "Optional ISO-2 code (e.g., SA, EG, AE) or dialing code (e.g., 966) from a variable. Overrides Default Country when valid.",
    "enablingConditions": [
      {
        "type": "EQUALS",
        "paramName": "mode",
        "paramValue": "phone"
      }
    ]
  },
  {
    "type": "SELECT",
    "name": "phoneOutputFormat",
    "displayName": "Output Format",
    "simpleValueType": true,
    "defaultValue": "e164",
    "macrosInSelect": false,
    "selectItems": [
      {
        "value": "e164",
        "displayValue": "E.164 with + (Google Enhanced Conversions)"
      },
      {
        "value": "digitsOnly",
        "displayValue": "Digits only, no + (Meta CAPI)"
      }
    ],
    "enablingConditions": [
      {
        "type": "EQUALS",
        "paramName": "mode",
        "paramValue": "phone"
      }
    ]
  },
  {
    "type": "SELECT",
    "name": "invalidPhoneBehavior",
    "displayName": "When Phone Is Empty or Invalid",
    "simpleValueType": true,
    "defaultValue": "undefined",
    "macrosInSelect": false,
    "selectItems": [
      {
        "value": "undefined",
        "displayValue": "Return undefined (recommended)"
      },
      {
        "value": "empty",
        "displayValue": "Return empty string"
      },
      {
        "value": "original",
        "displayValue": "Return original input"
      }
    ],
    "enablingConditions": [
      {
        "type": "EQUALS",
        "paramName": "mode",
        "paramValue": "phone"
      }
    ]
  },
  {
    "type": "CHECKBOX",
    "name": "removeTashkeel",
    "displayName": "Remove Arabic diacritics (tashkeel)",
    "simpleValueType": true,
    "defaultValue": true,
    "enablingConditions": [
      {
        "type": "EQUALS",
        "paramName": "mode",
        "paramValue": "text"
      }
    ]
  },
  {
    "type": "CHECKBOX",
    "name": "removeTatweel",
    "displayName": "Remove tatweel / kashida (ـ)",
    "simpleValueType": true,
    "defaultValue": true,
    "enablingConditions": [
      {
        "type": "EQUALS",
        "paramName": "mode",
        "paramValue": "text"
      }
    ]
  },
  {
    "type": "CHECKBOX",
    "name": "normalizeAlef",
    "displayName": "Normalize Alef variants (أ إ آ ٱ -\u003e ا)",
    "simpleValueType": true,
    "defaultValue": true,
    "enablingConditions": [
      {
        "type": "EQUALS",
        "paramName": "mode",
        "paramValue": "text"
      }
    ]
  },
  {
    "type": "CHECKBOX",
    "name": "normalizeTehMarbuta",
    "displayName": "Normalize Teh Marbuta (ة -\u003e ه)",
    "simpleValueType": true,
    "defaultValue": true,
    "enablingConditions": [
      {
        "type": "EQUALS",
        "paramName": "mode",
        "paramValue": "text"
      }
    ]
  },
  {
    "type": "CHECKBOX",
    "name": "normalizeYeh",
    "displayName": "Normalize Yeh / Alef Maqsura (ى ئ ی -\u003e ي)",
    "simpleValueType": true,
    "defaultValue": true,
    "enablingConditions": [
      {
        "type": "EQUALS",
        "paramName": "mode",
        "paramValue": "text"
      }
    ]
  },
  {
    "type": "CHECKBOX",
    "name": "convertTextDigits",
    "displayName": "Convert Arabic/Persian digits to 0-9",
    "simpleValueType": true,
    "defaultValue": true,
    "enablingConditions": [
      {
        "type": "EQUALS",
        "paramName": "mode",
        "paramValue": "text"
      }
    ]
  },
  {
    "type": "CHECKBOX",
    "name": "lowercaseLatin",
    "displayName": "Convert Latin letters to lowercase",
    "simpleValueType": true,
    "defaultValue": true,
    "enablingConditions": [
      {
        "type": "EQUALS",
        "paramName": "mode",
        "paramValue": "text"
      }
    ]
  },
  {
    "type": "CHECKBOX",
    "name": "collapseWhitespace",
    "displayName": "Trim and collapse repeated spaces",
    "simpleValueType": true,
    "defaultValue": true,
    "enablingConditions": [
      {
        "type": "EQUALS",
        "paramName": "mode",
        "paramValue": "text"
      }
    ]
  },
  {
    "type": "CHECKBOX",
    "name": "stripPunctuation",
    "displayName": "Remove common punctuation",
    "simpleValueType": true,
    "defaultValue": false,
    "enablingConditions": [
      {
        "type": "EQUALS",
        "paramName": "mode",
        "paramValue": "text"
      }
    ]
  }
]


___SANDBOXED_JS_FOR_WEB_TEMPLATE___

const makeString = require('makeString');
const makeNumber = require('makeNumber');
const getType = require('getType');
const math = require('Math');
const raw = data.inputValue;
const mode = data.mode || 'phone';
const inputType = getType(raw);

function invalid() {
  if (mode === 'price') {
    if (data.invalidPriceBehavior === 'zero') return 0;
    if (data.invalidPriceBehavior === 'original') return raw;
  }
  if (mode === 'phone') {
    if (data.invalidPhoneBehavior === 'empty') return '';
    if (data.invalidPhoneBehavior === 'original') return raw;
  }
  return undefined;
}

function clean(value, convert) {
  const digits = '٠١٢٣٤٥٦٧٨٩۰۱۲۳۴۵۶۷۸۹０１２３４５６７８９';
  let out = '';
  for (let i = 0; i < value.length; i++) {
    let c = value.charAt(i);
    if (data.stripInvisible !== false) {
      if ('\u061C\u200B\u200C\u200D\u200E\u200F\u202A\u202B\u202C\u202D\u202E\u2066\u2067\u2068\u2069\uFEFF\u00AD'.indexOf(c) >= 0) continue;
      if ('\u00A0\u202F\u2009\u2007'.indexOf(c) >= 0) c = ' ';
    }
    const n = digits.indexOf(c);
    out += convert && n >= 0 ? '0123456789'.charAt(n % 10) : c;
  }
  return out;
}

function digit(c) {
  return c !== '' && '0123456789'.indexOf(c) >= 0;
}

function outputPrice(n) {
  if (getType(n) !== 'number' || n - n !== 0) return invalid();
  const places = data.roundDecimals;
  const round = places === '0' || places === '2' || places === '3';
  if (round && math.abs(n) < 10000000000000000) {
    // Shift the decimal in the string to avoid binary scaling errors such as 1.005 * 100.
    const parts = makeString(n).split('e');
    const power = (parts.length === 2 ? makeNumber(parts[1]) : 0) + makeNumber(places);
    const shifted = makeNumber(parts[0] + 'e' + makeString(power));
    if (math.abs(shifted) < 10000000000000000) {
      n = makeNumber(makeString(math.round(shifted)) + 'e-' + places);
    }
  }
  if (data.priceReturnType !== 'string') return n;
  let s = makeString(n);
  if (!round) return s;
  const exponent = s.indexOf('e+');
  if (exponent >= 0) {
    const mantissa = s.slice(0, exponent);
    const end = makeNumber(s.slice(exponent + 2)) + (s.charAt(0) === '-' ? 2 : 1);
    s = mantissa.split('.').join('');

    for (let i = s.length; i < end; i++) s += '0';
  }
  if (places === '0') return s;
  if (s.indexOf('.') < 0) s += '.';
  for (let j = s.length - s.indexOf('.') - 1; j < makeNumber(places); j++) s += '0';
  return s;
}

function price(s) {
  // Start at a digit so currency dots cannot introduce a fraction.
  let start = 0;
  for (let k = 0; k < s.length; k++) {
    if (digit(s.charAt(k))) break;
    start++;
  }
  if (start === s.length) return invalid();
  let token = '';
  let end = 0;
  for (let i = start; i < s.length; i++) {
    const c = s.charAt(i);
    if (digit(c)) {
      token += c;
      end = token.length;
    } else if ('.,٫٬'.indexOf(c) >= 0) {
      token += c;
    } else if ("'’ʼ".indexOf(c) < 0 || !digit(s.charAt(i-1)) || !digit(s.charAt(i+1))) {
      break;
    }
  }
  token = token.slice(0, end);
  // Arabic marks keep their identities until the decimal position is known.
  const dot = token.lastIndexOf('.');
  const comma = token.lastIndexOf(',');
  let point = token.indexOf('٫');
  if (point >= 0) {
    if (point !== token.lastIndexOf('٫')) return invalid();
  } else if (dot >= 0 && comma >= 0) {
    point = dot > comma ? dot : comma;
  } else if (dot >= 0 && dot === token.indexOf('.')) {
    point = dot;
  } else if (comma >= 0 && comma === token.indexOf(',')) {
    if (token.length - comma !== 4 || token.slice(0, comma) === '0') point = comma;
  }
  let number = s.charAt(start-1) === '-' ? '-' : '';
  for (let j = 0; j < token.length; j++) {
    const c = token.charAt(j);
    if (digit(c)) number += c;
    else if (j === point) number += '.';
  }
  return outputPrice(makeNumber(number));
}

function repeated(s) {
  for (let i = 1; i < s.length; i++) {
    if (s.charAt(i) !== s.charAt(0)) return false;
  }
  return true;
}

function national(country, nsn) {
  if (country.stripTrunkZero && nsn.charAt(0) === '0') nsn = nsn.slice(1);
  if (nsn.charAt(0) === '0' || nsn.length < country.minNSN || nsn.length > country.maxNSN) return '';
  return nsn;
}

function phone(s) {
  const countries = [
    {code: 'SA', dial: '966', stripTrunkZero: true, minNSN: 9, maxNSN: 9},
    {code: 'AE', dial: '971', stripTrunkZero: true, minNSN: 8, maxNSN: 9},
    {code: 'KW', dial: '965', stripTrunkZero: false, minNSN: 8, maxNSN: 8},
    {code: 'QA', dial: '974', stripTrunkZero: false, minNSN: 8, maxNSN: 8},
    {code: 'BH', dial: '973', stripTrunkZero: false, minNSN: 8, maxNSN: 8},
    {code: 'OM', dial: '968', stripTrunkZero: false, minNSN: 8, maxNSN: 8},
    {code: 'JO', dial: '962', stripTrunkZero: true, minNSN: 8, maxNSN: 9},
    {code: 'LB', dial: '961', stripTrunkZero: true, minNSN: 7, maxNSN: 8},
    {code: 'IQ', dial: '964', stripTrunkZero: true, minNSN: 8, maxNSN: 10},
    {code: 'PS', dial: '970', stripTrunkZero: true, minNSN: 8, maxNSN: 9},
    {code: 'YE', dial: '967', stripTrunkZero: true, minNSN: 7, maxNSN: 9},
    {code: 'SY', dial: '963', stripTrunkZero: true, minNSN: 8, maxNSN: 9},
    {code: 'MA', dial: '212', stripTrunkZero: true, minNSN: 9, maxNSN: 9},
    {code: 'DZ', dial: '213', stripTrunkZero: true, minNSN: 8, maxNSN: 9},
    {code: 'TN', dial: '216', stripTrunkZero: false, minNSN: 8, maxNSN: 8},
    {code: 'LY', dial: '218', stripTrunkZero: true, minNSN: 8, maxNSN: 9},
    {code: 'SD', dial: '249', stripTrunkZero: true, minNSN: 9, maxNSN: 9},
    {code: 'EG', dial: '20', stripTrunkZero: true, minNSN: 8, maxNSN: 10}
  ];
  const override = clean(makeString(data.countryOverride || ''), true).trim().toLowerCase();
  let digits = '';
  let intl = false;
  for (let i = 0; i < s.length; i++) {
    const c = s.charAt(i);
    if (digit(c)) digits += c;
    else if (!digits && c === '+') intl = true;
  }
  if (!intl && digits.slice(0,2) === '00') {
    intl = true;
    digits = digits.slice(2);
  }
  if (!digits || (intl && digits.charAt(0) === '0')) return invalid();
  let preferred;
  let fallback;
  let match;
  for (let j = 0; j < countries.length; j++) {
    const country = countries[j];
    const dial = country.dial;
    if (country.code.toLowerCase() === override || dial === override || '+' + dial === override) preferred = country;
    if (country.code === data.defaultCountry) fallback = country;
    if (!match && digits.slice(0, dial.length) === dial) match = country;
  }
  let nsn = match ? national(match, digits.slice(match.dial.length)) : '';
  if (nsn) {
    digits = match.dial + nsn;
  } else if (intl) {
    if (match) return invalid();
    nsn = digits;
  } else {
    const local = preferred || fallback;
    if (!local) return invalid();
    nsn = national(local, digits);
    if (!nsn) return invalid();
    digits = local.dial + nsn;
  }
  if (digits.length < 7 || digits.length > 15 || repeated(nsn)) return invalid();
  return data.phoneOutputFormat === 'digitsOnly' ? digits : '+' + digits;
}

function text(s) {
  let out = '';
  const marks = '\u064b\u064c\u064d\u064e\u064f\u0650\u0651\u0652\u0653\u0654\u0655\u0656\u0657\u0658\u0659\u065a\u065b\u065c\u065d\u065e\u065f\u0670\u06d6\u06d7\u06d8\u06d9\u06da\u06db\u06dc\u06dd\u06de\u06df\u06e0\u06e1\u06e2\u06e3\u06e4\u06e5\u06e6\u06e7\u06e8\u06e9\u06ea\u06eb\u06ec\u06ed';
  for (let i = 0; i < s.length; i++) {
    let c = s.charAt(i);
    if (data.removeTashkeel !== false && marks.indexOf(c) >= 0) continue;
    if (data.removeTatweel !== false && c === 'ـ') continue;
    if (data.normalizeAlef !== false && 'أإآٱ'.indexOf(c) >= 0) c = 'ا';
    if (data.normalizeTehMarbuta !== false && c === 'ة') c = 'ه';
    if (data.normalizeYeh !== false && 'ىئی'.indexOf(c) >= 0) c = 'ي';
    if (data.stripPunctuation && ".,;:!?،؛؟()[]{}\"'«»/\\-_".indexOf(c) >= 0) c = ' ';
    out += c;
  }
  if (data.lowercaseLatin !== false) out = out.toLowerCase();
  if (data.collapseWhitespace === false) return out;
  let result = '';
  let space = false;
  for (let j = 0; j < out.length; j++) {
    const ch = out.charAt(j);
    if (' \t\r\n'.indexOf(ch) >= 0) space = true;
    else {
      if (space && result) result += ' ';
      result += ch;
      space = false;
    }
  }
  return result.trim();
}

if (inputType !== 'string' && inputType !== 'number' && inputType !== 'boolean') return invalid();
if (mode === 'price' && inputType === 'number') return outputPrice(raw);
const value = clean(makeString(raw), mode !== 'text' || data.convertTextDigits !== false);
if (mode === 'digits') return value;
if (mode === 'price') return price(value);
if (mode === 'phone') return phone(value.trim());
return mode === 'text' ? text(value) : undefined;


___WEB_PERMISSIONS___

[]


___TESTS___

scenarios:
- name: digits - null
  code: |-
    const mockData = {"mode": "digits", "inputValue": null};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo(undefined);
- name: text - missing
  code: |-
    const mockData = {"mode": "text"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo(undefined);
- name: price - empty
  code: |-
    const mockData = {"mode": "price", "inputValue": ""};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo(undefined);
- name: phone - object
  code: |-
    const mockData = {"mode": "phone", "inputValue": {}};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo(undefined);
- name: price - array
  code: |-
    const mockData = {"mode": "price", "inputValue": []};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo(undefined);
- name: phone - empty
  code: |-
    const mockData = {"mode": "phone", "inputValue": ""};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo(undefined);
- name: digits - eastern
  code: |-
    const mockData = {"mode": "digits", "inputValue": "٠١٢٣٤٥٦٧٨٩"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("0123456789");
- name: digits - persian
  code: |-
    const mockData = {"mode": "digits", "inputValue": "۰۱۲۳۴۵۶۷۸۹"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("0123456789");
- name: digits - mixed
  code: |-
    const mockData = {"mode": "digits", "inputValue": "\u200fA١\u00a0۲３"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("A1 23");
- name: digits - keep controls
  code: |-
    const mockData = {"mode": "digits", "stripInvisible": false, "inputValue": "\u200f١"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("\u200f1");
- name: price - riyals
  code: |-
    const mockData = {"mode": "price", "inputValue": "١٬٢٥٠٫٥٠ ر.س"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo(1250.5);
- name: price - currency dot
  code: |-
    const mockData = {"mode": "price", "inputValue": "٢٥٠ ر.س"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo(250);
- name: price - dinar
  code: |-
    const mockData = {"mode": "price", "inputValue": "12.500 د.ك"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo(12.5);
- name: price - arabic dinar
  code: |-
    const mockData = {"mode": "price", "inputValue": "١٢٫٥٠٠ د.ك"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo(12.5);
- name: price - euro
  code: |-
    const mockData = {"mode": "price", "inputValue": "1.250,50 €"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo(1250.5);
- name: price - commas
  code: |-
    const mockData = {"mode": "price", "inputValue": "1,250,000 SAR"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo(1250000);
- name: price - fraction
  code: |-
    const mockData = {"mode": "price", "inputValue": "0,500"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo(0.5);
- name: price - comma decimal
  code: |-
    const mockData = {"mode": "price", "inputValue": "49,99"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo(49.99);
- name: price - negative
  code: |-
    const mockData = {"mode": "price", "inputValue": "-50 SAR"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo(-50);
- name: price - numeric
  code: |-
    const mockData = {"mode": "price", "inputValue": 199.9};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo(199.9);
- name: price - prefix
  code: |-
    const mockData = {"mode": "price", "inputValue": "ج.م 250"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo(250);
- name: price - apostrophe
  code: |-
    const mockData = {"mode": "price", "inputValue": "1'200.50"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo(1200.5);
- name: price - dots
  code: |-
    const mockData = {"mode": "price", "inputValue": "1.200.000"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo(1200000);
- name: price - first token
  code: |-
    const mockData = {"mode": "price", "inputValue": "SAR 1,250.50 + 10"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo(1250.5);
- name: price - arabic grouping
  code: |-
    const mockData = {"mode": "price", "inputValue": "١٬٢٥٠"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo(1250);
- name: price - single comma
  code: |-
    const mockData = {"mode": "price", "inputValue": "1,250"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo(1250);
- name: price - overflow
  code: |-
    const mockData = {"mode": "price", "inputValue": "99999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo(undefined);
- name: price - invalid
  code: |-
    const mockData = {"mode": "price", "inputValue": "مجاني"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo(undefined);
- name: price - zero
  code: |-
    const mockData = {"mode": "price", "invalidPriceBehavior": "zero", "inputValue": "مجاني"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo(0);
- name: price - original
  code: |-
    const mockData = {"mode": "price", "invalidPriceBehavior": "original", "inputValue": "مجاني"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("مجاني");
- name: price - round 0
  code: |-
    const mockData = {"mode": "price", "roundDecimals": "0", "priceReturnType": "string", "inputValue": 2.6};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("3");
- name: price - round 2
  code: |-
    const mockData = {"mode": "price", "roundDecimals": "2", "priceReturnType": "string", "inputValue": 250.5};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("250.50");
- name: price - round 3
  code: |-
    const mockData = {"mode": "price", "roundDecimals": "3", "priceReturnType": "string", "inputValue": "١٢٫٥٦٧٨"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("12.568");
- name: phone - EG
  code: |-
    const mockData = {"mode": "phone", "defaultCountry": "EG", "inputValue": "٠١٠٠١٢٣٤٥٦٧"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("+201001234567");
- name: phone - egypt trunk
  code: |-
    const mockData = {"mode": "phone", "defaultCountry": "NONE", "inputValue": "+20 010-1234-5678"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("+201012345678");
- name: phone - bare egypt
  code: |-
    const mockData = {"mode": "phone", "defaultCountry": "NONE", "inputValue": "2001012345678"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("+201012345678");
- name: phone - intl saudi
  code: |-
    const mockData = {"mode": "phone", "defaultCountry": "NONE", "inputValue": "00966 050 123 4567"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("+966501234567");
- name: phone - SA
  code: |-
    const mockData = {"mode": "phone", "defaultCountry": "SA", "inputValue": "0501234567"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("+966501234567");
- name: phone - AE
  code: |-
    const mockData = {"mode": "phone", "defaultCountry": "AE", "inputValue": "0501234567"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("+971501234567");
- name: phone - ambiguous
  code: |-
    const mockData = {"mode": "phone", "defaultCountry": "NONE", "inputValue": "0501234567"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo(undefined);
- name: phone - KW
  code: |-
    const mockData = {"mode": "phone", "defaultCountry": "KW", "inputValue": "96512345"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("+96596512345");
- name: phone - QA
  code: |-
    const mockData = {"mode": "phone", "defaultCountry": "QA", "inputValue": "97412345"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("+97497412345");
- name: phone - UK
  code: |-
    const mockData = {"mode": "phone", "defaultCountry": "NONE", "inputValue": "+44 7700 900123"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("+447700900123");
- name: phone - short
  code: |-
    const mockData = {"mode": "phone", "defaultCountry": "NONE", "inputValue": "123"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo(undefined);
- name: phone - zeros
  code: |-
    const mockData = {"mode": "phone", "defaultCountry": "NONE", "inputValue": "0000000000"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo(undefined);
- name: phone - junk
  code: |-
    const mockData = {"mode": "phone", "defaultCountry": "NONE", "inputValue": "+966111111111"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo(undefined);
- name: phone - double trunk
  code: |-
    const mockData = {"mode": "phone", "defaultCountry": "NONE", "inputValue": "+96600501234567"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo(undefined);
- name: phone - rtl
  code: |-
    const mockData = {"mode": "phone", "defaultCountry": "NONE", "inputValue": "\u200f+966\u00a0501234567\u200f"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("+966501234567");
- name: phone - bare saudi
  code: |-
    const mockData = {"mode": "phone", "defaultCountry": "NONE", "inputValue": "9660501234567"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("+966501234567");
- name: phone - uae trunk
  code: |-
    const mockData = {"mode": "phone", "defaultCountry": "NONE", "inputValue": "00971 0501234567"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("+971501234567");
- name: phone - override AE
  code: |-
    const mockData = {"mode": "phone", "countryOverride": "AE", "defaultCountry": "SA", "inputValue": "0501234567"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("+971501234567");
- name: phone - override ae
  code: |-
    const mockData = {"mode": "phone", "countryOverride": "ae", "defaultCountry": "SA", "inputValue": "0501234567"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("+971501234567");
- name: phone - override +971
  code: |-
    const mockData = {"mode": "phone", "countryOverride": "+971", "defaultCountry": "SA", "inputValue": "0501234567"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("+971501234567");
- name: phone - override 971
  code: |-
    const mockData = {"mode": "phone", "countryOverride": 971, "defaultCountry": "SA", "inputValue": "0501234567"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("+971501234567");
- name: phone - override bad
  code: |-
    const mockData = {"mode": "phone", "countryOverride": "bad", "defaultCountry": "SA", "inputValue": "0501234567"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("+966501234567");
- name: phone - capi
  code: |-
    const mockData = {"mode": "phone", "defaultCountry": "SA", "phoneOutputFormat": "digitsOnly", "inputValue": "0501234567"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("966501234567");
- name: phone - empty fallback
  code: |-
    const mockData = {"mode": "phone", "invalidPhoneBehavior": "empty", "inputValue": null};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("");
- name: phone - original fallback
  code: |-
    const mockData = {"mode": "phone", "invalidPhoneBehavior": "original", "inputValue": "123"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("123");
- name: phone - minimum EG
  code: |-
    const mockData = {"mode": "phone", "defaultCountry": "EG", "inputValue": "051234567"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("+2051234567");
- name: phone - minimum SA
  code: |-
    const mockData = {"mode": "phone", "defaultCountry": "SA", "inputValue": "0512345678"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("+966512345678");
- name: phone - minimum AE
  code: |-
    const mockData = {"mode": "phone", "defaultCountry": "AE", "inputValue": "051234567"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("+97151234567");
- name: phone - minimum KW
  code: |-
    const mockData = {"mode": "phone", "defaultCountry": "KW", "inputValue": "51234567"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("+96551234567");
- name: phone - minimum QA
  code: |-
    const mockData = {"mode": "phone", "defaultCountry": "QA", "inputValue": "51234567"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("+97451234567");
- name: phone - minimum BH
  code: |-
    const mockData = {"mode": "phone", "defaultCountry": "BH", "inputValue": "51234567"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("+97351234567");
- name: phone - minimum OM
  code: |-
    const mockData = {"mode": "phone", "defaultCountry": "OM", "inputValue": "51234567"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("+96851234567");
- name: phone - minimum JO
  code: |-
    const mockData = {"mode": "phone", "defaultCountry": "JO", "inputValue": "051234567"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("+96251234567");
- name: phone - minimum LB
  code: |-
    const mockData = {"mode": "phone", "defaultCountry": "LB", "inputValue": "05123456"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("+9615123456");
- name: phone - minimum IQ
  code: |-
    const mockData = {"mode": "phone", "defaultCountry": "IQ", "inputValue": "051234567"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("+96451234567");
- name: phone - minimum PS
  code: |-
    const mockData = {"mode": "phone", "defaultCountry": "PS", "inputValue": "051234567"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("+97051234567");
- name: phone - minimum YE
  code: |-
    const mockData = {"mode": "phone", "defaultCountry": "YE", "inputValue": "05123456"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("+9675123456");
- name: phone - minimum SY
  code: |-
    const mockData = {"mode": "phone", "defaultCountry": "SY", "inputValue": "051234567"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("+96351234567");
- name: phone - minimum MA
  code: |-
    const mockData = {"mode": "phone", "defaultCountry": "MA", "inputValue": "0512345678"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("+212512345678");
- name: phone - minimum DZ
  code: |-
    const mockData = {"mode": "phone", "defaultCountry": "DZ", "inputValue": "051234567"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("+21351234567");
- name: phone - minimum TN
  code: |-
    const mockData = {"mode": "phone", "defaultCountry": "TN", "inputValue": "51234567"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("+21651234567");
- name: phone - minimum LY
  code: |-
    const mockData = {"mode": "phone", "defaultCountry": "LY", "inputValue": "051234567"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("+21851234567");
- name: phone - minimum SD
  code: |-
    const mockData = {"mode": "phone", "defaultCountry": "SD", "inputValue": "0512345678"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("+249512345678");
- name: text - defaults
  code: |-
    const mockData = {"mode": "text", "inputValue": "  أَحْمَدُــ عَبْدُ الحَمِيدِ — القَاهِرَةُ، مِصْر  "};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("احمد عبد الحميد — القاهره، مصر");
- name: text - punctuation
  code: |-
    const mockData = {"mode": "text", "stripPunctuation": true, "inputValue": "  أَحْمَدُــ عَبْدُ الحَمِيدِ — القَاهِرَةُ، مِصْر  "};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("احمد عبد الحميد — القاهره مصر");
- name: text - keep ending
  code: |-
    const mockData = {"mode": "text", "normalizeTehMarbuta": false, "inputValue": "  أَحْمَدُــ عَبْدُ الحَمِيدِ — القَاهِرَةُ، مِصْر  "};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("احمد عبد الحميد — القاهرة، مصر");
- name: text - letters
  code: |-
    const mockData = {"mode": "text", "inputValue": "\u200fی ى ئ\tABC\n٢"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("ي ي ي abc 2");
- name: text - options
  code: |-
    const mockData = {"mode": "text", "normalizeAlef": false, "removeTatweel": false, "removeTashkeel": false, "convertTextDigits": false, "lowercaseLatin": false, "inputValue": "آـَ۱ A"};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo("آـَ۱ A");
- name: price - decimal rounding boundary
  code: |-
    const mockData = {mode: 'price', inputValue: '1.005', roundDecimals: '2'};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo(1.01);
- name: price - very small numeric input
  code: |-
    const mockData = {mode: 'price', inputValue: 0.00000001, roundDecimals: '3', priceReturnType: 'string'};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo('0.000');
- name: price - large numeric input
  code: |-
    const mockData = {mode: 'price', inputValue: -1000000000000000000000, roundDecimals: '2', priceReturnType: 'string'};
    const variableResult = runCode(mockData);
    assertThat(variableResult).isEqualTo('-1000000000000000000000.00');
setup: ''


___NOTES___

Copyright 2026 Ahmed Abdelhamed. Recheck categories and run all tests after editing.
