/// Domain Rank API client for Dart/Flutter
///
/// Domain Rank returns the popularity rank of a domain among 145 million registered domains, measured by harmonic centrality in Common Crawl's open web graph, with its percentile, band and the crawl it came from. Paid plans add the PageRank position, hosts crawled, and a backlink rank from referring subnets with its TLD rank, previous rank and change, plus referring subnet and IP counts. Subdomains and URLs resolve to their registered domain.
///
/// For more information, visit: https://apiverve.com/marketplace/domainrank?utm_source=dart&utm_medium=referral&utm_content=readme
library apiverve_domainrank;

export 'src/client.dart';
export 'src/models.dart';
