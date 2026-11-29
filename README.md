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

Records stay in this browser's local storage. There is no account, analytics, tracking, API or backend. Export a backup before clearing browser data or switching browsers.

The timing estimate is the median gap between logged start times. The reserve estimate divides the entered tank volume by household size multiplied by the user's estimate of daily litres per person. These are planning aids based on entered values, not measurements or a municipal forecast.

## Portfolio project

A responsive local-first utility exploring how a household's own observations can make an unpredictable daily service easier to plan around.
