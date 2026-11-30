import XCTest

final class FieldSeasonTests: XCTestCase {
    let app = XCUIApplication()
    func shot(_ name:String) {
        let a = XCTAttachment(screenshot:app.screenshot())
        a.name=name; a.lifetime = .keepAlways; add(a)
    }
    func testCampaignDailyAndBadges() {
        continueAfterFailure=false
        app.launchArguments=["-AppleLanguages","(en-GB)","-AppleLocale","en_GB"]
        app.launch()
        shot("StripeCensus-Menu")
        app.buttons["continue"].tap()
        shot("StripeCensus-Playing")
        app.buttons["print-0"].tap()
        XCTAssertFalse(app.buttons["print-0"].isEnabled)
        app.terminate(); app.launch()
        app.buttons["continue"].tap()
        XCTAssertFalse(app.buttons["print-0"].isEnabled)
        app.buttons["print-2"].tap()
        XCTAssertTrue(app.staticTexts["Match recorded"].exists)
        app.buttons["Replay"].tap(); app.buttons["print-2"].tap()
        XCTAssertTrue(app.staticTexts["First-attempt match"].exists)
        shot("StripeCensus-Match")
        app.navigationBars.buttons.element(boundBy:0).tap()
        app.buttons["awards"].tap()
        XCTAssertTrue(app.staticTexts["1 / 18"].exists)
        shot("StripeCensus-Badges")
        app.navigationBars.buttons.element(boundBy:0).tap()
        app.buttons["daily"].tap()
        XCTAssertTrue(app.staticTexts["Identify on your first attempt for the daily badge."].exists)
        app.navigationBars.buttons.element(boundBy:0).tap()
        app.buttons["chapter-4"].tap()
        app.buttons.containing(.staticText,identifier:"Survey 73").firstMatch.tap()
        XCTAssertFalse(app.buttons["print-0"].exists)
        app.buttons["Cover field print"].tap()
        XCTAssertTrue(app.buttons["print-3"].exists)
        if app.frame.width > 700 {
            XCUIDevice.shared.orientation = .landscapeLeft
            let landscape = NSPredicate { _,_ in self.app.frame.width > self.app.frame.height }
            expectation(for:landscape,evaluatedWith:app)
            waitForExpectations(timeout:8)
            shot("StripeCensus-Landscape")
            XCUIDevice.shared.orientation = .portrait
        }
    }
}
