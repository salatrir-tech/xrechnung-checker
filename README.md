# XRechnung Pre-Check

BETA. Rule-based pre-check for German e-invoices (XRechnung and the XML inside ZUGFeRD), CII and UBL Invoice. **Not the official KoSIT validator.** Passing does not mean an invoice is valid or accepted. Not legal or tax advice.

## Rules checked
- Mandatory header fields (BR-01, BR-02, BR-06, BR-16 and others)
- Buyer reference (BR-DE-15)
- Payment instructions
- Line totals, VAT total and grand total (BR-CO-10, BR-CO-15, BR-CO-16)

## Not covered
No XSD, no Schematron, no code lists, no credit notes, no PDF/A-3 checks, no Peppol BIS or Leitweg-ID checks. `GET /v1/scope` lists this in the API itself.

## Endpoints
- `GET /health`: health check
- `GET /v1/scope`: what is covered and not covered
- `POST /v1/check`: send `{"xml": "<Invoice ...>"}` (max 600 KB)

## Example output
A synthetic UBL invoice with no BuyerReference and a total with VAT of 120.00 instead of 119.00:

```json
{
  "syntax": "UBL",
  "passed_subset": false,
  "error_count": 2,
  "issues": [
    {"severity": "error", "rule": "BR-DE-15", "field": "BT-10 Buyer reference", "message": "XRechnung requires a buyer reference (Leitweg-ID for public bodies)."},
    {"severity": "error", "rule": "BR-CO-15", "field": "BT-112", "message": "Total with VAT should be 119 (total without VAT + VAT total) but is 120."}
  ]
}
```

Hosted version on RapidAPI (free plan): https://rapidapi.com/salatrirtech/api/xrechnung-pre-check . The free host may sleep (about 1 min cold start). Tested on synthetic invoices only.

Run: `npm install && npm test && npm start`. Set RAPIDAPI_PROXY_SECRET in production. MIT license.
