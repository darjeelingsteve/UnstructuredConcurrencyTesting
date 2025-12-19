//
//  RandomNumberGenerator.swift
//  UnstructuredConcurrencyTesting
//
//  Created by Stephen Anthony on 17/12/2025.
//

import Foundation

/// The default implementation of ``RandomNumberGenerating``.
final class RandomNumberGenerator: RandomNumberGenerating {
    func generateRandomNumber() async throws -> Int {
        let data = try await URLSession.shared.data(from: URL(string: "https://www.randomnumberapi.com/api/v1.0/random?min=100&max=1000")!).0
        let numbers = try JSONDecoder().decode([Int].self, from: data)
        return numbers[0]
    }
}

/// The protocol to conform to when providing random number generation
/// capabilities.
protocol RandomNumberGenerating: AnyObject, Sendable {
    
    /// Requests a new random number be generated.
    /// - Returns: The generated random number.
    func generateRandomNumber() async throws -> Int
}
