declare module '@apiverve/domainrank' {
  export interface domainrankOptions {
    api_key: string;
    secure?: boolean;
  }

  /**
   * Describes fields the current plan does not unlock. Locked fields arrive as null
   * in `data`; `locked_fields` names them, using dot paths for nested fields.
   * Absent when the plan unlocks everything.
   */
  export interface PremiumInfo {
    message: string;
    upgrade_url: string;
    locked_fields: string[];
  }

  export interface domainrankResponse {
    status: string;
    error: string | null;
    data: DomainRankData;
    code?: number;
    premium?: PremiumInfo;
  }


  interface DomainRankData {
      domain:           null | string;
      ranked:           boolean | null;
      rank:             number | null;
      rankBand:         null | string;
      percentile:       number | null;
      pageRankPosition: number | null;
      hostsCrawled:     number | null;
      linkRank:         number | null;
      linkRankPrevious: number | null;
      linkRankChange:   number | null;
      tldRank:          number | null;
      referringSubnets: number | null;
      referringIPS:     number | null;
      rankedDomains:    number | null;
      dataAsOf:         DataAsOf;
  }
  
  interface DataAsOf {
      webGraph:     null | string;
      webGraphDate: Date | null;
      linkRank:     Date | null;
  }

  export default class domainrankWrapper {
    constructor(options: domainrankOptions);

    execute(callback: (error: any, data: domainrankResponse | null) => void): Promise<domainrankResponse>;
    execute(query: Record<string, any>, callback: (error: any, data: domainrankResponse | null) => void): Promise<domainrankResponse>;
    execute(query?: Record<string, any>): Promise<domainrankResponse>;
  }
}
