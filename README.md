<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=usaspending-scraper"><img src="images/banner.png" alt="USAspending Scraper API by Piloterr – scrape USAspending data as JSON" width="100%"></a>
</p>

# USAspending Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=usaspending-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr USAspending Scraper API** lets you extract public data from USAspending as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **USAspending Award API** — USAspending award API: fetch one US federal award by its generated ID or award URL, with the obligated amount as a number and as dollar text.
- **USAspending Search API** — Search US federal awards on USAspending by keyword: contracts, grants, IDVs or loans, with amounts, agencies, dates and pagination.

Use it for lead generation, CRM enrichment, market mapping, investment research or job market analytics.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [USAspending Award API](#usaspending-award-api) | `/v2/usaspending/award` | 100 | USAspending award API |
| [USAspending Search API](#usaspending-search-api) | `/v2/usaspending/search` | 100 | Search US federal awards on USAspending by keyword |

## Table of contents

- [How it works](#how-it-works)
- [USAspending Award API](#usaspending-award-api)
- [USAspending Search API](#usaspending-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=usaspending-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## USAspending Award API

USAspending award API: fetch one US federal award by its generated ID or award URL, with the obligated amount as a number and as dollar text.

`GET | POST https://api.piloterr.com/v2/usaspending/award` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Award to read: its generated_internal_id, as returned by USAspending Search, or its usaspending.gov/award URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/usaspending/award",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "CONT_AWD_GSFC0198106DNAS526555_8000_-NONE-_-NONE-",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type UsaspendingAward = {
  url?: string;
  city?: string;
  state?: string;
  country?: string;
  award_id?: string;
  category?: string;
  end_date?: string;
  psc_code?: string;
  type_code?: string;
  award_type?: string;
  naics_code?: string;
  start_date?: string;
  date_signed?: string;
  description?: string;
  award_amount?: number;
  recipient_uei?: string;
  amount_display?: string;
  funding_agency?: string;
  recipient_name?: string;
  subaward_count?: number;
  awarding_agency?: string;
  psc_description?: string;
  naics_description?: string;
  awarding_sub_agency?: string;
  generated_internal_id?: string;
};

const params = new URLSearchParams({
  "query": "CONT_AWD_GSFC0198106DNAS526555_8000_-NONE-_-NONE-",
});

const response = await fetch(`https://api.piloterr.com/v2/usaspending/award?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as UsaspendingAward;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/usaspending/award
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "CONT_AWD_GSFC0198106DNAS526555_8000_-NONE-_-NONE-"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "url": "https://www.usaspending.gov/award/CONT_AWD_GSFC0198106DNAS526555_8000_-NONE-_-NONE-/",
  "city": "BALTIMORE",
  "state": "MD",
  "country": "UNITED STATES",
  "award_id": "GSFC0198106DNAS526555",
  "category": "contract",
  "end_date": "2027-11-26",
  "psc_code": "AR21",
  "type_code": "D",
  "award_type": "DEFINITIVE CONTRACT",
  "naics_code": "333314",
  "start_date": "1987-09-15",
  "date_signed": "1987-09-15",
  "description": "THE PRIMARY ACTIVITIES COVERED BY THIS EFFORT INCLUDE THE FINAL SERVICING MISSION AND SUBSEQUENT OPERATIONS THROUGH END-OF-MISSION. ...",
  "award_amount": 2562407420,
  "recipient_uei": "W1NBN156CYF9",
  "amount_display": "$2,562,407,420.00",
  "funding_agency": "National Aeronautics and Space Administration",
  "recipient_name": "ASSOCIATION OF UNIVERSITIES FOR RESEARCH IN ASTRONOMY, INC.",
  "subaward_count": 9,
  "awarding_agency": "National Aeronautics and Space Administration",
  "psc_description": "R&D- SPACE: SCIENCE/APPLICATIONS (BASIC RESEARCH)",
  "naics_description": "Optical Instrument and Lens Manufacturing",
  "awarding_sub_agency": "National Aeronautics and Space Administration",
  "generated_internal_id": "CONT_AWD_GSFC0198106DNAS526555_8000_-NONE-_-NONE-"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `url` | string | Award page on usaspending.gov. |
| `city` | string | City of the place of performance. |
| `state` | string | State code of the place of performance. |
| `country` | string | Country of the place of performance. |
| `award_id` | string | Award number given by the agency. |
| `category` | string | Category of the award, for example contract. |
| `end_date` | string | End of the period of performance, YYYY-MM-DD. |
| `psc_code` | string | Product or service code of the award. |
| `type_code` | string | Award type code. |
| `award_type` | string | Type of award, for example DEFINITIVE CONTRACT. |
| `naics_code` | string | NAICS industry code. |
| `start_date` | string | Start of the period of performance, YYYY-MM-DD. |
| `date_signed` | string | Date the award was signed, YYYY-MM-DD. |
| `description` | string | Text describing what the award pays for. |
| `award_amount` | integer | Obligated amount in US dollars; for loans, the total loan value when given. |
| `recipient_uei` | string | Unique Entity ID of the recipient. |
| `amount_display` | string | award_amount formatted as dollar text, for example $4,345,585,999.01. |
| `funding_agency` | string | Agency that funds the award. |
| `recipient_name` | string | Organization that received the award. |
| `subaward_count` | integer | Number of subawards. |
| `awarding_agency` | string | Agency that awarded the contract. |
| `psc_description` | string | Label of the product or service code. |
| `naics_description` | string | Label of the NAICS code. |
| `awarding_sub_agency` | string | Sub-agency that awarded the contract. |
| `generated_internal_id` | string | USAspending identifier of the award. |

## USAspending Search API

Search US federal awards on USAspending by keyword: contracts, grants, IDVs or loans, with amounts, agencies, dates and pagination.

`GET | POST https://api.piloterr.com/v2/usaspending/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Required. A keyword or a usaspending.gov search URL; an award URL returns 400. Example: |
| `award_type` | string | — | Optional. A group: contract (used when omitted), grant, idv or loan. A single award type code is also accepted. Example: |
| `page` | number | — | Optional. Page number, starting at 1 (default). Each page holds up to 10 awards. Example: |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/usaspending/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "software",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type UsaspendingSearch = {
  results?: {
    url?: string;
    city?: unknown;
    state?: unknown;
    award_id?: string;
    end_date?: string;
    psc_code?: unknown;
    award_type?: unknown;
    naics_code?: unknown;
    start_date?: string;
    description?: string;
    award_amount?: number;
    amount_display?: string;
    funding_agency?: string;
    recipient_name?: string;
    awarding_agency?: string;
    awarding_sub_agency?: string;
    generated_internal_id?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: unknown;
    total_results?: unknown;
  };
};

const params = new URLSearchParams({
  "query": "software",
});

const response = await fetch(`https://api.piloterr.com/v2/usaspending/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as UsaspendingSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/usaspending/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "software"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "url": "https://www.usaspending.gov/award/CONT_AWD_GSFC0198106DNAS526555_8000_-NONE-_-NONE-/",
      "city": null,
      "state": null,
      "award_id": "GSFC0198106DNAS526555",
      "end_date": "2027-11-26",
      "psc_code": null,
      "award_type": null,
      "naics_code": null,
      "start_date": "1987-09-15",
      "description": "THE PRIMARY ACTIVITIES COVERED BY THIS EFFORT INCLUDE THE FINAL SERVICING MISSION AND SUBSEQUENT OPERATIONS THROUGH END-OF-MISSION…",
      "award_amount": 2562407420,
      "amount_display": "$2,562,407,420.00",
      "funding_agency": "National Aeronautics and Space Administration",
      "recipient_name": "ASSOCIATION OF UNIVERSITIES FOR RESEARCH IN ASTRONOMY, INC.",
      "awarding_agency": "National Aeronautics and Space Administration",
      "awarding_sub_agency": "National Aeronautics and Space Administration",
      "generated_internal_id": "CONT_AWD_GSFC0198106DNAS526555_8000_-NONE-_-NONE-"
    },
    {
      "url": "https://www.usaspending.gov/award/CONT_AWD_VA11817F1888_3600_GS35F0884P_4730/",
      "city": null,
      "state": null,
      "award_id": "VA11817F1888",
      "end_date": "2022-03-31",
      "psc_code": null,
      "award_type": null,
      "naics_code": null,
      "start_date": "2017-04-01",
      "description": "THE PURPOSE OF THIS ACQUISITION IS TO PROVIDE THE DEPARTMENT OF VETERANS AFFAIRS WITH AN ENTERPRISE AGREEMENT FOR BRAND NAME MICROSOFT SO…",
      "award_amount": 1730532626.58,
      "amount_display": "$1,730,532,626.58",
      "funding_agency": "Department of Veterans Affairs",
      "recipient_name": "DELL FEDERAL SYSTEMS L.P",
      "awarding_agency": "Department of Veterans Affairs",
      "awarding_sub_agency": "Department of Veterans Affairs",
      "generated_internal_id": "CONT_AWD_VA11817F1888_3600_GS35F0884P_4730"
    }
  ],
  "pagination": {
    "next": "https://www.usaspending.gov/search/?keywords=software&page=2",
    "page": 1,
    "per_page": 10,
    "total_pages": null,
    "total_results": null
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Awards, largest amount first: award_id, generated_internal_id, recipient_name, award_amount, amount_display, description, agencies, dates, award_type, city, sta |
| `results[].url` | string |  |
| `results[].city` | null |  |
| `results[].state` | null |  |
| `results[].award_id` | string |  |
| `results[].end_date` | string |  |
| `results[].psc_code` | null |  |
| `results[].award_type` | null |  |
| `results[].naics_code` | null |  |
| `results[].start_date` | string |  |
| `results[].description` | string |  |
| `results[].award_amount` | integer |  |
| `results[].amount_display` | string |  |
| `results[].funding_agency` | string |  |
| `results[].recipient_name` | string |  |
| `results[].awarding_agency` | string |  |
| `results[].awarding_sub_agency` | string |  |
| `results[].generated_internal_id` | string |  |
| `pagination` | object | page, per_page (10), total_results and total_pages (both null) and next (URL of the following page, or null). |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | null |  |
| `pagination.total_results` | null |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Award | Search |
|---|---|---|
| cURL (Bash) | [`award`](examples/curl/award.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`award`](examples/php/award.php) | [`search`](examples/php/search.php) |
| C# | [`award`](examples/csharp/Award.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`award`](examples/go/award.go) | [`search`](examples/go/search.go) |
| Java | [`award`](examples/java/AwardExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`award`](examples/ruby/award.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`award`](examples/nodejs/award.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Lead generation** — Build target account lists from public company data.
- **CRM enrichment** — Keep firmographics, websites and descriptions up to date.
- **Market mapping** — Map competitors and segments across countries and industries.
- **Investment research** — Screen companies, funding and signals for deal flow.
- **Job market analytics** — Track hiring, roles and salaries where available.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — USAspending plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=usaspending-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape USAspending?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/usaspending/award` **100**, `/v2/usaspending/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=usaspending-scraper) for plans.

### What data does the USAspending API return?

Each endpoint returns structured JSON: **USAspending Award** — `url`, `city`, `state`, `country`, `award_id`, `category`; **USAspending Search** — `results[]`, `results[].url`, `results[].city`, `results[].state`, `results[].award_id`, `results[].end_date`.

### How do I paginate USAspending results?

Use the `page` parameter and keep requesting while the response indicates more results.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [Capterra Scraper API](https://github.com/piloterr/capterra-scraper)
- [ClearedJobs Scraper API](https://github.com/piloterr/clearedjobs-scraper)
- [Company Database Scraper API](https://github.com/piloterr/company-data-api)
- [Crunchbase Scraper API](https://github.com/piloterr/crunchbase-scraper)
- [Europages Scraper API](https://github.com/piloterr/europages-scraper)
- [Fiverr Scraper API](https://github.com/piloterr/fiverr-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=usaspending-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=usaspending-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=usaspending-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=usaspending-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>USAspending is a trademark of its respective owner. This repository is not affiliated with or endorsed by USAspending. Examples are released under the MIT license.</sub>
