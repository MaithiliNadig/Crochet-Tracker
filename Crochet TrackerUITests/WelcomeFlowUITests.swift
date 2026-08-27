import XCTest

final class WelcomeFlowUITests: XCTestCase {
    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    func testWelcomeScreenAppearsAndContinuesToMainApp() {
        let app = XCUIApplication()
        app.launchArguments.append("-resetWelcome")
        app.launch()

        let welcomeScreen = app.otherElements["welcome.screen"]
        XCTAssertTrue(welcomeScreen.waitForExistence(timeout: 3))

        let yarnBall = app.otherElements["welcome.yarnBall"]
        XCTAssertTrue(yarnBall.exists)

        let getStartedButton = app.buttons["welcome.getStarted"]
        XCTAssertTrue(getStartedButton.exists)

        getStartedButton.tap()

        XCTAssertTrue(app.staticTexts["🧶 Cozy Crochet"].waitForExistence(timeout: 3))
    }
}
