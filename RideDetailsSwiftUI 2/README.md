# Ride Details – SwiftUI Map Snapshot Demo

A small SwiftUI starter project demonstrating an Uber-style ride details screen.

## Features

- Dark-mode ride details interface
- Static map snapshot using Apple's MapKit `MKMapSnapshotter`
- White route polyline drawn over the map snapshot
- Pickup and destination markers
- Reusable SwiftUI components
- Sample route coordinates around Nagpur

## Requirements

- macOS with Xcode 15 or later
- iOS 17 deployment target
- No third-party dependencies or API key required for the sample MapKit snapshot

## Run

1. Open `RideDetailsSwiftUI.xcodeproj` in Xcode.
2. Select an iPhone simulator.
3. Build and run.

The app uses a sample route. Internet access may be needed for MapKit to retrieve map tiles.

## Layout fixes

The map image is constrained to the measured available width using `GeometryReader`, a fixed frame and clipping. The ride summary and location rows now allocate flexible space so labels and timestamps remain inside the screen. The scroll content is explicitly constrained to the available width.

## How the map is created

1. `RideRoute` stores pickup, destination and route coordinates.
2. `MapSnapshotService` calculates a region that fits the route.
3. `MKMapSnapshotter` renders the base map as an image.
4. `UIBezierPath` draws the route on top of the snapshot.
5. `RideMapSnapshotView` displays the resulting `UIImage`.

## Use a real route

Replace `RideRoute.sample` with coordinates returned by your backend or a routing provider. The route polyline must contain the road-following coordinates returned by the directions service; connecting only pickup and destination creates a straight line.

## Project structure

```text
RideDetailsSwiftUI/
├── RideDetailsSwiftUIApp.swift
├── Models/
│   └── RideRoute.swift
├── Services/
│   └── MapSnapshotService.swift
└── Views/
    ├── RideDetailsView.swift
    └── RideMapSnapshotView.swift
```

## Notes

This is a starter/demo implementation, not an Uber clone. Receipt, invoice, close and help actions are UI placeholders. Map styling is controlled by MapKit and will not exactly match Uber's proprietary map style.


## Console messages

Messages such as `Failed to locate resource named default.csv` and PointerUI service warnings can originate from iOS Simulator or system frameworks. They are separate from the horizontal layout bug and are not fixed by changing SwiftUI view sizing. Check whether they reproduce on a physical device before treating them as app errors.
