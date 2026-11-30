# VAT Rates API - Dart/Flutter Client

VAT Rates is a European VAT rates API: send a two-letter country code and get the current VAT rates for that country as JSON, with the full standard, reduced, super-reduced and parking set for EU members plus the UK, and standard VAT/GST rates for non-EU countries such as Switzerland, Norway, Canada, India, Japan, Australia, Singapore, the UAE, Saudi Arabia and Turkey. Paid plans add historical rates by date and regional exceptions by postcode.

[![pub package](https://img.shields.io/pub/v/apiverve_vatrates.svg)](https://pub.dev/packages/apiverve_vatrates)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [VAT Rates API](https://apiverve.com/marketplace/vatrates?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_vatrates: ^1.2.7
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_vatrates/apiverve_vatrates.dart';

void main() async {
  final client = VatratesClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'country': 'DE',
      'date': '2020-07-01',
      'postcode': '35001'
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "country": "DE",
    "countryName": "Germany",
    "currency": "EUR",
    "effectiveFrom": "2021-01-01",
    "rates": {
      "standard": 19,
      "reduced": 7,
      "reduced2": null,
      "superReduced": null,
      "parking": null
    },
    "exception": null
  }
}
```

## API Reference

- **API Home:** [VAT Rates API](https://apiverve.com/marketplace/vatrates?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/vatrates](https://docs.apiverve.com/ref/vatrates?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
