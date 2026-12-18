# MENA & Arabic Data Normalizer

A Google Tag Manager Web variable that returns one normalized value synchronously. Use it for Arabic checkout totals, phone fields, customer names and cities. It works with existing variables from Salla, Zid, WooCommerce, Shopify, EasyOrders or Elementor. It does not depend on a particular data layer schema.

A general international phone formatter handles one part of this workflow. This template also converts Eastern Arabic, Persian/Urdu and fullwidth digits, removes invisible direction marks, distinguishes Arabic decimal and grouping marks, and normalizes Arabic spelling. Choose one mode per variable and keep the source unchanged.

## Install

**Manual import** — Download [template.tpl](https://raw.githubusercontent.com/elalmy/gtm-mena-arabic-normalizer/main/template.tpl) as a raw file. In a GTM Web container, open Templates → Variable Templates → New → ⋮ → Import. Select the file, inspect Permissions, run the tests and save.

**Gallery** — Once listed, open Templates → Variable Templates → Search Gallery. Select **MENA & Arabic Data Normalizer**, review it and choose Add to workspace.

Open Variables → New → Variable Configuration and choose the template. Set Input Value to an existing variable, select a mode and save. For example, feed a checkout total to Price / Number Parser and map the result to the purchase value. Keep the currency code separate. Check the result in Preview with synthetic data before publishing.

## Examples

| Mode | Input | Setting | Result |
|---|---|---|---|
| Digits | `طلب ١٢-۳۴-５` | Defaults | `طلب 12-34-5` |
| Price | `١٬٢٥٠٫٥٠ ر.س` | Number | `1250.5` |
| Price | `٢٥٠ ر.س` | Number | `250` |
| Price | `1.250,50 €` | Number | `1250.5` |
| Price | `١٢٫٥٠٠ د.ك` | String, 3 decimals | `"12.500"` |
| Phone | `٠١٠٠١٢٣٤٥٦٧` | EG | `+201001234567` |
| Phone | `00966 050 123 4567` | Digits only | `966501234567` |
| Phone | `0501234567` | AE | `+971501234567` |
| Phone | `0501234567` | None | `undefined` |
| Text | `أَحْمَـد، القَاهِرَةُ` | Remove punctuation | `احمد القاهره` |

## Parameters

| Field | Default | Effect |
|---|---|---|
| Input Value | Empty | Supply one value. Use strings to preserve phone prefixes. |
| Normalization Mode | Phone | Digits, price, phone or text |
| Remove invisible & RTL/LTR control characters | On | Remove bidi and zero-width marks, BOM and soft hyphen. Convert non-breaking, thin and figure spaces to ordinary spaces. |
| Decimal Rounding | None | None, 0, 2 or 3 places |
| Output Type | Number | String output pads selected decimal places |
| When Input Is Empty or Invalid | undefined | Price fallback can also return numeric zero or the original input |
| Default Country | None | Local phone context, see coverage below |
| Dynamic Country Code Override | Empty | Known ISO-2 or dial code such as AE, 971 or +971 takes priority over the default |
| Output Format | E.164 with + | Use the plus sign for Enhanced Conversions or digits only for Meta CAPI |
| When Phone Is Empty or Invalid | undefined | Alternatives are empty string or original input |
| Remove Arabic diacritics | On | Remove tashkeel and specified Quranic marks |
| Remove tatweel | On | Drop elongation characters |
| Normalize Alef variants | On | أ إ آ ٱ → ا |
| Normalize Teh Marbuta | On | ة → ه |
| Normalize Yeh / Alef Maqsura | On | ى ئ ی → ي |
| Convert Arabic/Persian digits | On | Convert digits in text mode |
| Convert Latin letters to lowercase | On | Apply lowercase to the string |
| Trim and collapse repeated spaces | On | Fold tabs, line breaks and space runs |
| Remove common punctuation | Off | Replace common Arabic and ASCII punctuation with spaces. An em dash remains. |

## Parsing rules

- **Digits** preserves all other characters after optional invisible cleanup. Empty strings remain empty in digits and text modes. Missing, null, object, array and function inputs use the mode's invalid behavior. Original input can return the unmodified value, including unsupported types.
- **Price** reads the first numeric token only. A minus must touch its first digit. Apostrophes between digits join groups. Spaces end the token, so `1 250` yields `1`. Currency dots outside the token are ignored. Supply one amount without an order number or a space inside the amount.
- Arabic `٫` marks decimals and `٬` groups thousands. With both ASCII separators, the last wins. Repeated dots alone or repeated commas alone group thousands. A single dot is decimal. A single comma is decimal except before exactly three digits with a nonzero left side. Compare `1,250` → `1250` and `0,500` → `0.5`. Use `12.500` or `١٢٫٥٠٠` for KWD, BHD, OMR and JOD. Rounding uses JavaScript floating-point arithmetic. Avoid using the parser for accounting or arbitrary precision.
- **Phone** checks recognized international prefixes before applying local context. With + or 00, unknown international codes pass through at 7–15 total digits. Without a prefix, a recognized dial code must leave a valid national length. For example, Kuwaiti `96512345` stays local with KW. Repeated-digit national numbers and residual leading zeros are rejected. Supply one phone without an extension.
- **Text** changes spelling and may merge distinct names. Preserve the original for display and turn off any unwanted folds.

### Phone coverage

National length excludes the dialing code and any removed trunk zero. These are formatting checks only. They cannot establish ownership, allocation or reachability.

| Country and dial code | National digits | Remove one trunk zero |
|---|---|---|
| EG +20, IQ +964 | 8–10 | Yes |
| SA +966, MA +212, SD +249 | 9 | Yes |
| AE +971, JO +962, PS +970, SY +963, DZ +213, LY +218 | 8–9 | Yes |
| LB +961 | 7–8 | Yes |
| YE +967 | 7–9 | Yes |
| KW +965, QA +974, BH +973, OM +968, TN +216 | 8 | No |

Libya accepts eight or nine digits for compatibility. Current fixed and mobile numbering metadata lists nine. Special services and short codes are outside this scope.

## Privacy and testing

The template requests zero GTM permissions. It processes the supplied value locally without reading cookies, storage, page globals or the data layer, making network requests or logging. It does not hash or anonymize data. Variables providing the input and tags receiving the output have separate behavior. Use customer data only in authorized fields with appropriate consent.

Run `node scripts/verify-local.js` with Node.js 22.15+ or 24+ and no npm packages. This checks the repository and executes the embedded scenarios with mocked GTM APIs. Run the tests again inside GTM. See the [release checklist](docs/submit-checklist.md).

[English guide](https://ahmed-abdelhamed.com/en/gtm-arabic-normalizer/) · [الدليل العربي](https://ahmed-abdelhamed.com/gtm-arabic-normalizer/) · [Support](https://ahmed-abdelhamed.com/)

Copyright 2026 Ahmed Abdelhamed (أحمد عبد الحميد). [Apache License 2.0](LICENSE).
