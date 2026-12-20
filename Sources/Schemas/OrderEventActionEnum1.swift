import Foundation

/// Canonical vocabulary for shipping order-event and notification actions.
public enum OrderEventActionEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case shippingOrderDraftStarted
    case shippingOrderStaged
    case shippingOrderInProgress
    case shippingOrderCompleted
    case shippingOrderCancelled
    case shippingOrderException
    case shippingOrderUpdated
    case shippingOrderDeleted
    case shippingTaskGroupAdded
    case shippingTaskGroupStaged
    case shippingTaskGroupProviderAssigned
    case shippingTaskGroupDriverAssigned
    case shippingTaskGroupDriverUnassigned
    case shippingTaskGroupInProgress
    case shippingTaskGroupCompleted
    case shippingTaskGroupSkipped
    case shippingTaskGroupCancelled
    case shippingTaskGroupException
    case shippingTaskGroupMessage
    case shippingTaskGroupFileAdded
    case shippingTaskGroupFileDeleted
    case shippingTaskGroupTasksOrderingUpdated
    case shippingTaskGroupFlightInfoUpdated
    case shippingTaskGroupVehicleTypeUpdated
    case shippingTaskGroupTrackingSharingUpdated
    case shippingTaskGroupOrderingUpdated
    case shippingTaskGroupDeleted
    case shippingTaskAdded
    case shippingTaskStaged
    case shippingTaskAttempted
    case shippingTaskCompleted
    case shippingTaskSkipped
    case shippingTaskCancelled
    case shippingTaskException
    case shippingTaskWaitTimeStarted
    case shippingTaskWaitTimeEnded
    case shippingTaskWaitTimeValidated
    case shippingTaskTaskArtifactCompleted
    case shippingTaskExecutorOrgNoteAdded
    case shippingTaskUpdated
    case shippingTaskDeleted
    case shippingCargoAdded
    case shippingCargoStaged
    case shippingCargoInTransit
    case shippingCargoDelivered
    case shippingCargoSkipped
    case shippingCargoCancelled
    case shippingCargoException
    case shippingCargoDeviceLinked
    case shippingCargoDeviceUnlinked
    case shippingCargoAssociated
    case shippingCargoUnassociated
    case shippingCargoUpdated
    case shippingCargoTrackingSharingUpdated
    case shippingCargoDeleted
    case shippingCargoOnFlightAirWaybillCreated
    case shippingCargoOnFlightAirWaybillUpdated
    case shippingCargoOnFlightAirWaybillDeleted
    case shippingCargoOnFlightAirWaybillSent
    case shippingCargoOnFlightAirWaybillAirlineResponded
    case shippingCargoOnFlightAirWaybillMarkedAccepted
    case shippingCargoOnFlightHouseAirWaybillCreated
    case shippingCargoOnFlightHouseAirWaybillUpdated
    case shippingCargoOnFlightHouseAirWaybillDeleted
    case shippingCargoOnFlightBookingDraftStarted
    case shippingCargoOnFlightBookingSearched
    case shippingCargoOnFlightBookingRequested
    case shippingCargoOnFlightBookingConfirmed
    case shippingCargoOnFlightBookingRejected
    case shippingCargoOnFlightBookingFailed
    case shippingCargoOnFlightBookingCancellationRequested
    case shippingCargoOnFlightBookingCancelled
    case shippingCargoOnFlightBookingUpdated
    case shippingCargoOnFlightBookingDeleted
    case shippingTaskArtifactAdded
    case shippingTaskArtifactCompleted
    case shippingTaskArtifactUpdated
    case shippingTaskArtifactFileAdded
    case shippingTaskArtifactFileDeleted
    case shippingTaskArtifactDeleted
    case shippingAccountAssociated
    case shippingAccountRemoved
    case shippingContactAssociated
    case shippingContactRemoved
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.shippingOrderDraftStarted, .shippingOrderStaged, .shippingOrderInProgress, .shippingOrderCompleted, .shippingOrderCancelled, .shippingOrderException, .shippingOrderUpdated, .shippingOrderDeleted, .shippingTaskGroupAdded, .shippingTaskGroupStaged, .shippingTaskGroupProviderAssigned, .shippingTaskGroupDriverAssigned, .shippingTaskGroupDriverUnassigned, .shippingTaskGroupInProgress, .shippingTaskGroupCompleted, .shippingTaskGroupSkipped, .shippingTaskGroupCancelled, .shippingTaskGroupException, .shippingTaskGroupMessage, .shippingTaskGroupFileAdded, .shippingTaskGroupFileDeleted, .shippingTaskGroupTasksOrderingUpdated, .shippingTaskGroupFlightInfoUpdated, .shippingTaskGroupVehicleTypeUpdated, .shippingTaskGroupTrackingSharingUpdated, .shippingTaskGroupOrderingUpdated, .shippingTaskGroupDeleted, .shippingTaskAdded, .shippingTaskStaged, .shippingTaskAttempted, .shippingTaskCompleted, .shippingTaskSkipped, .shippingTaskCancelled, .shippingTaskException, .shippingTaskWaitTimeStarted, .shippingTaskWaitTimeEnded, .shippingTaskWaitTimeValidated, .shippingTaskTaskArtifactCompleted, .shippingTaskExecutorOrgNoteAdded, .shippingTaskUpdated, .shippingTaskDeleted, .shippingCargoAdded, .shippingCargoStaged, .shippingCargoInTransit, .shippingCargoDelivered, .shippingCargoSkipped, .shippingCargoCancelled, .shippingCargoException, .shippingCargoDeviceLinked, .shippingCargoDeviceUnlinked, .shippingCargoAssociated, .shippingCargoUnassociated, .shippingCargoUpdated, .shippingCargoTrackingSharingUpdated, .shippingCargoDeleted, .shippingCargoOnFlightAirWaybillCreated, .shippingCargoOnFlightAirWaybillUpdated, .shippingCargoOnFlightAirWaybillDeleted, .shippingCargoOnFlightAirWaybillSent, .shippingCargoOnFlightAirWaybillAirlineResponded, .shippingCargoOnFlightAirWaybillMarkedAccepted, .shippingCargoOnFlightHouseAirWaybillCreated, .shippingCargoOnFlightHouseAirWaybillUpdated, .shippingCargoOnFlightHouseAirWaybillDeleted, .shippingCargoOnFlightBookingDraftStarted, .shippingCargoOnFlightBookingSearched, .shippingCargoOnFlightBookingRequested, .shippingCargoOnFlightBookingConfirmed, .shippingCargoOnFlightBookingRejected, .shippingCargoOnFlightBookingFailed, .shippingCargoOnFlightBookingCancellationRequested, .shippingCargoOnFlightBookingCancelled, .shippingCargoOnFlightBookingUpdated, .shippingCargoOnFlightBookingDeleted, .shippingTaskArtifactAdded, .shippingTaskArtifactCompleted, .shippingTaskArtifactUpdated, .shippingTaskArtifactFileAdded, .shippingTaskArtifactFileDeleted, .shippingTaskArtifactDeleted, .shippingAccountAssociated, .shippingAccountRemoved, .shippingContactAssociated, .shippingContactRemoved]

    public init(rawValue: String) {
        switch rawValue {
        case "shipping.order.draft_started": self = .shippingOrderDraftStarted
        case "shipping.order.staged": self = .shippingOrderStaged
        case "shipping.order.in_progress": self = .shippingOrderInProgress
        case "shipping.order.completed": self = .shippingOrderCompleted
        case "shipping.order.cancelled": self = .shippingOrderCancelled
        case "shipping.order.exception": self = .shippingOrderException
        case "shipping.order.updated": self = .shippingOrderUpdated
        case "shipping.order.deleted": self = .shippingOrderDeleted
        case "shipping.task_group.added": self = .shippingTaskGroupAdded
        case "shipping.task_group.staged": self = .shippingTaskGroupStaged
        case "shipping.task_group.provider_assigned": self = .shippingTaskGroupProviderAssigned
        case "shipping.task_group.driver_assigned": self = .shippingTaskGroupDriverAssigned
        case "shipping.task_group.driver_unassigned": self = .shippingTaskGroupDriverUnassigned
        case "shipping.task_group.in_progress": self = .shippingTaskGroupInProgress
        case "shipping.task_group.completed": self = .shippingTaskGroupCompleted
        case "shipping.task_group.skipped": self = .shippingTaskGroupSkipped
        case "shipping.task_group.cancelled": self = .shippingTaskGroupCancelled
        case "shipping.task_group.exception": self = .shippingTaskGroupException
        case "shipping.task_group.message": self = .shippingTaskGroupMessage
        case "shipping.task_group.file_added": self = .shippingTaskGroupFileAdded
        case "shipping.task_group.file_deleted": self = .shippingTaskGroupFileDeleted
        case "shipping.task_group.tasks_ordering_updated": self = .shippingTaskGroupTasksOrderingUpdated
        case "shipping.task_group.flight_info_updated": self = .shippingTaskGroupFlightInfoUpdated
        case "shipping.task_group.vehicle_type_updated": self = .shippingTaskGroupVehicleTypeUpdated
        case "shipping.task_group.tracking_sharing_updated": self = .shippingTaskGroupTrackingSharingUpdated
        case "shipping.task_group.ordering_updated": self = .shippingTaskGroupOrderingUpdated
        case "shipping.task_group.deleted": self = .shippingTaskGroupDeleted
        case "shipping.task.added": self = .shippingTaskAdded
        case "shipping.task.staged": self = .shippingTaskStaged
        case "shipping.task.attempted": self = .shippingTaskAttempted
        case "shipping.task.completed": self = .shippingTaskCompleted
        case "shipping.task.skipped": self = .shippingTaskSkipped
        case "shipping.task.cancelled": self = .shippingTaskCancelled
        case "shipping.task.exception": self = .shippingTaskException
        case "shipping.task.wait_time_started": self = .shippingTaskWaitTimeStarted
        case "shipping.task.wait_time_ended": self = .shippingTaskWaitTimeEnded
        case "shipping.task.wait_time_validated": self = .shippingTaskWaitTimeValidated
        case "shipping.task.task_artifact_completed": self = .shippingTaskTaskArtifactCompleted
        case "shipping.task.executor_org_note_added": self = .shippingTaskExecutorOrgNoteAdded
        case "shipping.task.updated": self = .shippingTaskUpdated
        case "shipping.task.deleted": self = .shippingTaskDeleted
        case "shipping.cargo.added": self = .shippingCargoAdded
        case "shipping.cargo.staged": self = .shippingCargoStaged
        case "shipping.cargo.in_transit": self = .shippingCargoInTransit
        case "shipping.cargo.delivered": self = .shippingCargoDelivered
        case "shipping.cargo.skipped": self = .shippingCargoSkipped
        case "shipping.cargo.cancelled": self = .shippingCargoCancelled
        case "shipping.cargo.exception": self = .shippingCargoException
        case "shipping.cargo.device_linked": self = .shippingCargoDeviceLinked
        case "shipping.cargo.device_unlinked": self = .shippingCargoDeviceUnlinked
        case "shipping.cargo.associated": self = .shippingCargoAssociated
        case "shipping.cargo.unassociated": self = .shippingCargoUnassociated
        case "shipping.cargo.updated": self = .shippingCargoUpdated
        case "shipping.cargo.tracking_sharing_updated": self = .shippingCargoTrackingSharingUpdated
        case "shipping.cargo.deleted": self = .shippingCargoDeleted
        case "shipping.cargo_on_flight_air_waybill.created": self = .shippingCargoOnFlightAirWaybillCreated
        case "shipping.cargo_on_flight_air_waybill.updated": self = .shippingCargoOnFlightAirWaybillUpdated
        case "shipping.cargo_on_flight_air_waybill.deleted": self = .shippingCargoOnFlightAirWaybillDeleted
        case "shipping.cargo_on_flight_air_waybill.sent": self = .shippingCargoOnFlightAirWaybillSent
        case "shipping.cargo_on_flight_air_waybill.airline_responded": self = .shippingCargoOnFlightAirWaybillAirlineResponded
        case "shipping.cargo_on_flight_air_waybill.marked_accepted": self = .shippingCargoOnFlightAirWaybillMarkedAccepted
        case "shipping.cargo_on_flight_house_air_waybill.created": self = .shippingCargoOnFlightHouseAirWaybillCreated
        case "shipping.cargo_on_flight_house_air_waybill.updated": self = .shippingCargoOnFlightHouseAirWaybillUpdated
        case "shipping.cargo_on_flight_house_air_waybill.deleted": self = .shippingCargoOnFlightHouseAirWaybillDeleted
        case "shipping.cargo_on_flight_booking.draft_started": self = .shippingCargoOnFlightBookingDraftStarted
        case "shipping.cargo_on_flight_booking.searched": self = .shippingCargoOnFlightBookingSearched
        case "shipping.cargo_on_flight_booking.requested": self = .shippingCargoOnFlightBookingRequested
        case "shipping.cargo_on_flight_booking.confirmed": self = .shippingCargoOnFlightBookingConfirmed
        case "shipping.cargo_on_flight_booking.rejected": self = .shippingCargoOnFlightBookingRejected
        case "shipping.cargo_on_flight_booking.failed": self = .shippingCargoOnFlightBookingFailed
        case "shipping.cargo_on_flight_booking.cancellation_requested": self = .shippingCargoOnFlightBookingCancellationRequested
        case "shipping.cargo_on_flight_booking.cancelled": self = .shippingCargoOnFlightBookingCancelled
        case "shipping.cargo_on_flight_booking.updated": self = .shippingCargoOnFlightBookingUpdated
        case "shipping.cargo_on_flight_booking.deleted": self = .shippingCargoOnFlightBookingDeleted
        case "shipping.task_artifact.added": self = .shippingTaskArtifactAdded
        case "shipping.task_artifact.completed": self = .shippingTaskArtifactCompleted
        case "shipping.task_artifact.updated": self = .shippingTaskArtifactUpdated
        case "shipping.task_artifact.file_added": self = .shippingTaskArtifactFileAdded
        case "shipping.task_artifact.file_deleted": self = .shippingTaskArtifactFileDeleted
        case "shipping.task_artifact.deleted": self = .shippingTaskArtifactDeleted
        case "shipping.account.associated": self = .shippingAccountAssociated
        case "shipping.account.removed": self = .shippingAccountRemoved
        case "shipping.contact.associated": self = .shippingContactAssociated
        case "shipping.contact.removed": self = .shippingContactRemoved
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .shippingOrderDraftStarted: return "shipping.order.draft_started"
        case .shippingOrderStaged: return "shipping.order.staged"
        case .shippingOrderInProgress: return "shipping.order.in_progress"
        case .shippingOrderCompleted: return "shipping.order.completed"
        case .shippingOrderCancelled: return "shipping.order.cancelled"
        case .shippingOrderException: return "shipping.order.exception"
        case .shippingOrderUpdated: return "shipping.order.updated"
        case .shippingOrderDeleted: return "shipping.order.deleted"
        case .shippingTaskGroupAdded: return "shipping.task_group.added"
        case .shippingTaskGroupStaged: return "shipping.task_group.staged"
        case .shippingTaskGroupProviderAssigned: return "shipping.task_group.provider_assigned"
        case .shippingTaskGroupDriverAssigned: return "shipping.task_group.driver_assigned"
        case .shippingTaskGroupDriverUnassigned: return "shipping.task_group.driver_unassigned"
        case .shippingTaskGroupInProgress: return "shipping.task_group.in_progress"
        case .shippingTaskGroupCompleted: return "shipping.task_group.completed"
        case .shippingTaskGroupSkipped: return "shipping.task_group.skipped"
        case .shippingTaskGroupCancelled: return "shipping.task_group.cancelled"
        case .shippingTaskGroupException: return "shipping.task_group.exception"
        case .shippingTaskGroupMessage: return "shipping.task_group.message"
        case .shippingTaskGroupFileAdded: return "shipping.task_group.file_added"
        case .shippingTaskGroupFileDeleted: return "shipping.task_group.file_deleted"
        case .shippingTaskGroupTasksOrderingUpdated: return "shipping.task_group.tasks_ordering_updated"
        case .shippingTaskGroupFlightInfoUpdated: return "shipping.task_group.flight_info_updated"
        case .shippingTaskGroupVehicleTypeUpdated: return "shipping.task_group.vehicle_type_updated"
        case .shippingTaskGroupTrackingSharingUpdated: return "shipping.task_group.tracking_sharing_updated"
        case .shippingTaskGroupOrderingUpdated: return "shipping.task_group.ordering_updated"
        case .shippingTaskGroupDeleted: return "shipping.task_group.deleted"
        case .shippingTaskAdded: return "shipping.task.added"
        case .shippingTaskStaged: return "shipping.task.staged"
        case .shippingTaskAttempted: return "shipping.task.attempted"
        case .shippingTaskCompleted: return "shipping.task.completed"
        case .shippingTaskSkipped: return "shipping.task.skipped"
        case .shippingTaskCancelled: return "shipping.task.cancelled"
        case .shippingTaskException: return "shipping.task.exception"
        case .shippingTaskWaitTimeStarted: return "shipping.task.wait_time_started"
        case .shippingTaskWaitTimeEnded: return "shipping.task.wait_time_ended"
        case .shippingTaskWaitTimeValidated: return "shipping.task.wait_time_validated"
        case .shippingTaskTaskArtifactCompleted: return "shipping.task.task_artifact_completed"
        case .shippingTaskExecutorOrgNoteAdded: return "shipping.task.executor_org_note_added"
        case .shippingTaskUpdated: return "shipping.task.updated"
        case .shippingTaskDeleted: return "shipping.task.deleted"
        case .shippingCargoAdded: return "shipping.cargo.added"
        case .shippingCargoStaged: return "shipping.cargo.staged"
        case .shippingCargoInTransit: return "shipping.cargo.in_transit"
        case .shippingCargoDelivered: return "shipping.cargo.delivered"
        case .shippingCargoSkipped: return "shipping.cargo.skipped"
        case .shippingCargoCancelled: return "shipping.cargo.cancelled"
        case .shippingCargoException: return "shipping.cargo.exception"
        case .shippingCargoDeviceLinked: return "shipping.cargo.device_linked"
        case .shippingCargoDeviceUnlinked: return "shipping.cargo.device_unlinked"
        case .shippingCargoAssociated: return "shipping.cargo.associated"
        case .shippingCargoUnassociated: return "shipping.cargo.unassociated"
        case .shippingCargoUpdated: return "shipping.cargo.updated"
        case .shippingCargoTrackingSharingUpdated: return "shipping.cargo.tracking_sharing_updated"
        case .shippingCargoDeleted: return "shipping.cargo.deleted"
        case .shippingCargoOnFlightAirWaybillCreated: return "shipping.cargo_on_flight_air_waybill.created"
        case .shippingCargoOnFlightAirWaybillUpdated: return "shipping.cargo_on_flight_air_waybill.updated"
        case .shippingCargoOnFlightAirWaybillDeleted: return "shipping.cargo_on_flight_air_waybill.deleted"
        case .shippingCargoOnFlightAirWaybillSent: return "shipping.cargo_on_flight_air_waybill.sent"
        case .shippingCargoOnFlightAirWaybillAirlineResponded: return "shipping.cargo_on_flight_air_waybill.airline_responded"
        case .shippingCargoOnFlightAirWaybillMarkedAccepted: return "shipping.cargo_on_flight_air_waybill.marked_accepted"
        case .shippingCargoOnFlightHouseAirWaybillCreated: return "shipping.cargo_on_flight_house_air_waybill.created"
        case .shippingCargoOnFlightHouseAirWaybillUpdated: return "shipping.cargo_on_flight_house_air_waybill.updated"
        case .shippingCargoOnFlightHouseAirWaybillDeleted: return "shipping.cargo_on_flight_house_air_waybill.deleted"
        case .shippingCargoOnFlightBookingDraftStarted: return "shipping.cargo_on_flight_booking.draft_started"
        case .shippingCargoOnFlightBookingSearched: return "shipping.cargo_on_flight_booking.searched"
        case .shippingCargoOnFlightBookingRequested: return "shipping.cargo_on_flight_booking.requested"
        case .shippingCargoOnFlightBookingConfirmed: return "shipping.cargo_on_flight_booking.confirmed"
        case .shippingCargoOnFlightBookingRejected: return "shipping.cargo_on_flight_booking.rejected"
        case .shippingCargoOnFlightBookingFailed: return "shipping.cargo_on_flight_booking.failed"
        case .shippingCargoOnFlightBookingCancellationRequested: return "shipping.cargo_on_flight_booking.cancellation_requested"
        case .shippingCargoOnFlightBookingCancelled: return "shipping.cargo_on_flight_booking.cancelled"
        case .shippingCargoOnFlightBookingUpdated: return "shipping.cargo_on_flight_booking.updated"
        case .shippingCargoOnFlightBookingDeleted: return "shipping.cargo_on_flight_booking.deleted"
        case .shippingTaskArtifactAdded: return "shipping.task_artifact.added"
        case .shippingTaskArtifactCompleted: return "shipping.task_artifact.completed"
        case .shippingTaskArtifactUpdated: return "shipping.task_artifact.updated"
        case .shippingTaskArtifactFileAdded: return "shipping.task_artifact.file_added"
        case .shippingTaskArtifactFileDeleted: return "shipping.task_artifact.file_deleted"
        case .shippingTaskArtifactDeleted: return "shipping.task_artifact.deleted"
        case .shippingAccountAssociated: return "shipping.account.associated"
        case .shippingAccountRemoved: return "shipping.account.removed"
        case .shippingContactAssociated: return "shipping.contact.associated"
        case .shippingContactRemoved: return "shipping.contact.removed"
        case .__unknown(let rawValue): return rawValue
        }
    }

    public init(from decoder: Decoder) throws {
        self.init(rawValue: try decoder.singleValueContainer().decode(String.self))
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode(rawValue)
    }
}