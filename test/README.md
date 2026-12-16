# Test suites

## Unit tests (offline)

```bash
flutter test
```

Model serialization, role checks and other pure Dart tests always run.

## Integration tests (need a live backend)

Some repository/provider tests call `http://localhost:5001/api/v1` and expect
the demo seed data. They are skipped by default so `flutter test` stays green
offline. To run them:

```bash
# 1. start the backend with the seeded demo database
cd ../booking_system_backend
npm run seed
npm run dev

# 2. run all tests including API tests
cd ../booking_system
flutter test --dart-define=INTEGRATION_TESTS=true
```

> `npm run seed` deletes existing demo collections. Never run it against a
> production database — it is blocked when `NODE_ENV=production`.
