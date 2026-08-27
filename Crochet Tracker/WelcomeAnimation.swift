import SwiftUI


// MARK: - Welcome Animation

struct WelcomeAnimation: View {

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var phase: YarnAnimationPhase = .start

    var body: some View {

        GeometryReader { geometry in

            let metrics = YarnAnimationMetrics.values(
                for: phase,
                containerWidth: geometry.size.width,
                reduceMotion: reduceMotion
            )

            YarnBallView(
                rotationDegrees: metrics.rotationDegrees
            )
            .frame(
                maxWidth: .infinity,
                maxHeight: .infinity
            )
            .offset(x: metrics.xOffset)
            .scaleEffect(metrics.scale)
        }
        .frame(height: 240)
        .task {
            await animateYarn()
        }
    }

    @MainActor
    private func animateYarn() async {

        if reduceMotion {
            phase = .settled
            return
        }

        // Let the yarn appear before it begins rolling.
        try? await Task.sleep(
            nanoseconds: 250_000_000
        )

        // Roll across the screen.
        withAnimation(
            .easeInOut(duration: 3.0)
        ) {
            phase = .rolling
        }

        // Wait for the rolling animation to finish.
        try? await Task.sleep(
            nanoseconds: 3_000_000_000
        )

        // Gently settle into the center.
        withAnimation(
            .spring(
                response: 0.6,
                dampingFraction: 0.68
            )
        ) {
            phase = .settled
        }
    }
}


// MARK: - Animation Phase

enum YarnAnimationPhase: Equatable {

    case start
    case rolling
    case settled
}


// MARK: - Animation Metrics

struct YarnAnimationMetrics: Equatable {

    let xOffset: CGFloat
    let rotationDegrees: Double
    let scale: CGFloat

    static func values(
        for phase: YarnAnimationPhase,
        containerWidth: CGFloat,
        reduceMotion: Bool
    ) -> YarnAnimationMetrics {

        if reduceMotion {

            return YarnAnimationMetrics(
                xOffset: 0,
                rotationDegrees: 0,
                scale: 1
            )
        }

        switch phase {

        case .start:

            return YarnAnimationMetrics(
                xOffset: -(containerWidth / 2),
                rotationDegrees: -720,
                scale: 0.96
            )

        case .rolling:

            return YarnAnimationMetrics(
                xOffset: 28,
                rotationDegrees: 720,
                scale: 1.04
            )

        case .settled:

            return YarnAnimationMetrics(
                xOffset: 0,
                rotationDegrees: 720,
                scale: 1
            )
        }
    }
}


// MARK: - Yarn Ball

struct YarnBallView: View {

    let rotationDegrees: Double

    var body: some View {

        ZStack {

            // Yarn tail
            YarnTailShape()
                .stroke(
                    Color(
                        red: 0.67,
                        green: 0.29,
                        blue: 0.11
                    ),
                    style: StrokeStyle(
                        lineWidth: 7,
                        lineCap: .round,
                        lineJoin: .round
                    )
                )
                .frame(
                    width: 215,
                    height: 175
                )
                .offset(
                    x: -28,
                    y: 30
                )

            // Yarn ball itself
            yarnBallCore
                .rotationEffect(
                    .degrees(rotationDegrees)
                )
                .shadow(
                    color: Color.black.opacity(0.14),
                    radius: 16,
                    x: 0,
                    y: 10
                )
        }
        .frame(
            width: 230,
            height: 195
        )
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Rolling ball of yarn")
        .accessibilityIdentifier("welcome.yarnBall")
    }


    // MARK: Yarn Ball Core

