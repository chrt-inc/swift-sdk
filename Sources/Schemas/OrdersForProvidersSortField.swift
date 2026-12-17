import Foundation

public enum OrdersForProvidersSortField: String, Codable, Hashable, CaseIterable, Sendable {
    case draftStartedAtTimestamp = "draft_started_at_timestamp"
    case stagedAtTimestamp = "staged_at_timestamp"
    case inProgressAtTimestamp = "in_progress_at_timestamp"
    case completedAtTimestamp = "completed_at_timestamp"
    case lastDeliveryTaskCompletedAtTimestamp = "last_delivery_task_completed_at_timestamp"
    case cancelledAtTimestamp = "cancelled_at_timestamp"
    case exceptionAtTimestamp = "exception_at_timestamp"
}