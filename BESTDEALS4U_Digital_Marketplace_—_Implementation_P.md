# BESTDEALS4U Digital Marketplace — Implementation Plan

## Goal and scope
Build the existing managed Webdev project as the foundation for a responsive, full-stack marketplace. Reuse the teal-and-warm-gold visual direction and relevant interaction ideas from the uploaded storefront, but do not copy its insecure mock payment or unverified business, product, pricing, affiliate, or customer data. Use the provided archive as reference material only. Deliver accurate catalog/cart/merchant flows based on owner-supplied facts, with no fake paid orders, fake winners, fabricated reviews, or unsupported compliance claims.

## Implementation approach
- Preserve the initialized React + TypeScript/Vite client, Express/tRPC server, Drizzle ORM, and project-managed MySQL database. Use that database for durable users, listings, orders, referrals, event deduplication, and seller records as requirements are confirmed; apply deterministic additive migrations.
- Keep the public shopping experience distinct from authenticated buyer, merchant, and administrator workflows. Use real authentication and server-side authorization; do not import the archive's custom password/session implementation or its unsafe default secrets.
- Store prices as integer minor units with an explicitly chosen ISO currency. Calculate totals and discount eligibility only on the server from current listing data. Keep inventory, merchant identity, seller terms, refund/shipping information, and referral liability auditable.
- Implement checkout only through the authorized, supported payment integration after the owner confirms the correct account and marketplace money flow. Do not simulate Stripe, card validation, payment success, refunds, or order history. A completed order must rely on verified provider events, persistent records, and idempotent webhook processing.
- Add analytics only with owner-supplied GA4/Ads IDs and an appropriate consent mechanism. Never emit the placeholder IDs from the attachments or load non-essential tracking before consent. Use only confirmed contact and social URLs; omit local-business claims until the real business address/jurisdiction is confirmed.
- Provide clear customer-facing terms, privacy, returns/refunds, delivery, seller disclosures, and contact details once the applicable markets and business identity are supplied. This work can improve implementation hygiene but cannot certify legal compliance.
- Prepare the project's real publish declaration and publish only an owner-approved checkpoint. Do not imply the site is production-ready while catalog, fulfillment, legal, or payment prerequisites remain unresolved.

## Design
- **Movement:** contemporary independent marketplace, with restrained editorial commerce cues.
- **Core principles:** credible, mobile-first, accessible, easy to scan, transparent about prices and seller responsibility.
- **Color philosophy:** retain the reference's deep teal for trust and action, warm gold for deal accents, and a soft neutral canvas for legibility; avoid false urgency or fabricated discount badges.
- **Layout paradigm:** compact utility header, large search-first entry, category-led discovery, asymmetric editorial feature, and clear product-listing areas that collapse cleanly to one column on mobile.
- **Signature elements:** a distinctive BESTDEALS4U wordmark treatment; teal purchase controls with gold deal markers; clear seller/price/shipping metadata on listing cards.
- **Interaction philosophy:** fast search/filtering, keyboard-usable controls, a cart summary that never hides fees or terms, and honest pending-payment states.
- **Animation:** short, subtle transitions only; respect reduced-motion preference; avoid countdowns and manufactured scarcity.
- **Typography:** modern sans-serif for navigation and product detail, a high-contrast display face for large editorial headlines; maintain WCAG-friendly text contrast.
- **Brand essence:** a practical discovery marketplace for shoppers and independent sellers; personality: direct, welcoming, dependable.
- **Brand voice:** plain claims with visible conditions. Examples: “Find a better deal, with the details up front.” “Compare the offer before it goes in your basket.”
- **Wordmark/logo:** custom typographic BESTDEALS4U lockup with a compact tag-shaped 4U motif, inspired by the supplied reference but redrawn without copying its broken embedded markup.
- **Signature brand color:** deep teal, paired with warm gold as a supporting accent.

## Project structure
- `client/src/pages/` — public shop, catalog/detail, cart, account, seller and policy routes.
- `client/src/components/` — reusable header, navigation, product cards, filters, cart controls, consent and status UI.
- `client/src/lib/` — typed client helpers and formatters.
- `server/routers.ts` and `server/routers/` — public catalog procedures and authenticated buyer/merchant/admin procedures.
- `server/` — Stripe Checkout creation and raw-body webhook handler only after authorized integration setup.
- `drizzle/schema.ts` and `drizzle/` — relational schema and additive migrations for listings, merchants, orders, referrals, consent/audit and processed events.
- `public/` — route manifest and static assets; no secrets or placeholder analytics IDs.
- Root `Dockerfile` / deployment configuration — managed server build, health path, and port contract from the starter.

## Decisions and blockers to settle before implementation
1. Confirm the legal business name, operating country/jurisdictions, business address and customer-support contact. The supplied contact details conflict with earlier US-local-business claims in the attachment.
2. Confirm the payment account and funds flow for a multi-seller marketplace. No prior AE ProGeoSafety Stripe account was found in accessible project history, and the attached “Stripe” router is entirely mocked. A normal Checkout integration does not by itself implement marketplace seller payouts.
3. Confirm the authoritative catalog, inventory, currency, seller identities, shipping/fulfillment terms, and product permissions. The archive explicitly describes its catalog prices as placeholders.
4. Confirm the referral/promotion rules. Supplied materials conflict: one describes a 15% referrer reward and a 30% new-customer discount for two weeks; another describes a different points/tier/code structure. No reward or winner claims will be published until one complete, reviewed ruleset is selected.
5. Provide actual GA4/Google Ads IDs and decide analytics consent behavior; no IDs are supplied.
6. Confirm whether customers and merchants should sign in with Manus OAuth or another expressly selected identity provider.

## Compliance references used
UK distance-selling guidance requires pre-order trader identity/contact/address and material price, payment, delivery, cancellation and product/digital-content information. UK ICO cookie guidance requires clear information and consent for non-essential storage/access technologies. The Nigeria Data Protection Commission identifies rights and controller/processor responsibilities under NDPA 2023. Applicable obligations depend on the actual business and markets; obtain qualified legal review before launch.

- https://www.gov.uk/online-and-distance-selling-for-businesses
- https://ico.org.uk/for-organisations/direct-marketing-and-privacy-and-electronic-communications/guide-to-pecr/cookies-and-similar-technologies/
- https://ndpc.gov.ng/
