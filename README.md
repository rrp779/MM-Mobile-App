# MM Mobile App (Shopify Flutter Starter)

This is a starter Flutter application that connects to a Shopify store and lists products.

## Setup

1. Install Flutter and your preferred IDE.
2. Copy the environment file and add your Shopify API credentials:

```bash
cp .env.example .env
```

3. Run the app:

```bash
flutter pub get
flutter run
```

## Notes

- The app fetches products from the Shopify Admin REST API.
- Use your store's `.myshopify.com` domain for `SHOPIFY_STORE_DOMAIN`.
- Create an Admin API access token with `read_products` scope.
