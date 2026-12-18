<p align="center">
  <a href="https://www.piloterr.com"><img src="images/banner.png" alt="Daft Scraper API by Piloterr – scrape Daft data as JSON" width="100%"></a>
</p>

# Daft Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Daft Scraper API** lets you extract public data from Daft as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Daft Property API** — One daft.ie property.
- **Daft Search API** — Property listings on daft.ie.

Use it for property price monitoring, market analytics, investment sourcing or rental yield models.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Daft Property API](#daft-property-api) | `/v2/daft/property` | 100 | One daft.ie property. query is the full property URL, the url field from a search result. The object adds description, images, seller_phone, shortcode, and state to the search card. |
| [Daft Search API](#daft-search-api) | `/v2/daft/search` | 100 | Property listings on daft.ie. query is a location slug such as ireland or dublin, or a full results URL. section is sale, rent, share, new, commercial_sale, or commercial_rent. page starts at 1. |

## Table of contents

- [How it works](#how-it-works)
- [Daft Property API](#daft-property-api)
- [Daft Search API](#daft-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Daft Property API

One daft.ie property. query is the full property URL, the url field from a search result. The object adds description, images, seller_phone, shortcode, and state to the search card.

`GET | POST https://api.piloterr.com/v2/daft/property` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Full daft.ie property URL, the url field from a search result |
| `return_page_source` | boolean | — | Return the page HTML instead of the parsed property |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/daft/property",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.daft.ie/for-sale/150-an-fiodan-doughiska-co-galway/6649101",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type DaftProperty = {
  id?: string;
  ber?: string;
  url?: string;
  price?: number;
  state?: string;
  title?: string;
  bedrooms?: number;
  category?: string;
  currency?: string;
  latitude?: number;
  bathrooms?: number;
  longitude?: number;
  shortcode?: string;
  floor_area?: number;
  description?: string;
  seller_name?: string;
  seller_phone?: string;
  price_display?: string;
  property_type?: string;
  seller_branch?: string;
  floor_area_unit?: string;
};

const params = new URLSearchParams({
  "query": "https://www.daft.ie/for-sale/150-an-fiodan-doughiska-co-galway/6649101",
});

const response = await fetch(`https://api.piloterr.com/v2/daft/property?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as DaftProperty;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/daft/property
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.daft.ie/for-sale/150-an-fiodan-doughiska-co-galway/6649101"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "6649101",
  "ber": "C",
  "url": "https://www.daft.ie/for-sale/150-an-fiodan-doughiska-co-galway/6649101",
  "price": 440000,
  "state": "PUBLISHED",
  "title": "150 An Fiodan, Doughiska, Co. Galway, H91V02H",
  "bedrooms": 4,
  "category": "Buy",
  "currency": "EUR",
  "latitude": 53.280503,
  "bathrooms": 3,
  "longitude": -8.982198,
  "shortcode": "16649101",
  "floor_area": 111,
  "description": "Welcome to 150 An Fiodán, Doughiska, Galway (H91 V02H)—a bright, welcoming four-bedroom end-of-terrace home that instantly feels like the…",
  "seller_name": "example",
  "seller_phone": "091396420",
  "price_display": "€440,000",
  "property_type": "Semi-D",
  "seller_branch": "LWK Group",
  "floor_area_unit": "sqm"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string |  |
| `ber` | string |  |
| `url` | string |  |
| `price` | integer |  |
| `state` | string |  |
| `title` | string |  |
| `bedrooms` | integer |  |
| `category` | string |  |
| `currency` | string |  |
| `latitude` | number |  |
| `bathrooms` | integer |  |
| `longitude` | number |  |
| `shortcode` | string |  |
| `floor_area` | integer |  |
| `description` | string |  |
| `seller_name` | string |  |
| `seller_phone` | string |  |
| `price_display` | string |  |
| `property_type` | string |  |
| `seller_branch` | string |  |
| `floor_area_unit` | string |  |

## Daft Search API

Property listings on daft.ie. query is a location slug such as ireland or dublin, or a full results URL. section is sale, rent, share, new, commercial_sale, or commercial_rent. page starts at 1.

`GET | POST https://api.piloterr.com/v2/daft/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Location slug or a daft.ie results URL. Example: dublin |
| `section` | string | — | sale, rent, share, new, commercial_sale, or commercial_rent. Default sale. Ignored when query is a URL. |
| `page` | number | — | Page number, starting at 1 |
| `return_page_source` | boolean | — | Return the page HTML instead of the parsed listing |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/daft/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "dublin",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type DaftSearch = {
  results?: {
    id?: string;
    ber?: string;
    url?: string;
    price?: number;
    title?: string;
    bedrooms?: number;
    category?: string;
    currency?: string;
    latitude?: number;
    bathrooms?: number;
    longitude?: number;
    sale_type?: string;
    floor_area?: number;
    seller_name?: string;
    price_display?: string;
    property_type?: string;
    seller_branch?: string;
    floor_area_unit?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "dublin",
});

const response = await fetch(`https://api.piloterr.com/v2/daft/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as DaftSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/daft/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "dublin"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "6649101",
      "ber": "C",
      "url": "https://www.daft.ie/for-sale/150-an-fiodan-doughiska-co-galway/6649101",
      "price": 440000,
      "title": "150 An Fiodan, Doughiska, Co. Galway, H91V02H",
      "bedrooms": 4,
      "category": "Buy",
      "currency": "EUR",
      "latitude": 53.280503,
      "bathrooms": 3,
      "longitude": -8.982198,
      "sale_type": "For Sale",
      "floor_area": 111,
      "seller_name": "example",
      "price_display": "€440,000",
      "property_type": "Semi-D",
      "seller_branch": "LWK Group",
      "floor_area_unit": "sqm"
    }
  ],
  "pagination": {
    "next": "https://www.daft.ie/property-for-sale/ireland?page=2",
    "page": 1,
    "per_page": 20,
    "total_pages": 758,
    "total_results": 15144
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].id` | string |  |
| `results[].ber` | string |  |
| `results[].url` | string |  |
| `results[].price` | integer |  |
| `results[].title` | string |  |
| `results[].bedrooms` | integer |  |
| `results[].category` | string |  |
| `results[].currency` | string |  |
| `results[].latitude` | number |  |
| `results[].bathrooms` | integer |  |
| `results[].longitude` | number |  |
| `results[].sale_type` | string |  |
| `results[].floor_area` | integer |  |
| `results[].seller_name` | string |  |
| `results[].price_display` | string |  |
| `results[].property_type` | string |  |
| `results[].seller_branch` | string |  |
| `results[].floor_area_unit` | string |  |
| `pagination` | object |  |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Property | Search |
|---|---|---|
| cURL (Bash) | [`property`](examples/curl/property.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`property`](examples/php/property.php) | [`search`](examples/php/search.php) |
| C# | [`property`](examples/csharp/Property.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`property`](examples/go/property.go) | [`search`](examples/go/search.go) |
| Java | [`property`](examples/java/PropertyExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`property`](examples/ruby/property.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`property`](examples/nodejs/property.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Price monitoring** — Track asking prices and price drops per area.
- **Market analytics** — Measure inventory, days on market and price per m² / sqft.
- **Investment sourcing** — Detect undervalued properties as soon as they are listed.
- **Rental yield models** — Combine sale and rent listings to estimate yields.
- **Proptech products** — Power portals, valuation tools and alerts with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Daft plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Daft?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/daft/property` **100**, `/v2/daft/search` **100**. See the [Piloterr website](https://www.piloterr.com) for plans.

### What data does the Daft API return?

Each endpoint returns structured JSON: **Daft Property** — `id`, `ber`, `url`, `price`, `state`, `title`; **Daft Search** — `results[]`, `results[].id`, `results[].ber`, `results[].url`, `results[].price`, `results[].title`.

### How do I paginate Daft results?

Use the `page` parameter and keep requesting while the response indicates more results.

### Can I get the raw HTML instead of JSON?

Yes. Set `return_page_source=true` and the response becomes `{"result": "..."}` with the page source.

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

- [Apartments Scraper API](https://github.com/piloterr/apartments-scraper)
- [Argenprop Scraper API](https://github.com/piloterr/argenprop-scraper)
- [Centris Scraper API](https://github.com/piloterr/centris-scraper)
- [Domain.com.au Scraper API](https://github.com/piloterr/domaincomau-scraper)
- [Fotocasa Scraper API](https://github.com/piloterr/fotocasa-scraper)
- [Funda Scraper API](https://github.com/piloterr/funda-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library).
- 🔑 [Get your API key](https://app.piloterr.com).

---

<p align="center">
  <a href="https://www.piloterr.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Daft is a trademark of its respective owner. This repository is not affiliated with or endorsed by Daft. Examples are released under the MIT license.</sub>
