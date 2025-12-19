//
//  DefaultTaskScheduler.swift
//  UnstructuredConcurrencyTesting
//
//  Created by Stephen Anthony on 17/12/2025.
//

import Foundation

/// The default implementation of ``TaskScheduling``. Uses Foundation's `Task`
/// API to vend scheduled tasks.
final class DefaultTaskScheduler: TaskScheduling {
    typealias Success = Void
    typealias Failure = Never
    typealias ScheduledTaskType = Task<Success, Failure>

    func scheduleTask(withName name: String?, priority: TaskPriority?, operation: sending @escaping @isolated(any) () async -> Void) -> Task<Success, Failure> {
        Task(name: name, priority: priority, operation: operation)
    }
}
