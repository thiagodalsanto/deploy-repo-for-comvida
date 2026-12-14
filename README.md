# ComVida — deploy repo (Cloudflare Workers)

This repository holds two copies of the ComVida Flutter web app, a landing page,
and a small Cloudflare Worker. GitHub Actions builds both apps and publishes them
to Cloudflare on every push to `main`.

After the setup below, the site is published on **your own domain**:

- Landing page: `https://your-domain.com/`
- Adapted app: `https://your-domain.com/adapted/`
- Standard app: `https://your-domain.com/standard/`

Everything in this pipeline runs on free plans. See [Cost](#6-cost-it-is-all-free).

---

## 1. What is in the repository

| Path | Content |
| --- | --- |
| `adapted/bable2_tracking_app-develop/` | Flutter app, adapted version (accessibility changes) |
| `standard/bable2_tracking_app-develop/` | Flutter app, standard version |
| `deploy/landing/index.html` | Landing page served at the domain root |
| `deploy/worker.js` | Cloudflare Worker: SPA fallback and `www` redirect |
| `wrangler.toml` | Worker name, routes, and static asset folder |
| `.github/workflows/deploy-cloudflare.yml` | The deploy pipeline |

The Worker serves the files in `deploy_assets/`. The workflow fills that folder
with the two Flutter builds. Do not commit `deploy_assets/`; it is build output.

---

## 2. How the deploy works

The workflow file is `.github/workflows/deploy-cloudflare.yml`.

### When it runs

- On a push to `main` that changes `adapted/**`, `standard/**`, `deploy/**`,
  `wrangler.toml`, or the workflow file itself.
- Manually: **Actions → Deploy ComVida web to Cloudflare Workers → Run workflow**.

Two runs never overlap. `concurrency` keeps one run at a time.

### Steps, in order

1. **Checkout** — reads the repository.
2. **Check required secrets** — stops with a clear error if
   `CLOUDFLARE_API_TOKEN` or `CLOUDFLARE_ACCOUNT_ID` is empty.
3. **Setup Flutter** — installs the stable Flutter channel, with a build cache.
4. **Build adapted app** — `flutter pub get`, `dart run build_runner build`,
   `flutter build web --release --base-href /adapted/ -t lib/main_production.dart`.
5. **Build standard app** — the same commands with `--base-href /standard/`.
6. **Stage deploy assets** — copies both `build/web` folders into
   `deploy_assets/adapted/` and `deploy_assets/standard/`, copies the landing page
   to `deploy_assets/index.html`, and puts the PostHog project token in the two
   built `index.html` files (from the `POSTHOG_PROJECT_TOKEN` secret).
7. **Deploy** — `cloudflare/wrangler-action` runs `wrangler deploy` with your API
   token and account ID. Wrangler uploads `deploy_assets/` as static assets and
   creates the Worker named in `wrangler.toml` (or updates it if it exists).

Each run takes about 5 to 10 minutes, mostly Flutter build time.

### What the Worker does

- Sends `www.<your-domain>` to `<your-domain>` with a `308` redirect. The
  hostname comes from the request, so no domain is fixed in the code.
- Serves files from the static assets binding.
- When a URL has no file (for example `/adapted/login` after a page refresh), it
  returns `index.html` from the same folder, so the Flutter router (Beamer) can
  show the page. This is the usual "SPA fallback".

---

## 3. What to configure in Cloudflare (one time)

Do these steps once, before the first deploy.

1. **Create a Cloudflare account** — https://dash.cloudflare.com/sign-up (free).
2. **Add your domain as a zone.** In the dashboard choose *Add a site*, type your
   domain, and pick the Free plan. Then change the domain's nameservers at your
   registrar to the two nameservers Cloudflare shows you. Wait until the zone says
   *Active*. Without an active zone, Worker routes do not work.
3. **Create a proxied DNS record for the hostname you will use.** A Worker route
   needs an existing DNS record on that hostname, set to proxied (orange cloud).
   For an apex domain, add an `A` record with `192.0.2.1` (a reserved, unused
   address) and keep the proxy on. The Worker answers the requests; the address
   is never used.
4. **Get your Account ID.** It is in the dashboard URL, or on the Workers overview
   page, right side. It is a 32-character hex string.
5. **Create an API token.** Go to *My Profile → API Tokens → Create Token* and use
   a custom token with these permissions:

   | Type | Permission |
   | --- | --- |
   | Account | Workers Scripts: Edit |
   | Zone | Workers Routes: Edit |
   | Zone | Zone: Read |

   Limit *Account resources* to your account and *Zone resources* to your zone.
   Copy the token once. You cannot see it again.

6. **Do not create the Worker by hand.** The first workflow run creates it.

After the first successful run, check `https://<your-domain>/`,
`/adapted/` and `/standard/`.

### If you do not have a domain

Keep `workers_dev = true` and leave the `routes` block commented out in
`wrangler.toml`. The Worker is then published at
`https://<worker-name>.<your-subdomain>.workers.dev`, which is free and needs no
domain. You can still test both apps at `/adapted/` and `/standard/` on that URL.
The `www` redirect does nothing in this case.

---

## 4. What to configure in your copy of this repository

After you fork or copy the repo, change these files:

1. **`wrangler.toml`**
   - `name = "comvida-web"` — the Worker name. Use your own name if `comvida-web`
     is taken in your account.
   - Uncomment the `routes` block and replace `example.com` with your domain, in
     both `pattern` and `zone_name`. Keep the `www` entries if you want the
     redirect. Leave the block commented out if you use the `workers.dev` URL.
   - Keep `[assets] directory = "./deploy_assets"`. The workflow writes there.

2. **Add the repository secrets** — see the next section. Without the two
   Cloudflare secrets the workflow stops at step 2.

3. **Check Actions is enabled** — *Settings → Actions → General → Allow all
   actions*. Forked repositories start with workflows disabled; enable them.

4. **Push to `main`, or run the workflow manually.** Then check the run log and
   the public URLs.

Optional, but needed for a working app:

- The apps call a fixed API server, set in
  `standard|adapted/bable2_tracking_app-develop/lib/main_production.dart`. The
  browser needs that server to allow your new origin through CORS. If you use
  your own API, change the two URLs in both `main_production.dart` files.
- For mobile builds of the app, put your PostHog token in
  `android/app/src/main/AndroidManifest.xml` (`com.posthog.posthog.PROJECT_TOKEN`)
  and `ios/Runner/Info.plist`. Both files have the `__POSTHOG_PROJECT_TOKEN__`
  placeholder. The web deploy does not use these files.

---

## 5. Repository secrets

Add them in your copy: *Settings → Secrets and variables → Actions → New
repository secret*. Use the exact names below.

| Secret | Required | Value | Used for |
| --- | --- | --- | --- |
| `CLOUDFLARE_API_TOKEN` | Yes | The API token from step 5 above | `wrangler deploy` |
| `CLOUDFLARE_ACCOUNT_ID` | Yes | Your Cloudflare Account ID | `wrangler deploy` |
| `POSTHOG_PROJECT_TOKEN` | No | Your PostHog project API key (`phc_...`) | Analytics in both web apps |

Notes:

- `POSTHOG_PROJECT_TOKEN` is optional. Without it, the build still works and
  PostHog stays off. The app does not fail.
- The workflow passes the token to Dart as
  `--dart-define=POSTHOG_PROJECT_TOKEN` and writes it into the built
  `index.html` in place of `__POSTHOG_PROJECT_TOKEN__`.
- Never put a token in a source file, in `wrangler.toml`, or in a commit. The
  workflow reads the secret at run time only.
- Do not add secrets to `wrangler.toml` either. To use Worker environment
  variables, use `wrangler secret put` or the dashboard.

### The PostHog key is a public key, not a private key

The PostHog project key (`phc_...`) is made to run inside client apps: it is
visible in the browser JavaScript and in the mobile app. Anyone can read it. It
can only send events, not read your project data. It is still kept in a secret
here, for two reasons:

1. Each copy or fork can use its own PostHog project.
2. You can rotate the key without editing code.

Earlier versions of this repo had the key hardcoded in `web/index.html`,
`lib/bootstrap.dart`, `AndroidManifest.xml` and `Info.plist`. If you copied the
repo before this change, rotate the key in PostHog (*Project settings → Project
API key*), then save the new value as `POSTHOG_PROJECT_TOKEN`.

A PostHog personal API key (`phx_...`) is different and must stay private. There
is none in this repository.

---

## 6. Cost: it is all free

| Service | Plan used | What you get |
| --- | --- | --- |
| Cloudflare Workers | Free ($0) | 100,000 Worker requests per day, and requests to static assets are free and unlimited. Up to 20,000 asset files per version, 25 MiB each. |
| Cloudflare zone / DNS / certificates | Free ($0) | DNS, proxy, and TLS certificates are free on the Free plan. |
| GitHub Actions | Free ($0) | Unlimited minutes for public repositories. Private repositories get 2,000 minutes per month on the Free plan; one run here takes about 5–10 minutes. |
| Flutter SDK and packages | Free ($0) | Open source. |
| PostHog | Free tier ($0) | A monthly free event allowance, enough for a test environment. Check the current numbers on the PostHog pricing page. |

The only thing that is not free is the domain name itself, which you buy from a
registrar. Without a domain, use the `workers.dev` URL (`workers_dev = true`) and
the whole deploy costs $0.

Limits to know: the Worker script itself has a 100,000 request per day allowance
on the Free plan. The Worker here only runs for missing files and the `www`
redirect, so normal page views use the free static asset path.

---

## 7. Run and build locally

```sh
cd adapted/bable2_tracking_app-develop   # or standard/...
flutter pub get
flutter run -d chrome -t lib/main_production.dart
```

Build the web output the same way the workflow does:

```sh
flutter build web --release --base-href /adapted/ -t lib/main_production.dart \
  --dart-define=POSTHOG_PROJECT_TOKEN=phc_your_own_key
```

Local builds without `--dart-define` keep `__POSTHOG_PROJECT_TOKEN__` and do not
send analytics. That is expected.

To deploy from your machine (needs `CLOUDFLARE_API_TOKEN` and
`CLOUDFLARE_ACCOUNT_ID` in your environment):

```sh
npx wrangler deploy
```

The CI pipeline is the normal path. Manual deploy is only for debugging.

---

## 8. Problems and fixes

| Symptom | Cause | Fix |
| --- | --- | --- |
| Run stops at "Check required secrets" | A secret is missing or has a typo in its name | Add `CLOUDFLARE_API_TOKEN` and `CLOUDFLARE_ACCOUNT_ID` in *Settings → Secrets and variables → Actions* |
| `Authentication error` from wrangler | Token lacks a permission, or is for another account | Recreate the token with the three permissions in section 3 |
| `Could not find zone` or route error | Zone not active, or `zone_name` does not match your domain | Make the zone active and fix `wrangler.toml` |
| 404 when you refresh a deep link | Assets or `deploy_assets/` are missing | Check the *Stage deploy assets* log; the Worker needs `index.html` in each folder |
| `www` does not redirect | No route for `www.<your-domain>` | Add the `www` entries to `routes` in `wrangler.toml` |
| Error 1027 | More than 100,000 Worker requests in one day | Wait for the UTC reset, or upgrade the plan |
| PostHog shows no data | Secret missing, or you use a different PostHog host | Add `POSTHOG_PROJECT_TOKEN`; the host is `https://eu.i.posthog.com` in `bootstrap.dart` |
