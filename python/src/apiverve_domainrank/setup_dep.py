from setuptools import setup, find_packages

setup(
    name='apiverve_domainrank',
    version='1.2.9',
    packages=find_packages(),
    include_package_data=True,
    install_requires=[
        'requests',
        'setuptools'
    ],
    description='Domain Rank returns the popularity rank of a domain among 145 million registered domains, measured by harmonic centrality in Common Crawl's open web graph, with its percentile, band and the crawl it came from. Paid plans add the PageRank position, hosts crawled, and a backlink rank from referring subnets with its TLD rank, previous rank and change, plus referring subnet and IP counts. Subdomains and URLs resolve to their registered domain.',
    author='APIVerve',
    author_email='hello@apiverve.com',
    url='https://apiverve.com/marketplace/domainrank?utm_source=pypi&utm_medium=referral&utm_content=homepage',
    classifiers=[
        'Programming Language :: Python :: 3',
        'Operating System :: OS Independent',
    ],
    python_requires='>=3.6',
)
