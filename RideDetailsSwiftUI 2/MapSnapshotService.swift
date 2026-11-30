import MapKit
import UIKit

enum MapSnapshotError: Error {
    case emptyRoute
}

final class MapSnapshotService {
    static func generate(
        route: RideRoute,
        size: CGSize
    ) async throws -> UIImage {
        let coordinates = route.routeCoordinates
        guard !coordinates.isEmpty else {
            throw MapSnapshotError.emptyRoute
        }

        let latitudes = coordinates.map(\.latitude)
        let longitudes = coordinates.map(\.longitude)

        guard
            let minLat = latitudes.min(),
            let maxLat = latitudes.max(),
            let minLon = longitudes.min(),
            let maxLon = longitudes.max()
        else {
            throw MapSnapshotError.emptyRoute
        }

        let center = CLLocationCoordinate2D(
            latitude: (minLat + maxLat) / 2,
            longitude: (minLon + maxLon) / 2
        )

        let latitudeDelta = max((maxLat - minLat) * 1.5, 0.015)
        let longitudeDelta = max((maxLon - minLon) * 1.5, 0.015)

        let options = MKMapSnapshotter.Options()
        options.region = MKCoordinateRegion(
            center: center,
            span: MKCoordinateSpan(
                latitudeDelta: latitudeDelta,
                longitudeDelta: longitudeDelta
            )
        )
        options.size = size
        options.scale = UIScreen.main.scale
        options.mapType = .standard
        options.pointOfInterestFilter = .includingAll
        options.traitCollection = UITraitCollection(userInterfaceStyle: .dark)

        let snapshot = try await MKMapSnapshotter(options: options).start()
        let renderer = UIGraphicsImageRenderer(size: size)

        return renderer.image { rendererContext in
            snapshot.image.draw(in: CGRect(origin: .zero, size: size))

            let points = coordinates.map { snapshot.point(for: $0) }
            guard let firstPoint = points.first else { return }

            let path = UIBezierPath()
            path.move(to: firstPoint)
            points.dropFirst().forEach { path.addLine(to: $0) }

            UIColor.white.setStroke()
            path.lineWidth = 3
            path.lineCapStyle = .round
            path.lineJoinStyle = .round
            path.stroke()

            // Pickup: circular marker.
            UIColor.white.setFill()
            let pickupRect = CGRect(
                x: firstPoint.x - 4,
                y: firstPoint.y - 4,
                width: 8,
                height: 8
            )
            rendererContext.cgContext.fillEllipse(in: pickupRect)

            // Destination: small square marker.
            if let lastPoint = points.last {
                let destinationRect = CGRect(
                    x: lastPoint.x - 4,
                    y: lastPoint.y - 4,
                    width: 8,
                    height: 8
                )
                rendererContext.cgContext.fill(destinationRect)
            }
        }
    }
}
