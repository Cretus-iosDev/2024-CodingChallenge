import SwiftUI

struct RideDetailsView: View {
    private let route = RideRoute.sample

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 24) {
                    header

                    RideMapSnapshotView(route: route)
                        .frame(maxWidth: .infinity)

                    rideSummary

                    HStack(spacing: 12) {
                        actionButton("Receipt", systemImage: "receipt")
                        actionButton("Invoice", systemImage: "doc.text")
                        Spacer(minLength: 0)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)

                    VStack(spacing: 0) {
                        locationRow(
                            symbol: "circle",
                            title: "Beside Santaji Mahavidyalaya, Sneh Nagar",
                            time: "11:10 AM"
                        )

                        locationRow(
                            symbol: "square",
                            title: "Kh. No. 60/2 & 3, Mouza Isasani",
                            time: "11:56 AM"
                        )
                    }

                    Divider().overlay(.white.opacity(0.12))

                    infoRow(symbol: "hand.thumbsup", title: "No tip added")
                    infoRow(symbol: "star", title: "No rating")

                    Text("Help & safety")
                        .font(.system(size: 30, weight: .bold))
                        .padding(.top, 4)

                    Button {} label: {
                        HStack(alignment: .center, spacing: 16) {
                            Image(systemName: "key")
                                .font(.title2)
                                .frame(width: 30)

                            VStack(alignment: .leading, spacing: 5) {
                                Text("Find lost item")
                                    .font(.title3.weight(.semibold))
                                Text("We can help you get in touch with your driver")
                                    .font(.subheadline)
                                    .foregroundStyle(.white.opacity(0.7))
                                    .multilineTextAlignment(.leading)
                                    .fixedSize(horizontal: false, vertical: true)
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)

                            Image(systemName: "chevron.right")
                                .foregroundStyle(.white.opacity(0.5))
                        }
                        .foregroundStyle(.white)
                        .padding(.vertical, 14)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                }
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 20)
                .padding(.top, 12)
                .padding(.bottom, 32)
            }
            .frame(maxWidth: .infinity)
        }
        .preferredColorScheme(.dark)
    }

    private var header: some View {
        HStack {
            Button {} label: {
                Image(systemName: "xmark")
                    .font(.title2)
                    .foregroundStyle(.white)
                    .frame(width: 36, height: 40, alignment: .leading)
            }

            Spacer()

            Text("Ride Details")
                .font(.title2.weight(.bold))
                .lineLimit(1)

            Spacer()

            // Balances the close button so the title stays centered.
            Color.clear
                .frame(width: 36, height: 40)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 4)
    }

    private var rideSummary: some View {
        HStack(alignment: .top, spacing: 12) {
            VStack(alignment: .leading, spacing: 9) {
                Text("Uber Go ride")
                    .font(.system(size: 34, weight: .bold))
                    .minimumScaleFactor(0.8)
                    .lineLimit(1)

                Text("with ATISH")
                    .font(.system(size: 30, weight: .bold))
                    .minimumScaleFactor(0.8)
                    .lineLimit(1)

                Text("Sep 27 11:08 AM")
                    .font(.title3.weight(.semibold))
                    .padding(.top, 8)

                Text("₹267.36")
                    .font(.title2.weight(.bold))
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            Image(systemName: "person.crop.circle")
                .font(.system(size: 68, weight: .light))
                .foregroundStyle(.white.opacity(0.9))
                .frame(width: 68, height: 76)
                .padding(.top, 2)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func actionButton(
        _ title: String,
        systemImage: String
    ) -> some View {
        Button {} label: {
            Label(title, systemImage: systemImage)
                .font(.headline)
                .foregroundStyle(.white)
                .lineLimit(1)
                .padding(.horizontal, 18)
                .padding(.vertical, 17)
                .background(.white.opacity(0.12), in: Capsule())
        }
        .buttonStyle(.plain)
        .fixedSize(horizontal: true, vertical: false)
    }

    private func locationRow(
        symbol: String,
        title: String,
        time: String
    ) -> some View {
        HStack(alignment: .center, spacing: 12) {
            Image(systemName: symbol)
                .font(.system(size: 14, weight: .bold))
                .frame(width: 20)

            Text(title)
                .font(.headline)
                .lineLimit(2)
                .fixedSize(horizontal: false, vertical: true)
                .frame(maxWidth: .infinity, alignment: .leading)

            Text(time)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(.white.opacity(0.65))
                .lineLimit(1)
                .fixedSize(horizontal: true, vertical: false)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.vertical, 20)
    }

    private func infoRow(
        symbol: String,
        title: String
    ) -> some View {
        HStack(spacing: 18) {
            Image(systemName: symbol)
                .font(.system(size: 27))
                .frame(width: 40)

            Text(title)
                .font(.title3.weight(.semibold))

            Spacer(minLength: 0)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.vertical, 18)
        .overlay(alignment: .bottom) {
            Divider().overlay(.white.opacity(0.12))
        }
    }
}

#Preview {
    RideDetailsView()
}
