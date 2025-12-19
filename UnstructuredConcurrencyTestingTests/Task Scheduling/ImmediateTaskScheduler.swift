//
//  ImmediateTaskScheduler.swift
//  UnstructuredConcurrencyTesting
//
//  Created by Stephen Anthony on 17/12/2025.
//

import Foundation
@testable import UnstructuredConcurrencyTesting

/// The implementation of `TaskScheduling` to be used when running unit tests in
/// order to run unstructured concurrency operations in a deterministic manner.
final class ImmediateTaskScheduler: TaskScheduling, @unchecked Sendable {
    typealias ScheduledTaskType = ImmediateScheduledTask
    private var scheduledTasks: [ImmediateScheduledTask] = []

    func scheduleTask(withName name: String?, priority: TaskPriority?, operation: sending @escaping @isolated(any) () async -> Void) -> ImmediateScheduledTask {
        let task = ImmediateScheduledTask(name: name, priority: priority, operation: operation)
        scheduledTasks.append(task)
        return task
    }

    /// Executes all of the tasks created in response to calls to
    /// ``scheduleTask(withPriority:operation:)`` on the receiver.
    func runAllScheduledTasks() async {
        let scheduledTasksCopy = scheduledTasks
        scheduledTasks = []
        for task in scheduledTasksCopy {
            await _ = task.operation()
        }
    }
}