    private var yarnBallCore: some View {

        ZStack {

            Circle()
                .fill(
                    RadialGradient(
                        colors: [

                            Color(
                                red: 0.98,
                                green: 0.63,
                                blue: 0.27
                            ),

                            Color(
                                red: 0.84,
                                green: 0.38,
                                blue: 0.13
                            ),

                            Color(
                                red: 0.44,
                                green: 0.21,
                                blue: 0.10
                            )
                        ],
                        center: .topLeading,
                        startRadius: 10,
                        endRadius: 125
                    )
                )


            // MARK: Light fluffy strands

            ZStack {

                ForEach(
                    0..<8,
                    id: \.self
                ) { style in

                    YarnStrandShape(
                        style: style
                    )
                    .stroke(
                        Color(
                            red: 1.0,
                            green: 0.82,
                            blue: 0.57
                        )
                        .opacity(0.62),
                        style: StrokeStyle(
                            lineWidth: 4.2,
                            lineCap: .round
                        )
                    )
                }
            }
            .padding(8)
            .clipShape(Circle())


            // MARK: Darker depth strands

            ZStack {

                ForEach(
                    8..<12,
                    id: \.self
                ) { style in

                    YarnStrandShape(
                        style: style
                    )
                    .stroke(
                        Color(
                            red: 0.48,
                            green: 0.20,
                            blue: 0.09
                        )
                        .opacity(0.42),
                        style: StrokeStyle(
                            lineWidth: 3.2,
                            lineCap: .round
                        )
                    )
                }
            }
            .padding(9)
            .clipShape(Circle())


            // Soft highlight

            Circle()
                .fill(
                    Color.white.opacity(0.13)
                )
                .frame(
                    width: 54,
                    height: 34
                )
                .blur(radius: 5)
                .offset(
                    x: -38,
                    y: -48
                )
        }
        .frame(
            width: 172,
            height: 172
        )
        .overlay(

            Circle()
                .stroke(
                    Color.white.opacity(0.20),
                    lineWidth: 1.5
                )
        )
    }
}


// MARK: - Yarn Tail

struct YarnTailShape: Shape {

    func path(in rect: CGRect) -> Path {

        var path = Path()

        path.move(
            to: CGPoint(
                x: rect.width * 0.58,
                y: rect.height * 0.42
            )
        )

        path.addCurve(
            to: CGPoint(
                x: rect.width * 0.06,
                y: rect.height * 0.82
            ),
            control1: CGPoint(
                x: rect.width * 0.42,
                y: rect.height * 0.52
            ),
            control2: CGPoint(
                x: rect.width * 0.26,
                y: rect.height * 0.68
            )
        )

        path.addCurve(
            to: CGPoint(
                x: rect.width * 0.31,
                y: rect.height * 0.94
            ),
            control1: CGPoint(
                x: rect.width * 0.01,
                y: rect.height * 0.94
            ),
            control2: CGPoint(
                x: rect.width * 0.16,
                y: rect.height * 0.99
            )
        )

        return path
    }
}


// MARK: - Yarn Strands

struct YarnStrandShape: Shape {

    let style: Int

