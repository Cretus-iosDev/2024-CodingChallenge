import CoreLocation

struct RideRoute {
    let pickup: CLLocationCoordinate2D
    let destination: CLLocationCoordinate2D
    let routeCoordinates: [CLLocationCoordinate2D]
}

extension RideRoute {
    /// Sample route around Nagpur for preview/demo purposes.
    static let sample = RideRoute(
        pickup: CLLocationCoordinate2D(latitude: 21.1458, longitude: 79.0882),
        destination: CLLocationCoordinate2D(latitude: 21.0800, longitude: 79.0500),
        routeCoordinates: [
            CLLocationCoordinate2D(latitude: 21.1458, longitude: 79.0882),
            CLLocationCoordinate2D(latitude: 21.1430, longitude: 79.0830),
            CLLocationCoordinate2D(latitude: 21.1370, longitude: 79.0780),
            CLLocationCoordinate2D(latitude: 21.1300, longitude: 79.0730),
            CLLocationCoordinate2D(latitude: 21.1230, longitude: 79.0670),
            CLLocationCoordinate2D(latitude: 21.1160, longitude: 79.0610),
            CLLocationCoordinate2D(latitude: 21.1080, longitude: 79.0570),
            CLLocationCoordinate2D(latitude: 21.1000, longitude: 79.0540),
            CLLocationCoordinate2D(latitude: 21.0900, longitude: 79.0520),
            CLLocationCoordinate2D(latitude: 21.0800, longitude: 79.0500)
        ]
    )
}
