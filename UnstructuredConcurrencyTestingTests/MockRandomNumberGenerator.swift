//
//  MockRandomNumberGenerator.swift
//  UnstructuredConcurrencyTesting
//
//  Created by Stephen Anthony on 17/12/2025.
//

import Foundation
@testable import UnstructuredConcurrencyTesting

final class MockRandomNumberGenerator: RandomNumberGenerating, @unchecked Sendable {
    var randomNumberToReturn = 1
    private(set) var generateRandomNumberCalled = false
    
    func generateRandomNumber() async throws -> Int {
        generateRandomNumberCalled = true
        return randomNumberToReturn
    }
}
