import Foundation

public enum TrackingActionEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case listDevices
    case typeaheadDevices
    case registerDevice
    case readDevice
    case updateDevice
    case archiveDevice
    case pauseDevice
    case unpauseDevice
    case updateDeviceSharedOrgs
    case linkDeviceToCargo
    case unlinkDeviceFromCargo
    case listDevicesForCargo
    case linkCargoToDevice
    case listTrackingSessions
    case typeaheadTrackingSessions
    case createTrackingSession
    case readTrackingSession
    case updateTrackingSession
    case updateTrackingSessionSharedOrgs
    case terminateTrackingSession
    case readTrackingSessionFlightLegs
    case readTrackingSessionFlightTrack
    case setTrackingSessionFlightInfo
    case addTrackingSessionGeofence
    case updateTrackingSessionGeofence
    case deleteTrackingSessionGeofence
    case reorderTrackingSessionGeofences
    case applyGeofenceTemplateToSession
    case listGeofenceTemplates
    case createGeofenceTemplate
    case readGeofenceTemplate
    case updateGeofenceTemplate
    case archiveGeofenceTemplate
    case unarchiveGeofenceTemplate
    case readOrderTrackingSharingSettings
    case readTaskGroupDriverSharingSettings
    case readCargoDriverSharingSettings
    case setTaskGroupDriverSharingSettings
    case setCargoDriverSharingSettings
    case setCargoDeviceSharingSettings
    case readCargoDeviceLastSeen
    case readCargoDeviceDataPoints
    case markCargoDeviceOutlier
    case readCargoDriverLastSeen
    case readCargoDriverDataPoints
    case readTaskGroupDriverLastSeen
    case readTaskGroupDriverDataPoints
    case readSessionDeviceLastSeen
    case readSessionDeviceDataPoints
    case markSessionDeviceOutlier
    case recordDriverLocationUpdate
    case listReelablesAssets
    case readReelablesAsset
    case readReelablesDataPoints
    case refreshReelablesDataPoints
    case createReelablesAsset
    case linkReelablesLabel
    case unlinkReelablesLabel
    case pauseReelablesAsset
    case unpauseReelablesAsset
    case updateReelablesAsset
    case listTiveDevices
    case readTiveDevice
    case listTiveShipments
    case readTiveShipment
    case readTiveLastSeen
    case readTiveDataPoints
    case syncTiveTimeseries
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.listDevices, .typeaheadDevices, .registerDevice, .readDevice, .updateDevice, .archiveDevice, .pauseDevice, .unpauseDevice, .updateDeviceSharedOrgs, .linkDeviceToCargo, .unlinkDeviceFromCargo, .listDevicesForCargo, .linkCargoToDevice, .listTrackingSessions, .typeaheadTrackingSessions, .createTrackingSession, .readTrackingSession, .updateTrackingSession, .updateTrackingSessionSharedOrgs, .terminateTrackingSession, .readTrackingSessionFlightLegs, .readTrackingSessionFlightTrack, .setTrackingSessionFlightInfo, .addTrackingSessionGeofence, .updateTrackingSessionGeofence, .deleteTrackingSessionGeofence, .reorderTrackingSessionGeofences, .applyGeofenceTemplateToSession, .listGeofenceTemplates, .createGeofenceTemplate, .readGeofenceTemplate, .updateGeofenceTemplate, .archiveGeofenceTemplate, .unarchiveGeofenceTemplate, .readOrderTrackingSharingSettings, .readTaskGroupDriverSharingSettings, .readCargoDriverSharingSettings, .setTaskGroupDriverSharingSettings, .setCargoDriverSharingSettings, .setCargoDeviceSharingSettings, .readCargoDeviceLastSeen, .readCargoDeviceDataPoints, .markCargoDeviceOutlier, .readCargoDriverLastSeen, .readCargoDriverDataPoints, .readTaskGroupDriverLastSeen, .readTaskGroupDriverDataPoints, .readSessionDeviceLastSeen, .readSessionDeviceDataPoints, .markSessionDeviceOutlier, .recordDriverLocationUpdate, .listReelablesAssets, .readReelablesAsset, .readReelablesDataPoints, .refreshReelablesDataPoints, .createReelablesAsset, .linkReelablesLabel, .unlinkReelablesLabel, .pauseReelablesAsset, .unpauseReelablesAsset, .updateReelablesAsset, .listTiveDevices, .readTiveDevice, .listTiveShipments, .readTiveShipment, .readTiveLastSeen, .readTiveDataPoints, .syncTiveTimeseries]

    public init(rawValue: String) {
        switch rawValue {
        case "listDevices": self = .listDevices
        case "typeaheadDevices": self = .typeaheadDevices
        case "registerDevice": self = .registerDevice
        case "readDevice": self = .readDevice
        case "updateDevice": self = .updateDevice
        case "archiveDevice": self = .archiveDevice
        case "pauseDevice": self = .pauseDevice
        case "unpauseDevice": self = .unpauseDevice
        case "updateDeviceSharedOrgs": self = .updateDeviceSharedOrgs
        case "linkDeviceToCargo": self = .linkDeviceToCargo
        case "unlinkDeviceFromCargo": self = .unlinkDeviceFromCargo
        case "listDevicesForCargo": self = .listDevicesForCargo
        case "linkCargoToDevice": self = .linkCargoToDevice
        case "listTrackingSessions": self = .listTrackingSessions
        case "typeaheadTrackingSessions": self = .typeaheadTrackingSessions
        case "createTrackingSession": self = .createTrackingSession
        case "readTrackingSession": self = .readTrackingSession
        case "updateTrackingSession": self = .updateTrackingSession
        case "updateTrackingSessionSharedOrgs": self = .updateTrackingSessionSharedOrgs
        case "terminateTrackingSession": self = .terminateTrackingSession
        case "readTrackingSessionFlightLegs": self = .readTrackingSessionFlightLegs
        case "readTrackingSessionFlightTrack": self = .readTrackingSessionFlightTrack
        case "setTrackingSessionFlightInfo": self = .setTrackingSessionFlightInfo
        case "addTrackingSessionGeofence": self = .addTrackingSessionGeofence
        case "updateTrackingSessionGeofence": self = .updateTrackingSessionGeofence
        case "deleteTrackingSessionGeofence": self = .deleteTrackingSessionGeofence
        case "reorderTrackingSessionGeofences": self = .reorderTrackingSessionGeofences
        case "applyGeofenceTemplateToSession": self = .applyGeofenceTemplateToSession
        case "listGeofenceTemplates": self = .listGeofenceTemplates
        case "createGeofenceTemplate": self = .createGeofenceTemplate
        case "readGeofenceTemplate": self = .readGeofenceTemplate
        case "updateGeofenceTemplate": self = .updateGeofenceTemplate
        case "archiveGeofenceTemplate": self = .archiveGeofenceTemplate
        case "unarchiveGeofenceTemplate": self = .unarchiveGeofenceTemplate
        case "readOrderTrackingSharingSettings": self = .readOrderTrackingSharingSettings
        case "readTaskGroupDriverSharingSettings": self = .readTaskGroupDriverSharingSettings
        case "readCargoDriverSharingSettings": self = .readCargoDriverSharingSettings
        case "setTaskGroupDriverSharingSettings": self = .setTaskGroupDriverSharingSettings
        case "setCargoDriverSharingSettings": self = .setCargoDriverSharingSettings
        case "setCargoDeviceSharingSettings": self = .setCargoDeviceSharingSettings
        case "readCargoDeviceLastSeen": self = .readCargoDeviceLastSeen
        case "readCargoDeviceDataPoints": self = .readCargoDeviceDataPoints
        case "markCargoDeviceOutlier": self = .markCargoDeviceOutlier
        case "readCargoDriverLastSeen": self = .readCargoDriverLastSeen
        case "readCargoDriverDataPoints": self = .readCargoDriverDataPoints
        case "readTaskGroupDriverLastSeen": self = .readTaskGroupDriverLastSeen
        case "readTaskGroupDriverDataPoints": self = .readTaskGroupDriverDataPoints
        case "readSessionDeviceLastSeen": self = .readSessionDeviceLastSeen
        case "readSessionDeviceDataPoints": self = .readSessionDeviceDataPoints
        case "markSessionDeviceOutlier": self = .markSessionDeviceOutlier
        case "recordDriverLocationUpdate": self = .recordDriverLocationUpdate
        case "listReelablesAssets": self = .listReelablesAssets
        case "readReelablesAsset": self = .readReelablesAsset
        case "readReelablesDataPoints": self = .readReelablesDataPoints
        case "refreshReelablesDataPoints": self = .refreshReelablesDataPoints
        case "createReelablesAsset": self = .createReelablesAsset
        case "linkReelablesLabel": self = .linkReelablesLabel
        case "unlinkReelablesLabel": self = .unlinkReelablesLabel
        case "pauseReelablesAsset": self = .pauseReelablesAsset
        case "unpauseReelablesAsset": self = .unpauseReelablesAsset
        case "updateReelablesAsset": self = .updateReelablesAsset
        case "listTiveDevices": self = .listTiveDevices
        case "readTiveDevice": self = .readTiveDevice
        case "listTiveShipments": self = .listTiveShipments
        case "readTiveShipment": self = .readTiveShipment
        case "readTiveLastSeen": self = .readTiveLastSeen
        case "readTiveDataPoints": self = .readTiveDataPoints
        case "syncTiveTimeseries": self = .syncTiveTimeseries
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .listDevices: return "listDevices"
        case .typeaheadDevices: return "typeaheadDevices"
        case .registerDevice: return "registerDevice"
        case .readDevice: return "readDevice"
        case .updateDevice: return "updateDevice"
        case .archiveDevice: return "archiveDevice"
        case .pauseDevice: return "pauseDevice"
        case .unpauseDevice: return "unpauseDevice"
        case .updateDeviceSharedOrgs: return "updateDeviceSharedOrgs"
        case .linkDeviceToCargo: return "linkDeviceToCargo"
        case .unlinkDeviceFromCargo: return "unlinkDeviceFromCargo"
        case .listDevicesForCargo: return "listDevicesForCargo"
        case .linkCargoToDevice: return "linkCargoToDevice"
        case .listTrackingSessions: return "listTrackingSessions"
        case .typeaheadTrackingSessions: return "typeaheadTrackingSessions"
        case .createTrackingSession: return "createTrackingSession"
        case .readTrackingSession: return "readTrackingSession"
        case .updateTrackingSession: return "updateTrackingSession"
        case .updateTrackingSessionSharedOrgs: return "updateTrackingSessionSharedOrgs"
        case .terminateTrackingSession: return "terminateTrackingSession"
        case .readTrackingSessionFlightLegs: return "readTrackingSessionFlightLegs"
        case .readTrackingSessionFlightTrack: return "readTrackingSessionFlightTrack"
        case .setTrackingSessionFlightInfo: return "setTrackingSessionFlightInfo"
        case .addTrackingSessionGeofence: return "addTrackingSessionGeofence"
        case .updateTrackingSessionGeofence: return "updateTrackingSessionGeofence"
        case .deleteTrackingSessionGeofence: return "deleteTrackingSessionGeofence"
        case .reorderTrackingSessionGeofences: return "reorderTrackingSessionGeofences"
        case .applyGeofenceTemplateToSession: return "applyGeofenceTemplateToSession"
        case .listGeofenceTemplates: return "listGeofenceTemplates"
        case .createGeofenceTemplate: return "createGeofenceTemplate"
        case .readGeofenceTemplate: return "readGeofenceTemplate"
        case .updateGeofenceTemplate: return "updateGeofenceTemplate"
        case .archiveGeofenceTemplate: return "archiveGeofenceTemplate"
        case .unarchiveGeofenceTemplate: return "unarchiveGeofenceTemplate"
        case .readOrderTrackingSharingSettings: return "readOrderTrackingSharingSettings"
        case .readTaskGroupDriverSharingSettings: return "readTaskGroupDriverSharingSettings"
        case .readCargoDriverSharingSettings: return "readCargoDriverSharingSettings"
        case .setTaskGroupDriverSharingSettings: return "setTaskGroupDriverSharingSettings"
        case .setCargoDriverSharingSettings: return "setCargoDriverSharingSettings"
        case .setCargoDeviceSharingSettings: return "setCargoDeviceSharingSettings"
        case .readCargoDeviceLastSeen: return "readCargoDeviceLastSeen"
        case .readCargoDeviceDataPoints: return "readCargoDeviceDataPoints"
        case .markCargoDeviceOutlier: return "markCargoDeviceOutlier"
        case .readCargoDriverLastSeen: return "readCargoDriverLastSeen"
        case .readCargoDriverDataPoints: return "readCargoDriverDataPoints"
        case .readTaskGroupDriverLastSeen: return "readTaskGroupDriverLastSeen"
        case .readTaskGroupDriverDataPoints: return "readTaskGroupDriverDataPoints"
        case .readSessionDeviceLastSeen: return "readSessionDeviceLastSeen"
        case .readSessionDeviceDataPoints: return "readSessionDeviceDataPoints"
        case .markSessionDeviceOutlier: return "markSessionDeviceOutlier"
        case .recordDriverLocationUpdate: return "recordDriverLocationUpdate"
        case .listReelablesAssets: return "listReelablesAssets"
        case .readReelablesAsset: return "readReelablesAsset"
        case .readReelablesDataPoints: return "readReelablesDataPoints"
        case .refreshReelablesDataPoints: return "refreshReelablesDataPoints"
        case .createReelablesAsset: return "createReelablesAsset"
        case .linkReelablesLabel: return "linkReelablesLabel"
        case .unlinkReelablesLabel: return "unlinkReelablesLabel"
        case .pauseReelablesAsset: return "pauseReelablesAsset"
        case .unpauseReelablesAsset: return "unpauseReelablesAsset"
        case .updateReelablesAsset: return "updateReelablesAsset"
        case .listTiveDevices: return "listTiveDevices"
        case .readTiveDevice: return "readTiveDevice"
        case .listTiveShipments: return "listTiveShipments"
        case .readTiveShipment: return "readTiveShipment"
        case .readTiveLastSeen: return "readTiveLastSeen"
        case .readTiveDataPoints: return "readTiveDataPoints"
        case .syncTiveTimeseries: return "syncTiveTimeseries"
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