# Domain Rank API - Dart/Flutter Client

Domain Rank returns the popularity rank of a domain among 145 million registered domains, measured by harmonic centrality in Common Crawl's open web graph, with its percentile, band and the crawl it came from. Paid plans add the PageRank position, hosts crawled, and a backlink rank from referring subnets with its TLD rank, previous rank and change, plus referring subnet and IP counts. Subdomains and URLs resolve to their registered domain.

[![pub package](https://img.shields.io/pub/v/apiverve_domainrank.svg)](https://pub.dev/packages/apiverve_domainrank)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [Domain Rank API](https://apiverve.com/marketplace/domainrank?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_domainrank: ^1.2.7
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_domainrank/apiverve_domainrank.dart';

void main() async {
  final client = DomainrankClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'domain': 'google.com'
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
    "domain": "google.com",
    "ranked": true,
    "rank": 3,
    "rankBand": "top 100",
    "percentile": 100,
    "pageRankPosition": 2,
    "hostsCrawled": 18534,
    "linkRank": 1,
    "linkRankPrevious": 1,
    "linkRankChange": 0,
    "tldRank": 1,
    "referringSubnets": 502106,
    "referringIps": 2152669,
    "rankedDomains": 145593231,
    "dataAsOf": {
      "webGraph": "cc-main-2026-sep-oct-nov",
      "webGraphDate": "2026-11-16",
      "linkRank": "2026-11-28"
    }
  }
}
```

## API Reference

- **API Home:** [Domain Rank API](https://apiverve.com/marketplace/domainrank?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/domainrank](https://docs.apiverve.com/ref/domainrank?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
