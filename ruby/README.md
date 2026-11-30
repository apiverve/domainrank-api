# Domain Rank API - Ruby Gem

Domain Rank returns the popularity rank of a domain among 145 million registered domains, measured by harmonic centrality in Common Crawl's open web graph, with its percentile, band and the crawl it came from. Paid plans add the PageRank position, hosts crawled, and a backlink rank from referring subnets with its TLD rank, previous rank and change, plus referring subnet and IP counts. Subdomains and URLs resolve to their registered domain.

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'apiverve_domainrank'
```

And then execute:

```bash
$ bundle install
```

Or install it yourself as:

```bash
$ gem install apiverve_domainrank
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```ruby
require 'apiverve_domainrank'

# Initialize the client
client = APIVerve::Domainrank::Client.new(api_key: "YOUR_API_KEY")

# Make a request
response = client.execute({ domain: "google.com" })

# Print the response
puts response
```


### Error Handling

```ruby
begin
  response = client.execute({ domain: "google.com" })
  puts response["data"]
rescue APIVerve::Domainrank::ValidationError => e
  puts "Validation error: #{e.errors.join(', ')}"
rescue APIVerve::Domainrank::APIError => e
  puts "API error: #{e.message}"
  puts "Status code: #{e.status_code}"
end
```

### Debug Mode

```ruby
# Enable debug logging
client = APIVerve::Domainrank::Client.new(
  api_key: "YOUR_API_KEY",
  debug: true
)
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

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/domainrank?utm_source=rubygems&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/domainrank?utm_source=ruby&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/domainrank?utm_source=ruby&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This gem is available under the [MIT License](LICENSE).
