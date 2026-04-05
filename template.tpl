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
  "displayName": "Heytag EEA/EFTA Country Converter (Web)",
  "categories": ["UTILITY", "CONVERSIONS", "ANALYTICS"],
  "description": {
    "text": "Universal transformer for EEA \u0026 EFTA countries. Converts names to ISO 3166-1 (Alpha-2/3, Numeric) or E.164 phone prefixes. Includes Swiss support and umlaut normalization.",
    "translations": [
      {
        "locale": "de",
        "text": "Universeller Konverter für EWR- und EFTA-Staaten. Wandelt Ländernamen in ISO 3166-1 (Alpha-2/3, Numerisch) oder E.164 Telefonvorwahlen um. Inklusive Unterstützung für die Schweiz und automatischer Umlaut-Normalisierung."
      }
    ]
  },
  "containerContexts": [
    "WEB"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "TEXT",
    "name": "inputVariable",
    "displayName": {
      "text": "Input Value (Country/ISO)",
      "translations": [
        {
          "locale": "de",
          "text": "Eingabewert (Land/ISO)"
        }
      ]
    },
    "simpleValueType": true,
    "help": {
      "text": "Select the variable containing the country name or ISO code. Supports English, German, and native languages; includes automatic umlaut normalization.",
      "translations": [
        {
          "locale": "de",
          "text": "Variable mit Ländername oder ISO-Code auswählen. Erkennt Deutsch, Englisch und Landessprache; inkl. automatischer Umlaut-Bereinigung."
        }
      ]
    },
    "alwaysInSummary": true,
    "notSetText": {
      "text": "Please select a variable or enter a value.",
      "translations": [
        {
          "locale": "de",
          "text": "Bitte wählen Sie eine Variable aus oder geben Sie einen Wert an."
        }
      ]
    }
  },
  {
    "type": "SELECT",
    "name": "outputType",
    "displayName": {
      "text": "Output Format",
      "translations": [
        {
          "locale": "de",
          "text": "Ausgabeformat"
        }
      ]
    },
    "selectItems": [
      {
        "value": "iso2",
        "displayValue": {
          "text": "ISO 3166-1 Alpha-2 (e.g., DE)",
          "translations": [
            {
              "locale": "de",
              "text": "ISO 3166-1 Alpha-2 (z. B. DE)"
            }
          ]
        }
      },
      {
        "value": "iso3",
        "displayValue": {
          "text": "ISO 3166-1 Alpha-3 (e.g., DEU)",
          "translations": [
            {
              "locale": "de",
              "text": "ISO 3166-1 Alpha-3 (z. B. DEU)"
            }
          ]
        }
      },
      {
        "value": "numeric",
        "displayValue": {
          "text": "ISO 3166-1 Numeric (e.g., 276)",
          "translations": [
            {
              "locale": "de",
              "text": "ISO 3166-1 Numeric (z. B. 276)"
            }
          ]
        }
      },
      {
        "value": "dial",
        "displayValue": {
          "text": "Phone Prefix without + (e.g., 49)",
          "translations": [
            {
              "locale": "de",
              "text": "Telefonvorwahl ohne + (z. B. 49)"
            }
          ]
        }
      },
      {
        "value": "prefix",
        "displayValue": {
          "text": "Phone Prefix with + (e.g., +49)",
          "translations": [
            {
              "locale": "de",
              "text": "Telefonvorwahl mit + (z. B. +49)"
            }
          ]
        }
      }
    ],
    "simpleValueType": true,
    "help": {
      "text": "Select the format for the output value (e.g ISO codes or phone prefixes).",
      "translations": [
        {
          "locale": "de",
          "text": "Wählen Sie aus, in welchem Format der Wert ausgegeben werden soll (z. B. ISO-Codes oder Telefonvorwahlen)."
        }
      ]
    },
    "defaultValue": "iso2"
  },
  {
    "type": "TEXT",
    "name": "defaultValue",
    "displayName": {
      "text": "Default Return Value",
      "translations": [
        {
          "locale": "de",
          "text": "Standard-Rückgabewert"
        }
      ]
    },
    "simpleValueType": true,
    "help": {
      "text": "This value is returned if no match is found in the EEA/EFTA database. If left empty, the result will be undefined.",
      "translations": [
        {
          "locale": "de",
          "text": "Dieser Wert wird ausgegeben, falls keine Übereinstimmung in der EWR/EFTA-Datenbank gefunden wird. Ohne Eingabe wird undefined zurückgegeben."
        }
      ]
    }
  }
]


