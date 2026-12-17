import Foundation

public enum TaskMilesMeasuredFromEnum: String, Codable, Hashable, CaseIterable, Sendable {
    case firstTask = "first_task"
    case previousTask = "previous_task"
}