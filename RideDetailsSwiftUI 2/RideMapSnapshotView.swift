import SwiftUI

struct RideMapSnapshotView: View {
    let route: RideRoute

    @State private var mapImage: UIImage?
    @State private var errorMessage: String?

    var body: some View {
        GeometryReader { geometry in
            ZStack {
                Color(red: 0.16, green: 0.18, blue: 0.22)

                if let mapImage {
                    Image(uiImage: mapImage)
                        .resizable()
                        .scaledToFill()
                        // Constrain the image to the available screen width.
                        .frame(width: geometry.size.width, height: geometry.size.height)
                        .clipped()
                } else if let errorMessage {
                    Text(errorMessage)
                        .font(.caption)
                        .foregroundStyle(.white.opacity(0.8))
                        .padding()
                } else {
                    ProgressView()
                        .tint(.white)
                }
            }
            .frame(width: geometry.size.width, height: geometry.size.height)
            .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
            .task(id: "\(Int(geometry.size.width))-\(route.routeCoordinates.count)") {
                do {
                    let imageSize = CGSize(
                        width: max(geometry.size.width, 1),
                        height: max(geometry.size.height, 1)
                    )
                    mapImage = try await MapSnapshotService.generate(
                        route: route,
                        size: imageSize
                    )
                } catch {
                    errorMessage = "Unable to load map preview."
                    print("Map snapshot error: \(error)")
                }
            }
        }
        .frame(maxWidth: .infinity)
        .frame(height: 255)
        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
    }
}