    func path(in rect: CGRect) -> Path {

        let w = rect.width
        let h = rect.height

        var path = Path()

        switch style {

        case 0:

            path.move(
                to: CGPoint(
                    x: 0.05 * w,
                    y: 0.36 * h
                )
            )

            path.addCurve(
                to: CGPoint(
                    x: 0.95 * w,
                    y: 0.55 * h
                ),
                control1: CGPoint(
                    x: 0.30 * w,
                    y: 0.05 * h
                ),
                control2: CGPoint(
                    x: 0.68 * w,
                    y: 0.88 * h
                )
            )


        case 1:

            path.move(
                to: CGPoint(
                    x: 0.08 * w,
                    y: 0.58 * h
                )
            )

            path.addCurve(
                to: CGPoint(
                    x: 0.90 * w,
                    y: 0.30 * h
                ),
                control1: CGPoint(
                    x: 0.29 * w,
                    y: 0.92 * h
                ),
                control2: CGPoint(
                    x: 0.70 * w,
                    y: 0.03 * h
                )
            )


        case 2:

            path.move(
                to: CGPoint(
                    x: 0.22 * w,
                    y: 0.03 * h
                )
            )

            path.addCurve(
                to: CGPoint(
                    x: 0.66 * w,
                    y: 0.97 * h
                ),
                control1: CGPoint(
                    x: 0.60 * w,
                    y: 0.24 * h
                ),
                control2: CGPoint(
                    x: 0.26 * w,
                    y: 0.75 * h
                )
            )


        case 3:

            path.move(
                to: CGPoint(
                    x: 0.48 * w,
                    y: 0.01 * h
                )
            )

            path.addCurve(
                to: CGPoint(
                    x: 0.30 * w,
                    y: 0.98 * h
                ),
                control1: CGPoint(
                    x: 0.13 * w,
                    y: 0.25 * h
                ),
                control2: CGPoint(
                    x: 0.70 * w,
                    y: 0.72 * h
                )
            )


        case 4:

            path.move(
                to: CGPoint(
                    x: 0.01 * w,
                    y: 0.72 * h
                )
            )

            path.addCurve(
                to: CGPoint(
                    x: 0.99 * w,
                    y: 0.68 * h
                ),
                control1: CGPoint(
                    x: 0.26 * w,
                    y: 0.41 * h
                ),
                control2: CGPoint(
                    x: 0.75 * w,
                    y: 0.96 * h
                )
            )


        case 5:

            path.move(
                to: CGPoint(
                    x: 0.12 * w,
                    y: 0.22 * h
                )
            )

            path.addCurve(
                to: CGPoint(
                    x: 0.86 * w,
                    y: 0.82 * h
                ),
                control1: CGPoint(
                    x: 0.54 * w,
                    y: 0.42 * h
                ),
                control2: CGPoint(
                    x: 0.44 * w,
                    y: 0.72 * h
                )
            )


        case 6:

            path.move(
                to: CGPoint(
                    x: 0.75 * w,
                    y: 0.05 * h
                )
            )

            path.addCurve(
                to: CGPoint(
                    x: 0.18 * w,
                    y: 0.88 * h
                ),
                control1: CGPoint(
                    x: 0.95 * w,
                    y: 0.40 * h
                ),
                control2: CGPoint(
                    x: 0.05 * w,
                    y: 0.48 * h
                )
            )


        case 7:

            path.move(
                to: CGPoint(
                    x: 0.02 * w,
                    y: 0.46 * h
                )
            )

            path.addCurve(
                to: CGPoint(
                    x: 0.97 * w,
                    y: 0.42 * h
                ),
                control1: CGPoint(
                    x: 0.33 * w,
                    y: 0.70 * h
                ),
                control2: CGPoint(
                    x: 0.64 * w,
                    y: 0.14 * h
                )
            )


        case 8:

            path.move(
                to: CGPoint(
                    x: 0.18 * w,
                    y: 0.12 * h
                )
            )

            path.addCurve(
                to: CGPoint(
                    x: 0.82 * w,
                    y: 0.90 * h
                ),
                control1: CGPoint(
                    x: 0.80 * w,
                    y: 0.18 * h
                ),
                control2: CGPoint(
                    x: 0.20 * w,
                    y: 0.80 * h
                )
            )


        case 9:

            path.move(
                to: CGPoint(
                    x: 0.06 * w,
                    y: 0.50 * h
                )
            )

            path.addCurve(
                to: CGPoint(
                    x: 0.94 * w,
                    y: 0.52 * h
                ),
                control1: CGPoint(
                    x: 0.28 * w,
                    y: 0.18 * h
                ),
                control2: CGPoint(
                    x: 0.74 * w,
                    y: 0.83 * h
                )
            )


        case 10:

            path.move(
                to: CGPoint(
                    x: 0.40 * w,
                    y: 0.02 * h
                )
            )

            path.addCurve(
                to: CGPoint(
                    x: 0.54 * w,
                    y: 0.98 * h
                ),
                control1: CGPoint(
                    x: 0.78 * w,
                    y: 0.28 * h
                ),
                control2: CGPoint(
                    x: 0.18 * w,
                    y: 0.69 * h
                )
            )


        default:

            path.move(
                to: CGPoint(
                    x: 0.12 * w,
                    y: 0.78 * h
                )
            )

            path.addCurve(
                to: CGPoint(
                    x: 0.88 * w,
                    y: 0.18 * h
                ),
                control1: CGPoint(
                    x: 0.44 * w,
                    y: 0.96 * h
                ),
                control2: CGPoint(
                    x: 0.56 * w,
                    y: 0.02 * h
                )
            )
        }

        return path
    }
}


// MARK: - Preview

#Preview {

    ZStack {

        Color(
            red: 0.995,
            green: 0.985,
            blue: 0.975
        )
        .ignoresSafeArea()

        WelcomeAnimation()
    }
}
