//
//  ContentViewTests.swift
//  UnstructuredConcurrencyTestingTests
//
//  Created by Stephen Anthony on 17/12/2025.
//

import Testing
import ViewInspector
@testable import UnstructuredConcurrencyTesting

@Suite
@MainActor
final class ContentViewTests {
    private var contentView: ContentView!
    private var immediateTaskScheduler = ImmediateTaskScheduler()
    private let mockRandomNumberGenerator = MockRandomNumberGenerator()
    
    @Test("It shows the correct default message")
    func numberLabel() throws {
        givenAContentView()
        #expect(try contentView.numberLabel.string() == "My number is 0")
    }
    
    @Test("It requests and displays the new number when the button is tapped")
    func numberLabelUpdate() async throws {
        givenAContentView()
        whenTheRandomNumberGenerator(willReturn: 12)
        await whenTheButtonIsTapped()
        #expect(mockRandomNumberGenerator.generateRandomNumberCalled)
        let labelText = try contentView.numberLabel.string()
        #expect(labelText == "My number is 12")
    }
    
    private func givenAContentView() {
        contentView = ContentView(randomNumberGenerator: mockRandomNumberGenerator,
                                  taskScheduler: immediateTaskScheduler)
    }
    
    private func whenTheRandomNumberGenerator(willReturn number: Int) {
        mockRandomNumberGenerator.randomNumberToReturn = number
    }
    
    private func whenTheButtonIsTapped() async {
        let button = try! contentView.button
        try! button.tap()
        await immediateTaskScheduler.runAllScheduledTasks()
    }
}

private extension ContentView {
    var numberLabel: InspectableView<ViewType.Text> {
        get throws {
            try inspect().find(viewWithAccessibilityIdentifier: "number_label").text()
        }
    }
    
    var button: InspectableView<ViewType.Button> {
        get throws {
            try inspect().find(viewWithAccessibilityIdentifier: "button").button()
        }
    }
}
