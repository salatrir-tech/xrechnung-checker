# XRechnung Pre-Check

BETA. Free host may sleep (about 1 min cold start). Rule-based pre-check of XRechnung / ZUGFeRD XML (EN 16931 CII and UBL Invoice): mandatory fields, buyer reference, payment instructions and total arithmetic. It is NOT the official KoSIT validator: no XSD, no Schematron, no code lists, no credit notes, no PDF/A-3 checks. Passing does not mean the invoice is valid.

## Endpoints
- GET /health: Health check
- GET /v1/scope: Supported and not covered
- POST /v1/check: Check an invoice XML

Run: `npm install && npm test && npm start`. Set RAPIDAPI_PROXY_SECRET in production.

MIT license.
