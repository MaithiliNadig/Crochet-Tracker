import XCTest
@testable import Crochet_Tracker

final class WelcomeAnimationTests: XCTestCase {
    func testAnimationStartsOffscreenAndRotated() {
        let values = YarnAnimationMetrics.values(for: .start, reduceMotion: false)

        XCTAssertLessThan(values.xOffset, 0)
        XCTAssertLessThan(values.rotationDegrees, 0)
        XCTAssertLessThan(values.scale, 1)
    }

    func testRollingPhaseMovesYarnIntoFinalHorizontalPosition() {
        let values = YarnAnimationMetrics.values(for: .rolling, reduceMotion: false)

        XCTAssertEqual(values.xOffset, 0)
        XCTAssertEqual(values.rotationDegrees, 0)
        XCTAssertGreaterThan(values.scale, 1)
    }

    func testSettledPhaseEndsAtNormalScaleAndPosition() {
        let values = YarnAnimationMetrics.values(for: .settled, reduceMotion: false)

        XCTAssertEqual(values.xOffset, 0)
        XCTAssertEqual(values.rotationDegrees, 0)
        XCTAssertEqual(values.scale, 1)
    }

    func testReduceMotionRemovesRollingMovement() {
        for phase in [YarnAnimationPhase.start, .rolling, .settled] {
            let values = YarnAnimationMetrics.values(for: phase, reduceMotion: true)

            XCTAssertEqual(values.xOffset, 0)
            XCTAssertEqual(values.rotationDegrees, 0)
            XCTAssertEqual(values.scale, 1)
        }
    }
}
