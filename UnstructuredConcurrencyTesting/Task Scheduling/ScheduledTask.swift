//
//  ScheduledTask.swift
//  UnstructuredConcurrencyTesting
//
//  Created by Stephen Anthony on 17/12/2025.
//

import Foundation

/// The protocol to conform to for types that provide scheduled task behaviour.
/// This is primarily intended to abstract away use of the `Task {}` API such
/// that it may be stubbed out to allow for deterministic task execution during
/// unit testing.
protocol ScheduledTask<Success, Failure> {
    associatedtype Success = any Sendable
    associatedtype Failure = any Error

    @discardableResult init(name: String?, priority: TaskPriority?, operation: sending @escaping @isolated(any) () async -> Success)
}

extension Task: ScheduledTask where Failure == Never {}
