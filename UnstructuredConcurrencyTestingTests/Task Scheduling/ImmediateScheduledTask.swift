//
//  ImmediateScheduledTask.swift
//  UnstructuredConcurrencyTesting
//
//  Created by Stephen Anthony on 17/12/2025.
//

import Foundation
@testable import UnstructuredConcurrencyTesting

final class ImmediateScheduledTask: ScheduledTask {
    typealias Success = Void
    typealias Failure = Never

    let name: String?
    let priority: TaskPriority?
    let operation: () async -> any Sendable

    init(name: String?, priority: TaskPriority?, operation: sending @escaping @isolated(any) () async -> Void) {
        self.name = name
        self.priority = priority
        self.operation = operation
    }
}
