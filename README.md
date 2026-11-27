# BESTDEALS4U online store (Node + Express + SQLite + Stripe)

## Run locally
    cp .env.example .env && npm install && npm start     # http://localhost:3000

## Settings (.env)
- `BASE_URL` your https address; `NODE_ENV=production` online; `JWT_SECRET` a long random string; `DB_FILE` a path on persistent storage.
- `ADMIN_EMAIL` + `ADMIN_SETUP_CODE`: in production the admin account can only be created by registering with `ADMIN_EMAIL` and entering the setup code. Nobody else can claim it.
- `STRIPE_SECRET_KEY` and `STRIPE_WEBHOOK_SECRET`: without them checkout runs in demo mode (orders recorded, no payment taken). `CURRENCY` sets the currency (SEPA and bank transfer need `eur`).
- `CONTACT_*`, `SOCIAL_*`, `GA4_ID`, `ADS_ID`, `ADS_CONVERSION_LABEL`: see `.env.example`. Empty values are hidden or disabled.

## Stripe
1. Dashboard > Settings > Payment methods: enable the methods you want (cards, PayPal, SEPA, bank transfer). Stripe shows each customer the ones that fit.
2. Developers > Webhooks > add `https://YOUR-DOMAIN/api/webhook` for `checkout.session.completed`, `checkout.session.async_payment_succeeded`, `checkout.session.async_payment_failed`, `checkout.session.expired`; copy the signing secret to `STRIPE_WEBHOOK_SECRET`.
3. Orders become "paid" (and affiliate referrals count) only when Stripe confirms.

## Affiliates and codes
- Promoters are in `catalog.js` (name and code). In the admin dashboard, Affiliates tab, enter each promoter's registered email: when they sign in with it they see their private "My promo code" page.
- A promoter code gives a new, signed-in customer 10% off a first order, never on the promoter's own account. Site codes (FRIDAY20, WELCOME10, BUNDLE15, SAVE5) are in `catalog.js`. One code per order.
- Prices and was-prices live in `catalog.js` for first setup; afterwards edit them in the dashboard.

## Admin
Sign in and open `/admin`: stats, orders, customers (export and erase), products, affiliates, activity log.

## Google, SEO, social
- GA4 and Ads tags load only after cookie consent; purchase events fire for paid Stripe orders only.
- Google Business Profile must be created manually at business.google.com; put its Maps link in `CONTACT_MAPS_URL`.
- Create each social account, then paste its URL into `SOCIAL_*`. Handle limits: X 15, TikTok 24, Instagram and YouTube 30, Telegram 32 characters.

## Before taking real orders
Publish your own privacy policy, terms, refund and shipping policies; set real prices; add email verification before relying on "first order" checks.

## Referral and rewards program
- Every account gets a referral code and link (`/?ref=CODE`), shown on the My rewards page.
- A referral counts when the invited person signs up and verifies their account. With `SMTP_URL` set, verification is by emailed link; without it, an account verifies after its first paid order.
- Tiers (in `catalog.js`): 3 referrals = Regular User 30%, 5 = VIP User 40%, 10 = Premium User 50%, on every order; the highest tier is kept.
- New customers get 10% off their first order. Only one discount applies per order (the highest); welcome and tier discounts never combine. Promoter and site codes compete in the same way.
- 1 referral = 1 point = `POINT_VALUE_CENTS` (default 1000). Points are applied after the discount, in whole points. Set `ORDER_POINTS_SPEND_CENTS` to also earn points from orders (0 = off).
- Every 3 referrals = 1 free delivery credit, valid `FREE_DELIVERY_DAYS` days. Delivery only has a price when `SHIPPING_FEE_CENTS` is above 0. Points and free delivery cannot be combined unless `COMBINE_POINTS_AND_FREE_DELIVERY=true`.
- Points and credits are used up only when the order completes. Self-referral is blocked.
