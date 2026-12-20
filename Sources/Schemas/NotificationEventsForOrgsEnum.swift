import Foundation

/// All notification events available at the org level.
/// Controlled by Groups that admins configure.
/// Individual users in the group can opt out.
public enum NotificationEventsForOrgsEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case shippingOrderStaged
    case shippingOrderCompleted
    case shippingOrderCancelled
    case shippingTaskGroupProviderAssigned
    case shippingTaskGroupInProgress
    case shippingTaskGroupFileAdded
    case shippingTaskGroupDriverAssigned
    case shippingTaskGroupMessage
    case shippingTaskGroupTasksOrderingUpdated
    case shippingTaskGroupFlightInfoUpdated
    case shippingTaskGroupTrackingSharingUpdated
    case shippingCargoTrackingSharingUpdated
    case shippingAirWaybillBooked
    case shippingAirWaybillFreightOnHand
    case shippingAirWaybillReceivedFromShipper
    case shippingAirWaybillManifested
    case shippingAirWaybillDeparted
    case shippingAirWaybillArrived
    case shippingAirWaybillReceivedFromFlight
    case shippingAirWaybillTransferred
    case shippingAirWaybillTransferManifested
    case shippingAirWaybillConsigneeNotified
    case shippingAirWaybillDocumentsReceived
    case shippingAirWaybillDocumentsDelivered
    case shippingAirWaybillCustomsStatus
    case shippingAirWaybillCustomsCleared
    case shippingAirWaybillDelivered
    case shippingAirWaybillDiscrepancy
    case shippingTaskAdded
    case shippingTaskAttempted
    case shippingTaskCompletedChrtGroundProviderPickup
    case shippingTaskCompletedChrtGroundProviderDeliver
    case shippingTaskCompletedChrtGroundProviderRecoverFromAirline
    case shippingTaskCompletedChrtGroundProviderTenderToAirline
    case shippingTaskCompletedChrtGroundProviderRecoverFromOceanTerminal
    case shippingTaskCompletedChrtGroundProviderTenderToOceanTerminal
    case shippingTaskCompletedChrtGroundProviderConsolidate
    case shippingTaskCompletedChrtGroundProviderHold
    case shippingTaskCompletedChrtGroundProviderOther
    case shippingTaskCompletedCargoOnFlightCargoReceivedByAirline
    case shippingTaskCompletedCargoOnFlightCargoManifested
    case shippingTaskCompletedCargoOnFlightCargoLoadedOntoFlight
    case shippingTaskCompletedCargoOnFlightFlightDeparted
    case shippingTaskCompletedCargoOnFlightFlightArrived
    case shippingTaskCompletedCargoOnFlightCargoOffloadedFromFlight
    case shippingTaskCompletedCargoOnFlightCargoClearedCustoms
    case shippingTaskCompletedCargoOnFlightCargoReadyForRecovery
    case shippingTaskCompletedCargoOnFlightCargoRecovered
    case shippingTaskCompletedCargoOnVesselGatedInFull
    case shippingTaskCompletedCargoOnVesselLoadedOntoVessel
    case shippingTaskCompletedCargoOnVesselVesselDeparted
    case shippingTaskCompletedCargoOnVesselVesselArrived
    case shippingTaskCompletedCargoOnVesselDischargedFromVessel
    case shippingTaskCompletedCargoOnVesselAvailableForPickup
    case shippingTaskCompletedCargoOnVesselGatedOutFull
    case shippingTaskCompletedObcCargoPickedUp
    case shippingTaskCompletedObcCourierThruSecurity
    case shippingTaskCompletedObcCourierBoardedFlight
    case shippingTaskCompletedObcCourierDeboardedFlight
    case shippingTaskCompletedObcCourierClearedCustoms
    case shippingTaskCompletedObcCargoDelivered
    case shippingTaskSkipped
    case shippingTaskDeleted
    case shippingTaskTaskArtifactCompleted
    case shippingTaskExecutorOrgNoteAdded
    case listingListingDriverInvitedToBid
    case listingListingProviderInvitedToBid
    case listingBidThreadActionAdded
    case operationsOrderOperatorAssigned
    case operationsOrderDepartmentAssigned
    case operationsOrderInternalMessagesMessage
    case operationsOrderInternalMessagesFileAdded
    case billingInvoiceApproved
    case trackingSessionGeofenceEntered
    case shippingIntegrationOrderStaged
    case shippingIntegrationOrderInProgress
    case shippingIntegrationOrderCompleted
    case shippingIntegrationOrderException
    case shippingIntegrationOrderCancelled
    case shippingIntegrationOrderArrivedPickup
    case shippingIntegrationOrderPickedUp
    case shippingIntegrationOrderDepartedPickup
    case shippingIntegrationOrderArrivedDelivery
    case shippingIntegrationOrderPodCaptured
    case shippingIntegrationOrderFailedAttempt
    case shippingIntegrationOrderOnHold
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.shippingOrderStaged, .shippingOrderCompleted, .shippingOrderCancelled, .shippingTaskGroupProviderAssigned, .shippingTaskGroupInProgress, .shippingTaskGroupFileAdded, .shippingTaskGroupDriverAssigned, .shippingTaskGroupMessage, .shippingTaskGroupTasksOrderingUpdated, .shippingTaskGroupFlightInfoUpdated, .shippingTaskGroupTrackingSharingUpdated, .shippingCargoTrackingSharingUpdated, .shippingAirWaybillBooked, .shippingAirWaybillFreightOnHand, .shippingAirWaybillReceivedFromShipper, .shippingAirWaybillManifested, .shippingAirWaybillDeparted, .shippingAirWaybillArrived, .shippingAirWaybillReceivedFromFlight, .shippingAirWaybillTransferred, .shippingAirWaybillTransferManifested, .shippingAirWaybillConsigneeNotified, .shippingAirWaybillDocumentsReceived, .shippingAirWaybillDocumentsDelivered, .shippingAirWaybillCustomsStatus, .shippingAirWaybillCustomsCleared, .shippingAirWaybillDelivered, .shippingAirWaybillDiscrepancy, .shippingTaskAdded, .shippingTaskAttempted, .shippingTaskCompletedChrtGroundProviderPickup, .shippingTaskCompletedChrtGroundProviderDeliver, .shippingTaskCompletedChrtGroundProviderRecoverFromAirline, .shippingTaskCompletedChrtGroundProviderTenderToAirline, .shippingTaskCompletedChrtGroundProviderRecoverFromOceanTerminal, .shippingTaskCompletedChrtGroundProviderTenderToOceanTerminal, .shippingTaskCompletedChrtGroundProviderConsolidate, .shippingTaskCompletedChrtGroundProviderHold, .shippingTaskCompletedChrtGroundProviderOther, .shippingTaskCompletedCargoOnFlightCargoReceivedByAirline, .shippingTaskCompletedCargoOnFlightCargoManifested, .shippingTaskCompletedCargoOnFlightCargoLoadedOntoFlight, .shippingTaskCompletedCargoOnFlightFlightDeparted, .shippingTaskCompletedCargoOnFlightFlightArrived, .shippingTaskCompletedCargoOnFlightCargoOffloadedFromFlight, .shippingTaskCompletedCargoOnFlightCargoClearedCustoms, .shippingTaskCompletedCargoOnFlightCargoReadyForRecovery, .shippingTaskCompletedCargoOnFlightCargoRecovered, .shippingTaskCompletedCargoOnVesselGatedInFull, .shippingTaskCompletedCargoOnVesselLoadedOntoVessel, .shippingTaskCompletedCargoOnVesselVesselDeparted, .shippingTaskCompletedCargoOnVesselVesselArrived, .shippingTaskCompletedCargoOnVesselDischargedFromVessel, .shippingTaskCompletedCargoOnVesselAvailableForPickup, .shippingTaskCompletedCargoOnVesselGatedOutFull, .shippingTaskCompletedObcCargoPickedUp, .shippingTaskCompletedObcCourierThruSecurity, .shippingTaskCompletedObcCourierBoardedFlight, .shippingTaskCompletedObcCourierDeboardedFlight, .shippingTaskCompletedObcCourierClearedCustoms, .shippingTaskCompletedObcCargoDelivered, .shippingTaskSkipped, .shippingTaskDeleted, .shippingTaskTaskArtifactCompleted, .shippingTaskExecutorOrgNoteAdded, .listingListingDriverInvitedToBid, .listingListingProviderInvitedToBid, .listingBidThreadActionAdded, .operationsOrderOperatorAssigned, .operationsOrderDepartmentAssigned, .operationsOrderInternalMessagesMessage, .operationsOrderInternalMessagesFileAdded, .billingInvoiceApproved, .trackingSessionGeofenceEntered, .shippingIntegrationOrderStaged, .shippingIntegrationOrderInProgress, .shippingIntegrationOrderCompleted, .shippingIntegrationOrderException, .shippingIntegrationOrderCancelled, .shippingIntegrationOrderArrivedPickup, .shippingIntegrationOrderPickedUp, .shippingIntegrationOrderDepartedPickup, .shippingIntegrationOrderArrivedDelivery, .shippingIntegrationOrderPodCaptured, .shippingIntegrationOrderFailedAttempt, .shippingIntegrationOrderOnHold]

    public init(rawValue: String) {
        switch rawValue {
        case "shipping.order.staged": self = .shippingOrderStaged
        case "shipping.order.completed": self = .shippingOrderCompleted
        case "shipping.order.cancelled": self = .shippingOrderCancelled
        case "shipping.task_group.provider_assigned": self = .shippingTaskGroupProviderAssigned
        case "shipping.task_group.in_progress": self = .shippingTaskGroupInProgress
        case "shipping.task_group.file_added": self = .shippingTaskGroupFileAdded
        case "shipping.task_group.driver_assigned": self = .shippingTaskGroupDriverAssigned
        case "shipping.task_group.message": self = .shippingTaskGroupMessage
        case "shipping.task_group.tasks_ordering_updated": self = .shippingTaskGroupTasksOrderingUpdated
        case "shipping.task_group.flight_info_updated": self = .shippingTaskGroupFlightInfoUpdated
        case "shipping.task_group.tracking_sharing_updated": self = .shippingTaskGroupTrackingSharingUpdated
        case "shipping.cargo.tracking_sharing_updated": self = .shippingCargoTrackingSharingUpdated
        case "shipping.air_waybill.booked": self = .shippingAirWaybillBooked
        case "shipping.air_waybill.freight_on_hand": self = .shippingAirWaybillFreightOnHand
        case "shipping.air_waybill.received_from_shipper": self = .shippingAirWaybillReceivedFromShipper
        case "shipping.air_waybill.manifested": self = .shippingAirWaybillManifested
        case "shipping.air_waybill.departed": self = .shippingAirWaybillDeparted
        case "shipping.air_waybill.arrived": self = .shippingAirWaybillArrived
        case "shipping.air_waybill.received_from_flight": self = .shippingAirWaybillReceivedFromFlight
        case "shipping.air_waybill.transferred": self = .shippingAirWaybillTransferred
        case "shipping.air_waybill.transfer_manifested": self = .shippingAirWaybillTransferManifested
        case "shipping.air_waybill.consignee_notified": self = .shippingAirWaybillConsigneeNotified
        case "shipping.air_waybill.documents_received": self = .shippingAirWaybillDocumentsReceived
        case "shipping.air_waybill.documents_delivered": self = .shippingAirWaybillDocumentsDelivered
        case "shipping.air_waybill.customs_status": self = .shippingAirWaybillCustomsStatus
        case "shipping.air_waybill.customs_cleared": self = .shippingAirWaybillCustomsCleared
        case "shipping.air_waybill.delivered": self = .shippingAirWaybillDelivered
        case "shipping.air_waybill.discrepancy": self = .shippingAirWaybillDiscrepancy
        case "shipping.task.added": self = .shippingTaskAdded
        case "shipping.task.attempted": self = .shippingTaskAttempted
        case "shipping.task.completed.chrt_ground_provider__pickup": self = .shippingTaskCompletedChrtGroundProviderPickup
        case "shipping.task.completed.chrt_ground_provider__deliver": self = .shippingTaskCompletedChrtGroundProviderDeliver
        case "shipping.task.completed.chrt_ground_provider__recover_from_airline": self = .shippingTaskCompletedChrtGroundProviderRecoverFromAirline
        case "shipping.task.completed.chrt_ground_provider__tender_to_airline": self = .shippingTaskCompletedChrtGroundProviderTenderToAirline
        case "shipping.task.completed.chrt_ground_provider__recover_from_ocean_terminal": self = .shippingTaskCompletedChrtGroundProviderRecoverFromOceanTerminal
        case "shipping.task.completed.chrt_ground_provider__tender_to_ocean_terminal": self = .shippingTaskCompletedChrtGroundProviderTenderToOceanTerminal
        case "shipping.task.completed.chrt_ground_provider__consolidate": self = .shippingTaskCompletedChrtGroundProviderConsolidate
        case "shipping.task.completed.chrt_ground_provider__hold": self = .shippingTaskCompletedChrtGroundProviderHold
        case "shipping.task.completed.chrt_ground_provider__other": self = .shippingTaskCompletedChrtGroundProviderOther
        case "shipping.task.completed.cargo_on_flight__cargo_received_by_airline": self = .shippingTaskCompletedCargoOnFlightCargoReceivedByAirline
        case "shipping.task.completed.cargo_on_flight__cargo_manifested": self = .shippingTaskCompletedCargoOnFlightCargoManifested
        case "shipping.task.completed.cargo_on_flight__cargo_loaded_onto_flight": self = .shippingTaskCompletedCargoOnFlightCargoLoadedOntoFlight
        case "shipping.task.completed.cargo_on_flight__flight_departed": self = .shippingTaskCompletedCargoOnFlightFlightDeparted
        case "shipping.task.completed.cargo_on_flight__flight_arrived": self = .shippingTaskCompletedCargoOnFlightFlightArrived
        case "shipping.task.completed.cargo_on_flight__cargo_offloaded_from_flight": self = .shippingTaskCompletedCargoOnFlightCargoOffloadedFromFlight
        case "shipping.task.completed.cargo_on_flight__cargo_cleared_customs": self = .shippingTaskCompletedCargoOnFlightCargoClearedCustoms
        case "shipping.task.completed.cargo_on_flight__cargo_ready_for_recovery": self = .shippingTaskCompletedCargoOnFlightCargoReadyForRecovery
        case "shipping.task.completed.cargo_on_flight__cargo_recovered": self = .shippingTaskCompletedCargoOnFlightCargoRecovered
        case "shipping.task.completed.cargo_on_vessel__gated_in_full": self = .shippingTaskCompletedCargoOnVesselGatedInFull
        case "shipping.task.completed.cargo_on_vessel__loaded_onto_vessel": self = .shippingTaskCompletedCargoOnVesselLoadedOntoVessel
        case "shipping.task.completed.cargo_on_vessel__vessel_departed": self = .shippingTaskCompletedCargoOnVesselVesselDeparted
        case "shipping.task.completed.cargo_on_vessel__vessel_arrived": self = .shippingTaskCompletedCargoOnVesselVesselArrived
        case "shipping.task.completed.cargo_on_vessel__discharged_from_vessel": self = .shippingTaskCompletedCargoOnVesselDischargedFromVessel
        case "shipping.task.completed.cargo_on_vessel__available_for_pickup": self = .shippingTaskCompletedCargoOnVesselAvailableForPickup
        case "shipping.task.completed.cargo_on_vessel__gated_out_full": self = .shippingTaskCompletedCargoOnVesselGatedOutFull
        case "shipping.task.completed.obc__cargo_picked_up": self = .shippingTaskCompletedObcCargoPickedUp
        case "shipping.task.completed.obc__courier_thru_security": self = .shippingTaskCompletedObcCourierThruSecurity
        case "shipping.task.completed.obc__courier_boarded_flight": self = .shippingTaskCompletedObcCourierBoardedFlight
        case "shipping.task.completed.obc__courier_deboarded_flight": self = .shippingTaskCompletedObcCourierDeboardedFlight
        case "shipping.task.completed.obc__courier_cleared_customs": self = .shippingTaskCompletedObcCourierClearedCustoms
        case "shipping.task.completed.obc__cargo_delivered": self = .shippingTaskCompletedObcCargoDelivered
        case "shipping.task.skipped": self = .shippingTaskSkipped
        case "shipping.task.deleted": self = .shippingTaskDeleted
        case "shipping.task.task_artifact_completed": self = .shippingTaskTaskArtifactCompleted
        case "shipping.task.executor_org_note_added": self = .shippingTaskExecutorOrgNoteAdded
        case "listing.listing.driver_invited_to_bid": self = .listingListingDriverInvitedToBid
        case "listing.listing.provider_invited_to_bid": self = .listingListingProviderInvitedToBid
        case "listing.bid_thread.action_added": self = .listingBidThreadActionAdded
        case "operations.order.operator_assigned": self = .operationsOrderOperatorAssigned
        case "operations.order.department_assigned": self = .operationsOrderDepartmentAssigned
        case "operations.order_internal_messages.message": self = .operationsOrderInternalMessagesMessage
        case "operations.order_internal_messages.file_added": self = .operationsOrderInternalMessagesFileAdded
        case "billing.invoice.approved": self = .billingInvoiceApproved
        case "tracking.session.geofence_entered": self = .trackingSessionGeofenceEntered
        case "shipping_integration.order.staged": self = .shippingIntegrationOrderStaged
        case "shipping_integration.order.in_progress": self = .shippingIntegrationOrderInProgress
        case "shipping_integration.order.completed": self = .shippingIntegrationOrderCompleted
        case "shipping_integration.order.exception": self = .shippingIntegrationOrderException
        case "shipping_integration.order.cancelled": self = .shippingIntegrationOrderCancelled
        case "shipping_integration.order.arrived_pickup": self = .shippingIntegrationOrderArrivedPickup
        case "shipping_integration.order.picked_up": self = .shippingIntegrationOrderPickedUp
        case "shipping_integration.order.departed_pickup": self = .shippingIntegrationOrderDepartedPickup
        case "shipping_integration.order.arrived_delivery": self = .shippingIntegrationOrderArrivedDelivery
        case "shipping_integration.order.pod_captured": self = .shippingIntegrationOrderPodCaptured
        case "shipping_integration.order.failed_attempt": self = .shippingIntegrationOrderFailedAttempt
        case "shipping_integration.order.on_hold": self = .shippingIntegrationOrderOnHold
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .shippingOrderStaged: return "shipping.order.staged"
        case .shippingOrderCompleted: return "shipping.order.completed"
        case .shippingOrderCancelled: return "shipping.order.cancelled"
        case .shippingTaskGroupProviderAssigned: return "shipping.task_group.provider_assigned"
        case .shippingTaskGroupInProgress: return "shipping.task_group.in_progress"
        case .shippingTaskGroupFileAdded: return "shipping.task_group.file_added"
        case .shippingTaskGroupDriverAssigned: return "shipping.task_group.driver_assigned"
        case .shippingTaskGroupMessage: return "shipping.task_group.message"
        case .shippingTaskGroupTasksOrderingUpdated: return "shipping.task_group.tasks_ordering_updated"
        case .shippingTaskGroupFlightInfoUpdated: return "shipping.task_group.flight_info_updated"
        case .shippingTaskGroupTrackingSharingUpdated: return "shipping.task_group.tracking_sharing_updated"
        case .shippingCargoTrackingSharingUpdated: return "shipping.cargo.tracking_sharing_updated"
        case .shippingAirWaybillBooked: return "shipping.air_waybill.booked"
        case .shippingAirWaybillFreightOnHand: return "shipping.air_waybill.freight_on_hand"
        case .shippingAirWaybillReceivedFromShipper: return "shipping.air_waybill.received_from_shipper"
        case .shippingAirWaybillManifested: return "shipping.air_waybill.manifested"
        case .shippingAirWaybillDeparted: return "shipping.air_waybill.departed"
        case .shippingAirWaybillArrived: return "shipping.air_waybill.arrived"
        case .shippingAirWaybillReceivedFromFlight: return "shipping.air_waybill.received_from_flight"
        case .shippingAirWaybillTransferred: return "shipping.air_waybill.transferred"
        case .shippingAirWaybillTransferManifested: return "shipping.air_waybill.transfer_manifested"
        case .shippingAirWaybillConsigneeNotified: return "shipping.air_waybill.consignee_notified"
        case .shippingAirWaybillDocumentsReceived: return "shipping.air_waybill.documents_received"
        case .shippingAirWaybillDocumentsDelivered: return "shipping.air_waybill.documents_delivered"
        case .shippingAirWaybillCustomsStatus: return "shipping.air_waybill.customs_status"
        case .shippingAirWaybillCustomsCleared: return "shipping.air_waybill.customs_cleared"
        case .shippingAirWaybillDelivered: return "shipping.air_waybill.delivered"
        case .shippingAirWaybillDiscrepancy: return "shipping.air_waybill.discrepancy"
        case .shippingTaskAdded: return "shipping.task.added"
        case .shippingTaskAttempted: return "shipping.task.attempted"
        case .shippingTaskCompletedChrtGroundProviderPickup: return "shipping.task.completed.chrt_ground_provider__pickup"
        case .shippingTaskCompletedChrtGroundProviderDeliver: return "shipping.task.completed.chrt_ground_provider__deliver"
        case .shippingTaskCompletedChrtGroundProviderRecoverFromAirline: return "shipping.task.completed.chrt_ground_provider__recover_from_airline"
        case .shippingTaskCompletedChrtGroundProviderTenderToAirline: return "shipping.task.completed.chrt_ground_provider__tender_to_airline"
        case .shippingTaskCompletedChrtGroundProviderRecoverFromOceanTerminal: return "shipping.task.completed.chrt_ground_provider__recover_from_ocean_terminal"
        case .shippingTaskCompletedChrtGroundProviderTenderToOceanTerminal: return "shipping.task.completed.chrt_ground_provider__tender_to_ocean_terminal"
        case .shippingTaskCompletedChrtGroundProviderConsolidate: return "shipping.task.completed.chrt_ground_provider__consolidate"
        case .shippingTaskCompletedChrtGroundProviderHold: return "shipping.task.completed.chrt_ground_provider__hold"
        case .shippingTaskCompletedChrtGroundProviderOther: return "shipping.task.completed.chrt_ground_provider__other"
        case .shippingTaskCompletedCargoOnFlightCargoReceivedByAirline: return "shipping.task.completed.cargo_on_flight__cargo_received_by_airline"
        case .shippingTaskCompletedCargoOnFlightCargoManifested: return "shipping.task.completed.cargo_on_flight__cargo_manifested"
        case .shippingTaskCompletedCargoOnFlightCargoLoadedOntoFlight: return "shipping.task.completed.cargo_on_flight__cargo_loaded_onto_flight"
        case .shippingTaskCompletedCargoOnFlightFlightDeparted: return "shipping.task.completed.cargo_on_flight__flight_departed"
        case .shippingTaskCompletedCargoOnFlightFlightArrived: return "shipping.task.completed.cargo_on_flight__flight_arrived"
        case .shippingTaskCompletedCargoOnFlightCargoOffloadedFromFlight: return "shipping.task.completed.cargo_on_flight__cargo_offloaded_from_flight"
        case .shippingTaskCompletedCargoOnFlightCargoClearedCustoms: return "shipping.task.completed.cargo_on_flight__cargo_cleared_customs"
        case .shippingTaskCompletedCargoOnFlightCargoReadyForRecovery: return "shipping.task.completed.cargo_on_flight__cargo_ready_for_recovery"
        case .shippingTaskCompletedCargoOnFlightCargoRecovered: return "shipping.task.completed.cargo_on_flight__cargo_recovered"
        case .shippingTaskCompletedCargoOnVesselGatedInFull: return "shipping.task.completed.cargo_on_vessel__gated_in_full"
        case .shippingTaskCompletedCargoOnVesselLoadedOntoVessel: return "shipping.task.completed.cargo_on_vessel__loaded_onto_vessel"
        case .shippingTaskCompletedCargoOnVesselVesselDeparted: return "shipping.task.completed.cargo_on_vessel__vessel_departed"
        case .shippingTaskCompletedCargoOnVesselVesselArrived: return "shipping.task.completed.cargo_on_vessel__vessel_arrived"
        case .shippingTaskCompletedCargoOnVesselDischargedFromVessel: return "shipping.task.completed.cargo_on_vessel__discharged_from_vessel"
        case .shippingTaskCompletedCargoOnVesselAvailableForPickup: return "shipping.task.completed.cargo_on_vessel__available_for_pickup"
        case .shippingTaskCompletedCargoOnVesselGatedOutFull: return "shipping.task.completed.cargo_on_vessel__gated_out_full"
        case .shippingTaskCompletedObcCargoPickedUp: return "shipping.task.completed.obc__cargo_picked_up"
        case .shippingTaskCompletedObcCourierThruSecurity: return "shipping.task.completed.obc__courier_thru_security"
        case .shippingTaskCompletedObcCourierBoardedFlight: return "shipping.task.completed.obc__courier_boarded_flight"
        case .shippingTaskCompletedObcCourierDeboardedFlight: return "shipping.task.completed.obc__courier_deboarded_flight"
        case .shippingTaskCompletedObcCourierClearedCustoms: return "shipping.task.completed.obc__courier_cleared_customs"
        case .shippingTaskCompletedObcCargoDelivered: return "shipping.task.completed.obc__cargo_delivered"
        case .shippingTaskSkipped: return "shipping.task.skipped"
        case .shippingTaskDeleted: return "shipping.task.deleted"
        case .shippingTaskTaskArtifactCompleted: return "shipping.task.task_artifact_completed"
        case .shippingTaskExecutorOrgNoteAdded: return "shipping.task.executor_org_note_added"
        case .listingListingDriverInvitedToBid: return "listing.listing.driver_invited_to_bid"
        case .listingListingProviderInvitedToBid: return "listing.listing.provider_invited_to_bid"
        case .listingBidThreadActionAdded: return "listing.bid_thread.action_added"
        case .operationsOrderOperatorAssigned: return "operations.order.operator_assigned"
        case .operationsOrderDepartmentAssigned: return "operations.order.department_assigned"
        case .operationsOrderInternalMessagesMessage: return "operations.order_internal_messages.message"
        case .operationsOrderInternalMessagesFileAdded: return "operations.order_internal_messages.file_added"
        case .billingInvoiceApproved: return "billing.invoice.approved"
        case .trackingSessionGeofenceEntered: return "tracking.session.geofence_entered"
        case .shippingIntegrationOrderStaged: return "shipping_integration.order.staged"
        case .shippingIntegrationOrderInProgress: return "shipping_integration.order.in_progress"
        case .shippingIntegrationOrderCompleted: return "shipping_integration.order.completed"
        case .shippingIntegrationOrderException: return "shipping_integration.order.exception"
        case .shippingIntegrationOrderCancelled: return "shipping_integration.order.cancelled"
        case .shippingIntegrationOrderArrivedPickup: return "shipping_integration.order.arrived_pickup"
        case .shippingIntegrationOrderPickedUp: return "shipping_integration.order.picked_up"
        case .shippingIntegrationOrderDepartedPickup: return "shipping_integration.order.departed_pickup"
        case .shippingIntegrationOrderArrivedDelivery: return "shipping_integration.order.arrived_delivery"
        case .shippingIntegrationOrderPodCaptured: return "shipping_integration.order.pod_captured"
        case .shippingIntegrationOrderFailedAttempt: return "shipping_integration.order.failed_attempt"
        case .shippingIntegrationOrderOnHold: return "shipping_integration.order.on_hold"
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