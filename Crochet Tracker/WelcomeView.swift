import SwiftUI

struct WelcomeView: View {

    let onGetStarted: () -> Void

    var body: some View {

        ZStack {

            // Warm cream background
            Color(
                red: 0.995,
                green: 0.985,
                blue: 0.975
            )
            .ignoresSafeArea()

            ScrollView {

                VStack(spacing: 24) {

                    Spacer(minLength: 26)


                    // MARK: - Yarn Animation

                    WelcomeAnimation()
                        .frame(maxWidth: .infinity)
                        .frame(height: 240)


                    // MARK: - Title

                    VStack(spacing: 8) {

                        Text("🧶 Cozy Crochet")
                            .font(
                                .system(
                                    size: 34,
                                    weight: .bold,
                                    design: .rounded
                                )
                            )
                            .foregroundStyle(
                                Color(
                                    red: 0.29,
                                    green: 0.22,
                                    blue: 0.18
                                )
                            )

                        Text(
                            "Your cozy place to discover your next crochet project."
                        )
                        .font(.body)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 18)
                    }


                    // MARK: - Features

                    VStack(spacing: 12) {

                        WelcomeFeatureRow(
                            icon: "square.grid.2x2.fill",
                            title: "Browse projects",
                            detail: "Explore crochet tutorials in a visual project grid."
                        )

                        WelcomeFeatureRow(
                            icon: "line.3.horizontal.decrease.circle.fill",
                            title: "Filter your way",
                            detail: "Narrow projects by difficulty and category."
                        )

                        WelcomeFeatureRow(
                            icon: "play.rectangle.fill",
                            title: "Watch tutorials",
                            detail: "Open the original YouTube tutorial when you are ready to start."
                        )

                        WelcomeFeatureRow(
                            icon: "doc.text.image.fill",
                            title: "See project details",
                            detail: "View the thumbnail, difficulty, and description before choosing a project."
                        )
                    }
                    .padding(.horizontal)


                    // MARK: - Get Started Button

                    Button(
                        action: onGetStarted
                    ) {

                        HStack(spacing: 8) {

                            Text("Get Started")

                            Image(
                                systemName: "arrow.right"
                            )
                        }
                        .font(.headline)
                        .foregroundStyle(
                            Color(
                                red: 0.24,
                                green: 0.16,
                                blue: 0.11
                            )
                        )
                        .frame(
                            maxWidth: .infinity
                        )
                        .padding(
                            .vertical,
                            16
                        )
                        .background(

                            LinearGradient(
                                colors: [

                                    Color(
                                        red: 0.94,
                                        green: 0.68,
                                        blue: 0.43
                                    ),

                                    Color(
                                        red: 0.84,
                                        green: 0.50,
                                        blue: 0.27
                                    )
                                ],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .clipShape(
                            Capsule()
                        )
                        .shadow(
                            color: Color.black.opacity(0.08),
                            radius: 8,
                            x: 0,
                            y: 5
                        )
                    }
                    .buttonStyle(.plain)
                    .accessibilityIdentifier(
                        "welcome.getStarted"
                    )
                    .padding(
                        .horizontal,
                        24
                    )

                    Spacer(
                        minLength: 30
                    )
                }
            }
        }
        .accessibilityIdentifier(
            "welcome.screen"
        )
    }
}


// MARK: - Feature Row

private struct WelcomeFeatureRow: View {

    let icon: String
    let title: String
    let detail: String

    var body: some View {

        HStack(
            alignment: .top,
            spacing: 14
        ) {

            Image(
                systemName: icon
            )
            .font(.title3)
            .foregroundStyle(
                Color(
                    red: 0.72,
                    green: 0.33,
                    blue: 0.15
                )
            )
            .frame(
                width: 34,
                height: 34
            )
            .background(
                Color.orange.opacity(0.12)
            )
            .clipShape(
                Circle()
            )


            VStack(
                alignment: .leading,
                spacing: 4
            ) {

                Text(title)
                    .font(.headline)
                    .foregroundStyle(
                        Color(
                            red: 0.29,
                            green: 0.22,
                            blue: 0.18
                        )
                    )

                Text(detail)
                    .font(.subheadline)
                    .foregroundStyle(
                        .secondary
                    )
                    .fixedSize(
                        horizontal: false,
                        vertical: true
                    )
            }


            Spacer(
                minLength: 0
            )
        }
        .padding(16)
        .background(
            Color.white.opacity(0.78)
        )
        .clipShape(
            RoundedRectangle(
                cornerRadius: 20,
                style: .continuous
            )
        )
        .overlay(

            RoundedRectangle(
                cornerRadius: 20,
                style: .continuous
            )
            .stroke(
                Color.white.opacity(0.9),
                lineWidth: 1
            )
        )
        .shadow(
            color: Color.black.opacity(0.035),
            radius: 8,
            x: 0,
            y: 4
        )
    }
}


// MARK: - Preview

#Preview {

    WelcomeView(
        onGetStarted: {}
    )
}
