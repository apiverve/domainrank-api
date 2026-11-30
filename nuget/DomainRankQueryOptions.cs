using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.DomainRank
{
    /// <summary>
    /// Query options for the Domain Rank API
    /// </summary>
    public class DomainRankQueryOptions
    {
        /// <summary>
        /// Domain, hostname or web address, for example wikipedia.org or https://www.bbc.co.uk/news
        /// </summary>
        [JsonProperty("domain")]
        public string Domain { get; set; }
    }
}
