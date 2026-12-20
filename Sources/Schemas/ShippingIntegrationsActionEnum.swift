import Foundation

public enum ShippingIntegrationsActionEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case readShippingIntegrationOrder
    case readAlvysOrder
    case readAlvysOrderByIntegrationId
    case readAtlasOrder
    case readAtlasOrderByIntegrationId
    case readCourieOrder
    case readCourieOrderByIntegrationId
    case readCxtOrder
    case readCxtOrderByIntegrationId
    case readDispatchScienceOrder
    case readDispatchScienceOrderByIntegrationId
    case readEcourierOrder
    case readEcourierOrderByIntegrationId
    case readOnTime360Order
    case readOnTime360OrderByIntegrationId
    case readXceleratorOrder
    case readXceleratorOrderByIntegrationId
    case listShippingIntegrationConnections
    case exportShippingIntegrationOrders
    case listShippingIntegrationOrders
    case listShippingIntegrationOrdersForExecutor
    case readShippingIntegrationOrderStatusSummary
    case typeaheadShippingIntegrationOrders
    case listShippingIntegrationExecutors
    case notifyShippingIntegrationStatusChanged
    case listAlvysCredentials
    case readAlvysCredentials
    case listAlvysOrders
    case listAtlasCredentials
    case readAtlasCredentials
    case listAtlasOrders
    case typeaheadAtlasOrders
    case listCourieCredentials
    case readCourieCredentials
    case listCourieOrders
    case listCxtCredentials
    case readCxtCredentials
    case listCxtOrders
    case typeaheadCxtOrders
    case listDispatchScienceCredentials
    case readDispatchScienceCredentials
    case listDispatchScienceOrders
    case typeaheadDispatchScienceOrders
    case listEcourierCredentials
    case readEcourierCredentials
    case listEcourierOrders
    case listOnTime360Credentials
    case readOnTime360Credentials
    case listOnTime360Orders
    case typeaheadOnTime360Orders
    case listXceleratorCredentials
    case readXceleratorCredentials
    case listXceleratorOrders
    case typeaheadXceleratorOrders
    case testAlvysCredentials
    case syncAlvysOrder
    case testAtlasCredentials
    case syncAtlasOrder
    case testCourieCredentials
    case syncCourieOrder
    case testCxtCredentials
    case syncCxtOrder
    case testDispatchScienceCredentials
    case syncDispatchScienceOrder
    case testEcourierCredentials
    case syncEcourierOrder
    case testOnTime360Credentials
    case syncOnTime360Order
    case testXceleratorCredentials
    case syncXceleratorOrder
    case createAlvysCredentials
    case updateAlvysCredentials
    case deleteAlvysCredentials
    case createAtlasCredentials
    case updateAtlasCredentials
    case deleteAtlasCredentials
    case createCourieCredentials
    case updateCourieCredentials
    case deleteCourieCredentials
    case createCxtCredentials
    case updateCxtCredentials
    case deleteCxtCredentials
    case createDispatchScienceCredentials
    case updateDispatchScienceCredentials
    case deleteDispatchScienceCredentials
    case createEcourierCredentials
    case updateEcourierCredentials
    case deleteEcourierCredentials
    case createOnTime360Credentials
    case updateOnTime360Credentials
    case deleteOnTime360Credentials
    case createXceleratorCredentials
    case updateXceleratorCredentials
    case deleteXceleratorCredentials
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.readShippingIntegrationOrder, .readAlvysOrder, .readAlvysOrderByIntegrationId, .readAtlasOrder, .readAtlasOrderByIntegrationId, .readCourieOrder, .readCourieOrderByIntegrationId, .readCxtOrder, .readCxtOrderByIntegrationId, .readDispatchScienceOrder, .readDispatchScienceOrderByIntegrationId, .readEcourierOrder, .readEcourierOrderByIntegrationId, .readOnTime360Order, .readOnTime360OrderByIntegrationId, .readXceleratorOrder, .readXceleratorOrderByIntegrationId, .listShippingIntegrationConnections, .exportShippingIntegrationOrders, .listShippingIntegrationOrders, .listShippingIntegrationOrdersForExecutor, .readShippingIntegrationOrderStatusSummary, .typeaheadShippingIntegrationOrders, .listShippingIntegrationExecutors, .notifyShippingIntegrationStatusChanged, .listAlvysCredentials, .readAlvysCredentials, .listAlvysOrders, .listAtlasCredentials, .readAtlasCredentials, .listAtlasOrders, .typeaheadAtlasOrders, .listCourieCredentials, .readCourieCredentials, .listCourieOrders, .listCxtCredentials, .readCxtCredentials, .listCxtOrders, .typeaheadCxtOrders, .listDispatchScienceCredentials, .readDispatchScienceCredentials, .listDispatchScienceOrders, .typeaheadDispatchScienceOrders, .listEcourierCredentials, .readEcourierCredentials, .listEcourierOrders, .listOnTime360Credentials, .readOnTime360Credentials, .listOnTime360Orders, .typeaheadOnTime360Orders, .listXceleratorCredentials, .readXceleratorCredentials, .listXceleratorOrders, .typeaheadXceleratorOrders, .testAlvysCredentials, .syncAlvysOrder, .testAtlasCredentials, .syncAtlasOrder, .testCourieCredentials, .syncCourieOrder, .testCxtCredentials, .syncCxtOrder, .testDispatchScienceCredentials, .syncDispatchScienceOrder, .testEcourierCredentials, .syncEcourierOrder, .testOnTime360Credentials, .syncOnTime360Order, .testXceleratorCredentials, .syncXceleratorOrder, .createAlvysCredentials, .updateAlvysCredentials, .deleteAlvysCredentials, .createAtlasCredentials, .updateAtlasCredentials, .deleteAtlasCredentials, .createCourieCredentials, .updateCourieCredentials, .deleteCourieCredentials, .createCxtCredentials, .updateCxtCredentials, .deleteCxtCredentials, .createDispatchScienceCredentials, .updateDispatchScienceCredentials, .deleteDispatchScienceCredentials, .createEcourierCredentials, .updateEcourierCredentials, .deleteEcourierCredentials, .createOnTime360Credentials, .updateOnTime360Credentials, .deleteOnTime360Credentials, .createXceleratorCredentials, .updateXceleratorCredentials, .deleteXceleratorCredentials]

    public init(rawValue: String) {
        switch rawValue {
        case "readShippingIntegrationOrder": self = .readShippingIntegrationOrder
        case "readAlvysOrder": self = .readAlvysOrder
        case "readAlvysOrderByIntegrationId": self = .readAlvysOrderByIntegrationId
        case "readAtlasOrder": self = .readAtlasOrder
        case "readAtlasOrderByIntegrationId": self = .readAtlasOrderByIntegrationId
        case "readCourieOrder": self = .readCourieOrder
        case "readCourieOrderByIntegrationId": self = .readCourieOrderByIntegrationId
        case "readCxtOrder": self = .readCxtOrder
        case "readCxtOrderByIntegrationId": self = .readCxtOrderByIntegrationId
        case "readDispatchScienceOrder": self = .readDispatchScienceOrder
        case "readDispatchScienceOrderByIntegrationId": self = .readDispatchScienceOrderByIntegrationId
        case "readEcourierOrder": self = .readEcourierOrder
        case "readEcourierOrderByIntegrationId": self = .readEcourierOrderByIntegrationId
        case "readOnTime360Order": self = .readOnTime360Order
        case "readOnTime360OrderByIntegrationId": self = .readOnTime360OrderByIntegrationId
        case "readXceleratorOrder": self = .readXceleratorOrder
        case "readXceleratorOrderByIntegrationId": self = .readXceleratorOrderByIntegrationId
        case "listShippingIntegrationConnections": self = .listShippingIntegrationConnections
        case "exportShippingIntegrationOrders": self = .exportShippingIntegrationOrders
        case "listShippingIntegrationOrders": self = .listShippingIntegrationOrders
        case "listShippingIntegrationOrdersForExecutor": self = .listShippingIntegrationOrdersForExecutor
        case "readShippingIntegrationOrderStatusSummary": self = .readShippingIntegrationOrderStatusSummary
        case "typeaheadShippingIntegrationOrders": self = .typeaheadShippingIntegrationOrders
        case "listShippingIntegrationExecutors": self = .listShippingIntegrationExecutors
        case "notifyShippingIntegrationStatusChanged": self = .notifyShippingIntegrationStatusChanged
        case "listAlvysCredentials": self = .listAlvysCredentials
        case "readAlvysCredentials": self = .readAlvysCredentials
        case "listAlvysOrders": self = .listAlvysOrders
        case "listAtlasCredentials": self = .listAtlasCredentials
        case "readAtlasCredentials": self = .readAtlasCredentials
        case "listAtlasOrders": self = .listAtlasOrders
        case "typeaheadAtlasOrders": self = .typeaheadAtlasOrders
        case "listCourieCredentials": self = .listCourieCredentials
        case "readCourieCredentials": self = .readCourieCredentials
        case "listCourieOrders": self = .listCourieOrders
        case "listCxtCredentials": self = .listCxtCredentials
        case "readCxtCredentials": self = .readCxtCredentials
        case "listCxtOrders": self = .listCxtOrders
        case "typeaheadCxtOrders": self = .typeaheadCxtOrders
        case "listDispatchScienceCredentials": self = .listDispatchScienceCredentials
        case "readDispatchScienceCredentials": self = .readDispatchScienceCredentials
        case "listDispatchScienceOrders": self = .listDispatchScienceOrders
        case "typeaheadDispatchScienceOrders": self = .typeaheadDispatchScienceOrders
        case "listEcourierCredentials": self = .listEcourierCredentials
        case "readEcourierCredentials": self = .readEcourierCredentials
        case "listEcourierOrders": self = .listEcourierOrders
        case "listOnTime360Credentials": self = .listOnTime360Credentials
        case "readOnTime360Credentials": self = .readOnTime360Credentials
        case "listOnTime360Orders": self = .listOnTime360Orders
        case "typeaheadOnTime360Orders": self = .typeaheadOnTime360Orders
        case "listXceleratorCredentials": self = .listXceleratorCredentials
        case "readXceleratorCredentials": self = .readXceleratorCredentials
        case "listXceleratorOrders": self = .listXceleratorOrders
        case "typeaheadXceleratorOrders": self = .typeaheadXceleratorOrders
        case "testAlvysCredentials": self = .testAlvysCredentials
        case "syncAlvysOrder": self = .syncAlvysOrder
        case "testAtlasCredentials": self = .testAtlasCredentials
        case "syncAtlasOrder": self = .syncAtlasOrder
        case "testCourieCredentials": self = .testCourieCredentials
        case "syncCourieOrder": self = .syncCourieOrder
        case "testCxtCredentials": self = .testCxtCredentials
        case "syncCxtOrder": self = .syncCxtOrder
        case "testDispatchScienceCredentials": self = .testDispatchScienceCredentials
        case "syncDispatchScienceOrder": self = .syncDispatchScienceOrder
        case "testEcourierCredentials": self = .testEcourierCredentials
        case "syncEcourierOrder": self = .syncEcourierOrder
        case "testOnTime360Credentials": self = .testOnTime360Credentials
        case "syncOnTime360Order": self = .syncOnTime360Order
        case "testXceleratorCredentials": self = .testXceleratorCredentials
        case "syncXceleratorOrder": self = .syncXceleratorOrder
        case "createAlvysCredentials": self = .createAlvysCredentials
        case "updateAlvysCredentials": self = .updateAlvysCredentials
        case "deleteAlvysCredentials": self = .deleteAlvysCredentials
        case "createAtlasCredentials": self = .createAtlasCredentials
        case "updateAtlasCredentials": self = .updateAtlasCredentials
        case "deleteAtlasCredentials": self = .deleteAtlasCredentials
        case "createCourieCredentials": self = .createCourieCredentials
        case "updateCourieCredentials": self = .updateCourieCredentials
        case "deleteCourieCredentials": self = .deleteCourieCredentials
        case "createCxtCredentials": self = .createCxtCredentials
        case "updateCxtCredentials": self = .updateCxtCredentials
        case "deleteCxtCredentials": self = .deleteCxtCredentials
        case "createDispatchScienceCredentials": self = .createDispatchScienceCredentials
        case "updateDispatchScienceCredentials": self = .updateDispatchScienceCredentials
        case "deleteDispatchScienceCredentials": self = .deleteDispatchScienceCredentials
        case "createEcourierCredentials": self = .createEcourierCredentials
        case "updateEcourierCredentials": self = .updateEcourierCredentials
        case "deleteEcourierCredentials": self = .deleteEcourierCredentials
        case "createOnTime360Credentials": self = .createOnTime360Credentials
        case "updateOnTime360Credentials": self = .updateOnTime360Credentials
        case "deleteOnTime360Credentials": self = .deleteOnTime360Credentials
        case "createXceleratorCredentials": self = .createXceleratorCredentials
        case "updateXceleratorCredentials": self = .updateXceleratorCredentials
        case "deleteXceleratorCredentials": self = .deleteXceleratorCredentials
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .readShippingIntegrationOrder: return "readShippingIntegrationOrder"
        case .readAlvysOrder: return "readAlvysOrder"
        case .readAlvysOrderByIntegrationId: return "readAlvysOrderByIntegrationId"
        case .readAtlasOrder: return "readAtlasOrder"
        case .readAtlasOrderByIntegrationId: return "readAtlasOrderByIntegrationId"
        case .readCourieOrder: return "readCourieOrder"
        case .readCourieOrderByIntegrationId: return "readCourieOrderByIntegrationId"
        case .readCxtOrder: return "readCxtOrder"
        case .readCxtOrderByIntegrationId: return "readCxtOrderByIntegrationId"
        case .readDispatchScienceOrder: return "readDispatchScienceOrder"
        case .readDispatchScienceOrderByIntegrationId: return "readDispatchScienceOrderByIntegrationId"
        case .readEcourierOrder: return "readEcourierOrder"
        case .readEcourierOrderByIntegrationId: return "readEcourierOrderByIntegrationId"
        case .readOnTime360Order: return "readOnTime360Order"
        case .readOnTime360OrderByIntegrationId: return "readOnTime360OrderByIntegrationId"
        case .readXceleratorOrder: return "readXceleratorOrder"
        case .readXceleratorOrderByIntegrationId: return "readXceleratorOrderByIntegrationId"
        case .listShippingIntegrationConnections: return "listShippingIntegrationConnections"
        case .exportShippingIntegrationOrders: return "exportShippingIntegrationOrders"
        case .listShippingIntegrationOrders: return "listShippingIntegrationOrders"
        case .listShippingIntegrationOrdersForExecutor: return "listShippingIntegrationOrdersForExecutor"
        case .readShippingIntegrationOrderStatusSummary: return "readShippingIntegrationOrderStatusSummary"
        case .typeaheadShippingIntegrationOrders: return "typeaheadShippingIntegrationOrders"
        case .listShippingIntegrationExecutors: return "listShippingIntegrationExecutors"
        case .notifyShippingIntegrationStatusChanged: return "notifyShippingIntegrationStatusChanged"
        case .listAlvysCredentials: return "listAlvysCredentials"
        case .readAlvysCredentials: return "readAlvysCredentials"
        case .listAlvysOrders: return "listAlvysOrders"
        case .listAtlasCredentials: return "listAtlasCredentials"
        case .readAtlasCredentials: return "readAtlasCredentials"
        case .listAtlasOrders: return "listAtlasOrders"
        case .typeaheadAtlasOrders: return "typeaheadAtlasOrders"
        case .listCourieCredentials: return "listCourieCredentials"
        case .readCourieCredentials: return "readCourieCredentials"
        case .listCourieOrders: return "listCourieOrders"
        case .listCxtCredentials: return "listCxtCredentials"
        case .readCxtCredentials: return "readCxtCredentials"
        case .listCxtOrders: return "listCxtOrders"
        case .typeaheadCxtOrders: return "typeaheadCxtOrders"
        case .listDispatchScienceCredentials: return "listDispatchScienceCredentials"
        case .readDispatchScienceCredentials: return "readDispatchScienceCredentials"
        case .listDispatchScienceOrders: return "listDispatchScienceOrders"
        case .typeaheadDispatchScienceOrders: return "typeaheadDispatchScienceOrders"
        case .listEcourierCredentials: return "listEcourierCredentials"
        case .readEcourierCredentials: return "readEcourierCredentials"
        case .listEcourierOrders: return "listEcourierOrders"
        case .listOnTime360Credentials: return "listOnTime360Credentials"
        case .readOnTime360Credentials: return "readOnTime360Credentials"
        case .listOnTime360Orders: return "listOnTime360Orders"
        case .typeaheadOnTime360Orders: return "typeaheadOnTime360Orders"
        case .listXceleratorCredentials: return "listXceleratorCredentials"
        case .readXceleratorCredentials: return "readXceleratorCredentials"
        case .listXceleratorOrders: return "listXceleratorOrders"
        case .typeaheadXceleratorOrders: return "typeaheadXceleratorOrders"
        case .testAlvysCredentials: return "testAlvysCredentials"
        case .syncAlvysOrder: return "syncAlvysOrder"
        case .testAtlasCredentials: return "testAtlasCredentials"
        case .syncAtlasOrder: return "syncAtlasOrder"
        case .testCourieCredentials: return "testCourieCredentials"
        case .syncCourieOrder: return "syncCourieOrder"
        case .testCxtCredentials: return "testCxtCredentials"
        case .syncCxtOrder: return "syncCxtOrder"
        case .testDispatchScienceCredentials: return "testDispatchScienceCredentials"
        case .syncDispatchScienceOrder: return "syncDispatchScienceOrder"
        case .testEcourierCredentials: return "testEcourierCredentials"
        case .syncEcourierOrder: return "syncEcourierOrder"
        case .testOnTime360Credentials: return "testOnTime360Credentials"
        case .syncOnTime360Order: return "syncOnTime360Order"
        case .testXceleratorCredentials: return "testXceleratorCredentials"
        case .syncXceleratorOrder: return "syncXceleratorOrder"
        case .createAlvysCredentials: return "createAlvysCredentials"
        case .updateAlvysCredentials: return "updateAlvysCredentials"
        case .deleteAlvysCredentials: return "deleteAlvysCredentials"
        case .createAtlasCredentials: return "createAtlasCredentials"
        case .updateAtlasCredentials: return "updateAtlasCredentials"
        case .deleteAtlasCredentials: return "deleteAtlasCredentials"
        case .createCourieCredentials: return "createCourieCredentials"
        case .updateCourieCredentials: return "updateCourieCredentials"
        case .deleteCourieCredentials: return "deleteCourieCredentials"
        case .createCxtCredentials: return "createCxtCredentials"
        case .updateCxtCredentials: return "updateCxtCredentials"
        case .deleteCxtCredentials: return "deleteCxtCredentials"
        case .createDispatchScienceCredentials: return "createDispatchScienceCredentials"
        case .updateDispatchScienceCredentials: return "updateDispatchScienceCredentials"
        case .deleteDispatchScienceCredentials: return "deleteDispatchScienceCredentials"
        case .createEcourierCredentials: return "createEcourierCredentials"
        case .updateEcourierCredentials: return "updateEcourierCredentials"
        case .deleteEcourierCredentials: return "deleteEcourierCredentials"
        case .createOnTime360Credentials: return "createOnTime360Credentials"
        case .updateOnTime360Credentials: return "updateOnTime360Credentials"
        case .deleteOnTime360Credentials: return "deleteOnTime360Credentials"
        case .createXceleratorCredentials: return "createXceleratorCredentials"
        case .updateXceleratorCredentials: return "updateXceleratorCredentials"
        case .deleteXceleratorCredentials: return "deleteXceleratorCredentials"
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