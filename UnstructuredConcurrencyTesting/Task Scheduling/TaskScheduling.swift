//
//  TaskScheduling.swift
//  UnstructuredConcurrencyTesting
//
//  Created by Stephen Anthony on 17/12/2025.
//

import Foundation

/// The protocol to conform to for types that provide task scheduling behaviour.
/// This is primarily intended to abstract away use of the `Task {}` API in to a
/// "task scheduler" API such that it may be stubbed out to allow for
/// deterministic task execution during unit testing.
protocol TaskScheduling<Success, Failure>: Sendable {
    associatedtype Success = any Sendable
    associatedtype Failure = any Error
    associatedtype ScheduledTaskType: ScheduledTask<Success, Failure>
    
    /// Runs the given nonthrowing operation asynchronously as part of a new
    /// _unstructured_ top-level task.
    /// - Parameters:
    ///   - name: Human readable name of the task.
    ///   - priority:  The priority of the operation task.
    ///   - operation: The operation to perform.
    /// - Returns: A reference to the task.
    @discardableResult func scheduleTask(withName name: String?, priority: TaskPriority?, operation: sending @escaping @isolated(any) () async -> Success) -> ScheduledTaskType
}

extension TaskScheduling {
    @discardableResult func scheduleTask(operation: sending @escaping @isolated(any) () async -> Success) -> ScheduledTaskType {
        self.scheduleTask(withName: nil, priority: .userInitiated, operation: operation)
    }
}
