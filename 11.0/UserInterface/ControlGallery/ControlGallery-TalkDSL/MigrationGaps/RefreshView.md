# Migration gap — RefreshView

- **Status:** Resolved
- **Category:** `Other`
- **Summary:** MAUI RefreshView pull-to-refresh + FlexLayout color cards (50 items, add 50 on refresh).

## Implemented Smalltalk

```smalltalk
"See Shared/ControlGallery.st — RefreshViewDemoPageApp:
  makeItems:startingAt: / refreshItemCard: / WrapStack grid;
  RefreshView isRefreshing:/onRefresh:;
  #refresh → Cmd delay: 2000 → #refreshDone adds 50 items."
^ model
```

## Host / emitter notes

- Live `BuildRefreshView`: spinner while refreshing; pull/wheel at top fires `onRefresh:`.
- No “Refresh items” button — MAUI is pull-only.
- Catalog: `BundledResolvedGaps/RefreshView.md`; remigrate: `RefreshViewDemo`.
