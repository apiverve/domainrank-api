# Domain Rank API - PHP Package

Domain Rank returns the popularity rank of a domain among 145 million registered domains, measured by harmonic centrality in Common Crawl's open web graph, with its percentile, band and the crawl it came from. Paid plans add the PageRank position, hosts crawled, and a backlink rank from referring subnets with its TLD rank, previous rank and change, plus referring subnet and IP counts. Subdomains and URLs resolve to their registered domain.

## Installation

Install via Composer:

```bash
composer require apiverve/domainrank
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```php
<?php

require_once 'vendor/autoload.php';

use APIVerve\Domainrank\Client;

// Initialize the client
$client = new Client('YOUR_API_KEY');

// Make a request
$response = $client->execute(['domain' => 'google.com']);

// Print the response
print_r($response);
```


### Error Handling

```php
use APIVerve\Domainrank\Client;
use APIVerve\Domainrank\Exceptions\APIException;
use APIVerve\Domainrank\Exceptions\ValidationException;

try {
    $response = $client->execute(['domain' => 'google.com']);
    print_r($response['data']);
} catch (ValidationException $e) {
    echo "Validation error: " . implode(', ', $e->getErrors());
} catch (APIException $e) {
    echo "API error: " . $e->getMessage();
    echo "Status code: " . $e->getStatusCode();
}
```

### Debug Mode

```php
// Enable debug logging
$client = new Client(
    apiKey: 'YOUR_API_KEY',
    debug: true
);
```

## Example Response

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

## Requirements

- PHP 7.4 or higher
- Guzzle HTTP client

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/domainrank?utm_source=packagist&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/domainrank?utm_source=php&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/domainrank?utm_source=php&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This package is available under the [MIT License](LICENSE).
