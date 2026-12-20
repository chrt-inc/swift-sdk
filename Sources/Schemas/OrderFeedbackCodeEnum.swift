import Foundation

public enum OrderFeedbackCodeEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case duplicateCargoKey
    case duplicateSpecialHandlingCode
    case duplicateTaskGroupKey
    case duplicateTaskKey
    case duplicateTaskArtifactKey
    case duplicateTaskCargoAssociation
    case unknownCargoReference
    case dateparserBoundaryUnparseable
    case dateparserWindowOrderInvalid
    case forbiddenOrgAssignment
    case shipperCoordinatorNotConnected
    case unavailableReference
    case missingShipper
    case missingCoordinator
    case noTaskGroups
    case taskGroupHasNoTasks
    case taskMissingAction
    case taskActionIncompatible
    case invalidTaskSequence
    case taskMissingCargo
    case cargoInvalidLifecycle
    case coordinatorShipperAccountMismatch
    case taskMissingLocation
    case taskMissingTimeWindow
    case taskTimeWindowsOutOfOrder
    case cargoUnspecifiedType
    case cargoMissingQuantity
    case cargoMissingWeightOrDimensions
    case taskGroupMissingExecutor
    case taskGroupMissingVehicleType
    case taskMissingContacts
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.duplicateCargoKey, .duplicateSpecialHandlingCode, .duplicateTaskGroupKey, .duplicateTaskKey, .duplicateTaskArtifactKey, .duplicateTaskCargoAssociation, .unknownCargoReference, .dateparserBoundaryUnparseable, .dateparserWindowOrderInvalid, .forbiddenOrgAssignment, .shipperCoordinatorNotConnected, .unavailableReference, .missingShipper, .missingCoordinator, .noTaskGroups, .taskGroupHasNoTasks, .taskMissingAction, .taskActionIncompatible, .invalidTaskSequence, .taskMissingCargo, .cargoInvalidLifecycle, .coordinatorShipperAccountMismatch, .taskMissingLocation, .taskMissingTimeWindow, .taskTimeWindowsOutOfOrder, .cargoUnspecifiedType, .cargoMissingQuantity, .cargoMissingWeightOrDimensions, .taskGroupMissingExecutor, .taskGroupMissingVehicleType, .taskMissingContacts]

    public init(rawValue: String) {
        switch rawValue {
        case "duplicate_cargo_key": self = .duplicateCargoKey
        case "duplicate_special_handling_code": self = .duplicateSpecialHandlingCode
        case "duplicate_task_group_key": self = .duplicateTaskGroupKey
        case "duplicate_task_key": self = .duplicateTaskKey
        case "duplicate_task_artifact_key": self = .duplicateTaskArtifactKey
        case "duplicate_task_cargo_association": self = .duplicateTaskCargoAssociation
        case "unknown_cargo_reference": self = .unknownCargoReference
        case "dateparser_boundary_unparseable": self = .dateparserBoundaryUnparseable
        case "dateparser_window_order_invalid": self = .dateparserWindowOrderInvalid
        case "forbidden_org_assignment": self = .forbiddenOrgAssignment
        case "shipper_coordinator_not_connected": self = .shipperCoordinatorNotConnected
        case "unavailable_reference": self = .unavailableReference
        case "missing_shipper": self = .missingShipper
        case "missing_coordinator": self = .missingCoordinator
        case "no_task_groups": self = .noTaskGroups
        case "task_group_has_no_tasks": self = .taskGroupHasNoTasks
        case "task_missing_action": self = .taskMissingAction
        case "task_action_incompatible": self = .taskActionIncompatible
        case "invalid_task_sequence": self = .invalidTaskSequence
        case "task_missing_cargo": self = .taskMissingCargo
        case "cargo_invalid_lifecycle": self = .cargoInvalidLifecycle
        case "coordinator_shipper_account_mismatch": self = .coordinatorShipperAccountMismatch
        case "task_missing_location": self = .taskMissingLocation
        case "task_missing_time_window": self = .taskMissingTimeWindow
        case "task_time_windows_out_of_order": self = .taskTimeWindowsOutOfOrder
        case "cargo_unspecified_type": self = .cargoUnspecifiedType
        case "cargo_missing_quantity": self = .cargoMissingQuantity
        case "cargo_missing_weight_or_dimensions": self = .cargoMissingWeightOrDimensions
        case "task_group_missing_executor": self = .taskGroupMissingExecutor
        case "task_group_missing_vehicle_type": self = .taskGroupMissingVehicleType
        case "task_missing_contacts": self = .taskMissingContacts
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .duplicateCargoKey: return "duplicate_cargo_key"
        case .duplicateSpecialHandlingCode: return "duplicate_special_handling_code"
        case .duplicateTaskGroupKey: return "duplicate_task_group_key"
        case .duplicateTaskKey: return "duplicate_task_key"
        case .duplicateTaskArtifactKey: return "duplicate_task_artifact_key"
        case .duplicateTaskCargoAssociation: return "duplicate_task_cargo_association"
        case .unknownCargoReference: return "unknown_cargo_reference"
        case .dateparserBoundaryUnparseable: return "dateparser_boundary_unparseable"
        case .dateparserWindowOrderInvalid: return "dateparser_window_order_invalid"
        case .forbiddenOrgAssignment: return "forbidden_org_assignment"
        case .shipperCoordinatorNotConnected: return "shipper_coordinator_not_connected"
        case .unavailableReference: return "unavailable_reference"
        case .missingShipper: return "missing_shipper"
        case .missingCoordinator: return "missing_coordinator"
        case .noTaskGroups: return "no_task_groups"
        case .taskGroupHasNoTasks: return "task_group_has_no_tasks"
        case .taskMissingAction: return "task_missing_action"
        case .taskActionIncompatible: return "task_action_incompatible"
        case .invalidTaskSequence: return "invalid_task_sequence"
        case .taskMissingCargo: return "task_missing_cargo"
        case .cargoInvalidLifecycle: return "cargo_invalid_lifecycle"
        case .coordinatorShipperAccountMismatch: return "coordinator_shipper_account_mismatch"
        case .taskMissingLocation: return "task_missing_location"
        case .taskMissingTimeWindow: return "task_missing_time_window"
        case .taskTimeWindowsOutOfOrder: return "task_time_windows_out_of_order"
        case .cargoUnspecifiedType: return "cargo_unspecified_type"
        case .cargoMissingQuantity: return "cargo_missing_quantity"
        case .cargoMissingWeightOrDimensions: return "cargo_missing_weight_or_dimensions"
        case .taskGroupMissingExecutor: return "task_group_missing_executor"
        case .taskGroupMissingVehicleType: return "task_group_missing_vehicle_type"
        case .taskMissingContacts: return "task_missing_contacts"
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