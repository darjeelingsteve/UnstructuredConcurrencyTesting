//
//  ContentView.swift
//  UnstructuredConcurrencyTesting
//
//  Created by Stephen Anthony on 17/12/2025.
//

import SwiftUI

@MainActor
struct ContentView: View {
    private let viewModel: ContentViewModel
    private let taskScheduler: any TaskScheduling<Void, Never>
    
    init(randomNumberGenerator: RandomNumberGenerating = RandomNumberGenerator(), taskScheduler: any TaskScheduling<Void, Never> = DefaultTaskScheduler()) {
        viewModel = ContentViewModel(randomNumberGenerator: randomNumberGenerator)
        self.taskScheduler = taskScheduler
    }
    
    var body: some View {
        VStack(spacing: 12) {
            Text("My number is \(viewModel.randomNumber)")
                .accessibilityIdentifier("number_label")
            Button("New Number") {
                taskScheduler.scheduleTask {
                    await viewModel.updateRandomNumber()
                }
            }
            .buttonStyle(.borderedProminent)
            .accessibilityIdentifier("button")
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(uiColor: .systemGroupedBackground))
    }
}

@MainActor
@Observable final class ContentViewModel {
    private(set) var randomNumber = 0
    private let randomNumberGenerator: RandomNumberGenerating
    
    init(randomNumberGenerator: RandomNumberGenerating) {
        self.randomNumberGenerator = randomNumberGenerator
    }
    
    func updateRandomNumber() async {
        let randomNumber = try! await randomNumberGenerator.generateRandomNumber()
        self.randomNumber = randomNumber
    }
}

#Preview {
    ContentView()
}
 
