---
title: "MENA & Arabic Data Normalizer for Google Tag Manager"
description: "Convert Arabic and Persian digits, parse checkout prices, format MENA phone numbers and normalize Arabic text with a zero-permission GTM Web variable."
lang: en
permalink: /en/gtm-arabic-normalizer/
---

# MENA & Arabic Data Normalizer for Google Tag Manager

An Arabic checkout can display a correct total while passing a string such as `١٬٢٥٠٫٥٠ ر.س` to a tag. This free Web variable extracts the number `1250.5`. It can also format phones or clean names and cities. Create one variable per output.

## Set up a variable

1. In your Web container, open Templates → Variable Templates. Use Search Gallery if the template is listed. For manual installation, choose New → ⋮ → Import, select the downloaded `template.tpl`, check that Permissions is empty, run Tests and save.
2. Under Variables → New → Variable Configuration, select **MENA & Arabic Data Normalizer**. Set **Input Value** to an existing variable containing one value.
3. Choose **Normalization Mode**. Leave invisible character removal on to remove directional marks copied from Arabic forms. For local phones, select the country or supply a dynamic ISO-2 or dialing code.
4. Save and use Preview to compare the source and result with sample data. For a purchase, assign the numeric result to the value field and supply currency separately.

## Examples

| Mode | Input | Output |
|---|---|---|
| Digits to Western | `A-١٢۳۴` | `A-1234` |
| Price, number | `٢٥٠ ر.س` | `250` |
| Price, string with 3 decimals | `١٢٫٥٠٠ د.ك` | `"12.500"` |
| Phone, Egypt | `٠١٠٠١٢٣٤٥٦٧` | `+201001234567` |
| Phone, E.164 for Enhanced Conversions | `+966 050 123 4567` | `+966501234567` |
| Phone, digits only for Meta CAPI | `00971 050 123 4567` | `971501234567` |
| Arabic text, punctuation removed | `أَحْمَـد، القَاهِرَةُ` | `احمد القاهره` |

## Privacy

The variable runs synchronously with zero GTM permissions. It only transforms the supplied input. It does not send, store, log or hash it. Phone numbers and names remain personal data. Review consent and the configuration of any receiving tags separately.

## FAQ

### Why is a local phone undefined?

`0501234567` could be Saudi or Emirati. Select SA or AE, or pass the country from the form. A valid override takes priority over the default. The formatter checks lengths for 18 MENA countries and removes one trunk zero where applicable. Other international numbers need + or 00. Formatting cannot verify a subscriber.

### How do I avoid misreading a price?

Pass one amount. The parser reads the first numeric token and stops at spaces. A single comma in `1,250` groups thousands, while `0,500` means half. Use a dot or Arabic decimal mark for three-place amounts such as `12.500` or `١٢٫٥٠٠`. Choose Number for measurement or String with rounding for trailing zeros. Invalid prices default to undefined. Choose zero only if that matches your reporting rules.

### Can I preserve ة in a city?

Yes. Turn off Normalize Teh Marbuta. Diacritics, tatweel, alef, yeh, digit conversion, lowercase, whitespace and punctuation have separate controls. Keep the original spelling for display.

[Support from Ahmed Abdelhamed](https://ahmed-abdelhamed.com/)

<script type="application/ld+json">
{
  "@context": "https://schema.org",
  "@type": "SoftwareApplication",
  "name": "MENA & Arabic Data Normalizer",
  "url": "https://ahmed-abdelhamed.com/en/gtm-arabic-normalizer/",
  "applicationCategory": "DeveloperApplication",
  "operatingSystem": "Web",
  "isAccessibleForFree": true,
  "license": "https://www.apache.org/licenses/LICENSE-2.0",
  "author": {"@id": "https://ahmed-abdelhamed.com/#/schema/person/7480905fa8c862e687c91a2cdfebd122"}
}
</script>