___SANDBOXED_JS_FOR_WEB_TEMPLATE___

const log = require('logToConsole');

var normalize = function(str) {
  if (!str) return '';
  
  var s = str.toString().toLowerCase().trim();
  
  s = s.split('ä').join('ae');
  s = s.split('ö').join('oe');
  s = s.split('ü').join('ue');
  s = s.split('ß').join('ss');
  
  var clean = '';
  for (var i = 0; i < s.length; i++) {
    var char = s.charAt(i);
    if ((char >= 'a' && char <= 'z') || (char >= '0' && char <= '9')) {
      clean += char;
    }
  }
  return clean;
};

var registry = [
  { dial: '43', iso2: 'AT', iso3: 'AUT', num: '040', names: ['oesterreich', 'austria', 'at'] },
  { dial: '32', iso2: 'BE', iso3: 'BEL', num: '056', names: ['belgien', 'belgium', 'be'] },
  { dial: '359', iso2: 'BG', iso3: 'BGR', num: '100', names: ['bulgarien', 'bulgaria', 'bg'] },
  { dial: '357', iso2: 'CY', iso3: 'CYP', num: '196', names: ['zypern', 'cyprus', 'cy'] },
  { dial: '420', iso2: 'CZ', iso3: 'CZE', num: '203', names: ['tschechien', 'czechia', 'cz'] },
  { dial: '49', iso2: 'DE', iso3: 'DEU', num: '276', names: ['deutschland', 'germany', 'de'] },
  { dial: '45', iso2: 'DK', iso3: 'DNK', num: '208', names: ['daenemark', 'denmark', 'dk'] },
  { dial: '372', iso2: 'EE', iso3: 'EST', num: '233', names: ['estland', 'estonia', 'ee'] },
  { dial: '34', iso2: 'ES', iso3: 'ESP', num: '724', names: ['spanien', 'spain', 'es'] },
  { dial: '358', iso2: 'FI', iso3: 'FIN', num: '246', names: ['finnland', 'finland', 'fi'] },
  { dial: '33', iso2: 'FR', iso3: 'FRA', num: '250', names: ['frankreich', 'france', 'fr'] },
  { dial: '30', iso2: 'GR', iso3: 'GRC', num: '300', names: ['griechenland', 'greece', 'gr'] },
  { dial: '385', iso2: 'HR', iso3: 'HRV', num: '191', names: ['kroatien', 'croatia', 'hr'] },
  { dial: '36', iso2: 'HU', iso3: 'HUN', num: '348', names: ['ungarn', 'hungary', 'hu'] },
  { dial: '353', iso2: 'IE', iso3: 'IRL', num: '372', names: ['irland', 'ireland', 'ie'] },
  { dial: '354', iso2: 'IS', iso3: 'ISL', num: '352', names: ['island', 'iceland', 'is'] },
  { dial: '39', iso2: 'IT', iso3: 'ITA', num: '380', names: ['italien', 'italy', 'it'] },
  { dial: '423', iso2: 'LI', iso3: 'LIE', num: '438', names: ['liechtenstein', 'li'] },
  { dial: '370', iso2: 'LT', iso3: 'LTU', num: '440', names: ['litauen', 'lithuania', 'lt'] },
  { dial: '352', iso2: 'LU', iso3: 'LUX', num: '442', names: ['luxemburg', 'luxembourg', 'lu'] },
  { dial: '371', iso2: 'LV', iso3: 'LVA', num: '428', names: ['lettland', 'latvia', 'lv'] },
  { dial: '356', iso2: 'MT', iso3: 'MLT', num: '470', names: ['malta', 'mt'] },
  { dial: '31', iso2: 'NL', iso3: 'NLD', num: '528', names: ['niederlande', 'netherlands', 'nl'] },
  { dial: '47', iso2: 'NO', iso3: 'NOR', num: '578', names: ['norwegen', 'norway', 'no'] },
  { dial: '48', iso2: 'PL', iso3: 'POL', num: '616', names: ['polen', 'poland', 'pl'] },
  { dial: '351', iso2: 'PT', iso3: 'PRT', num: '620', names: ['portugal', 'pt'] },
  { dial: '40', iso2: 'RO', iso3: 'ROU', num: '642', names: ['rumaenien', 'romania', 'ro'] },
  { dial: '46', iso2: 'SE', iso3: 'SWE', num: '752', names: ['schweden', 'sweden', 'se'] },
  { dial: '386', iso2: 'SI', iso3: 'SVN', num: '705', names: ['slowenien', 'slovenia', 'si'] },
  { dial: '421', iso2: 'SK', iso3: 'SVK', num: '703', names: ['slowakei', 'slovakia', 'sk'] },
  { dial: '41', iso2: 'CH', iso3: 'CHE', num: '756', names: ['schweiz', 'switzerland', 'ch'] }
];

