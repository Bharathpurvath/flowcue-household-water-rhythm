# FlowCue — Home Water Rhythm

FlowCue is an offline-first household water journal. It records when a home supply starts and stops, finds a rough pattern from those records, and estimates how long the manually reported tank reserve may last.

It is designed around household observations, not a citywide schedule feed. FlowCue does not connect to a utility, detect tap flow, read a tank sensor, or guarantee when a supply will arrive.

## Features

- One-tap start and stop logging for a supply.
- Add past runs with local start/end time and a pressure observation.
- Median timing estimate after at least three supply starts.
- Seven-day chart of recorded flow duration.
- Editable household size, tank capacity, reserve level and estimated use.
- Local browser storage and JSON export/import.
- Clearly marked sample dashboard.
- Responsive layout, keyboard focus styling, reduced-motion support and offline shell.

## Run

Open index.html in a browser. For offline installation, serve the folder from localhost or publish with GitHub Pages. There is no build step.

## Data and estimates

By default, records stay in this browser's local storage. No account is required, and FlowCue has no analytics or tracking. Optional Supabase login and private cloud sync can be enabled with the setup below. Export a backup before clearing browser data or switching browsers.

The timing estimate is the median gap between logged start times. The reserve estimate divides the entered tank volume by household size multiplied by the user's estimate of daily litres per person. These are planning aids based on entered values, not measurements or a municipal forecast.

## Portfolio project

A responsive local-first utility exploring how a household's own observations can make an unpredictable daily service easier to plan around.

## Optional email login and cloud sync

FlowCue keeps working without an account. By default, records stay in the current browser. To enable email sign-in and sync a household between devices, connect a Supabase project:

1. Create a Supabase project and open its SQL Editor.
2. Run the SQL in `supabase/schema.sql`. The table uses row-level security so a signed-in user can read or update only that user's household row.
3. In Supabase Authentication settings, enable email/password sign-in. Set the site URL to `https://bharathpurvath.github.io/flowcue-household-water-rhythm/` and allow that same URL as a redirect URL for email confirmation and password reset.
4. Copy the Supabase Project URL and its public publishable key (use a legacy anon key only if that is what the project provides) into `supabase-config.js` as `FLOWCUE_SUPABASE_URL` and `FLOWCUE_SUPABASE_KEY`.
5. Publish the updated files. The account button will then offer sign in and account creation. Email confirmation may be required, depending on the Supabase Auth setting.

The project URL and publishable/anon key are designed to be used by a browser app. Never put a Supabase `service_role` or secret key in this repository. Cloud changes sync after a short pause when the browser is online; the local copy remains available if sync is unavailable. When a browser and cloud account both contain different household data, FlowCue asks which copy to keep.

This integration uses the Supabase JavaScript client loaded from its official CDN distribution. It stores one household state per signed-in account. Passwords are handled by Supabase Auth and are never written into FlowCue storage.

