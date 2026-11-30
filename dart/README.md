# Tense Converter API - Dart/Flutter Client

Tense Converter rewrites text into past, present or future tense. Submit any passage with your chosen target tense to receive the transformed wording and a flag indicating whether the text changed.

[![pub package](https://img.shields.io/pub/v/apiverve_tenseconverter.svg)](https://pub.dev/packages/apiverve_tenseconverter)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [Tense Converter API](https://apiverve.com/marketplace/tenseconverter?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_tenseconverter: ^1.2.7
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_tenseconverter/apiverve_tenseconverter.dart';

void main() async {
  final client = TenseconverterClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'text': 'I am walking down the street, and I can see a dog',
      'tense': 'past'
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
    "tense": "past",
    "result": "I was walking down the street, and I could see a dog",
    "changed": true
  }
}
```

## API Reference

- **API Home:** [Tense Converter API](https://apiverve.com/marketplace/tenseconverter?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/tenseconverter](https://docs.apiverve.com/ref/tenseconverter?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