var input = normalize(data.inputVariable);
if (!input) return data.defaultValue || undefined;

var match = null;

for (var i = 0; i < registry.length; i++) {
  var country = registry[i];
  
  for (var j = 0; j < country.names.length; j++) {
    if (country.names[j] === input) {
      match = country;
      break;
    }
  }
  
  if (!match) {
    if (normalize(country.iso3) === input || country.num === input) {
      match = country;
    }
  }
  
  if (match) break;
}

if (!match) return data.defaultValue || undefined;

var mode = data.outputType;

switch (mode) {
  case 'iso2':
    return match.iso2;
  case 'iso3':
    return match.iso3;
  case 'numeric':
    return match.num;
  case 'dial':
    return match.dial;
  case 'prefix':
    return '+' + match.dial;
  default:
    return match.iso2; // Voreingestellter Standard Alpha-2
}


___WEB_PERMISSIONS___

[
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
- name: DE (ISO2)
  code: |-
    let r1 = runCode(mockData.de);
    assertThat(r1).isEqualTo('DE');
- name: AT (Dial)
  code: |-
    let r2 = runCode(mockData.at);
    assertThat(r2).isEqualTo('43');
- name: CH (ISO3)
  code: |-
    let r3 = runCode(mockData.ch);
    assertThat(r3).isEqualTo('CHE');
- name: NO (Prefix)
  code: |-
    let r4 = runCode(mockData.no);
    assertThat(r4).isEqualTo('+47');
- name: ES (Numeric)
  code: |-
    let r5 = runCode(mockData.numeric);
    assertThat(r5).isEqualTo('724');
- name: Non EWR Country
  code: |-
    let r6 = runCode(mockData.uk);
    assertThat(r6).isUndefined();
setup: |-
  const mockData = {
    de: { inputVariable: 'Deutschland', outputType: 'iso2' },
    at: { inputVariable: 'Österreich', outputType: 'dial' },
    ch: { inputVariable: 'Schweiz', outputType: 'iso3' },
    no: { inputVariable: 'Norway', outputType: 'prefix' },
    numeric: { inputVariable: 'Spanien', outputType: 'numeric' },
    typo: { inputVariable: ' DEUTSCHLAND  ', outputType: 'iso2' },
    uk: { inputVariable: 'United Kingdom', outputType: 'iso2' }
  };


___NOTES___

Created on 5.4.2026, 23:29:30


