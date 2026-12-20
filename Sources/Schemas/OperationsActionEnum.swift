import Foundation

public enum OperationsActionEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case listDepartments
    case typeaheadDepartments
    case createDepartment
    case readDepartment
    case updateDepartment
    case addDepartmentOperator
    case removeDepartmentOperator
    case deleteDepartment
    case listOperationsTaskListDefaults
    case setOperationsTaskListDefault
    case deleteOperationsTaskListDefault
    case listOperationsTaskLists
    case typeaheadOperationsTaskLists
    case createOperationsTaskList
    case readOperationsTaskList
    case updateOperationsTaskList
    case addOperationsTaskListEntry
    case updateOperationsTaskListEntry
    case removeOperationsTaskListEntry
    case reorderOperationsTaskListEntries
    case archiveOperationsTaskList
    case unarchiveOperationsTaskList
    case applyOperationsTaskListToOrder
    case removeOperationsTaskListFromOrder
    case listExpandedOperationsTasks
    case listOperationsTasks
    case typeaheadOperationsTasks
    case createOperationsTask
    case readOperationsTask
    case updateOperationsTask
    case updateOperationsTaskDepartment
    case setOperationsTaskDeadlines
    case shiftOperationsTaskDeadlines
    case setOperationsTaskStatus
    case addOperationsTaskComment
    case deleteOperationsTaskComment
    case deleteOperationsTask
    case listOrderInternalMessageThreads
    case listOrderInternalMessages
    case listOrderInternalMessageReadStates
    case markOrderInternalMessagesRead
    case addOrderInternalMessage
    case deleteOrderInternalMessage
    case addOrderInternalMessageS3Object
    case readOrderInternalMessageS3ObjectMetadata
    case readOrderInternalMessageS3Object
    case deleteOrderInternalMessageS3Object
    case retryOrderInternalMessageAudioTranscript
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.listDepartments, .typeaheadDepartments, .createDepartment, .readDepartment, .updateDepartment, .addDepartmentOperator, .removeDepartmentOperator, .deleteDepartment, .listOperationsTaskListDefaults, .setOperationsTaskListDefault, .deleteOperationsTaskListDefault, .listOperationsTaskLists, .typeaheadOperationsTaskLists, .createOperationsTaskList, .readOperationsTaskList, .updateOperationsTaskList, .addOperationsTaskListEntry, .updateOperationsTaskListEntry, .removeOperationsTaskListEntry, .reorderOperationsTaskListEntries, .archiveOperationsTaskList, .unarchiveOperationsTaskList, .applyOperationsTaskListToOrder, .removeOperationsTaskListFromOrder, .listExpandedOperationsTasks, .listOperationsTasks, .typeaheadOperationsTasks, .createOperationsTask, .readOperationsTask, .updateOperationsTask, .updateOperationsTaskDepartment, .setOperationsTaskDeadlines, .shiftOperationsTaskDeadlines, .setOperationsTaskStatus, .addOperationsTaskComment, .deleteOperationsTaskComment, .deleteOperationsTask, .listOrderInternalMessageThreads, .listOrderInternalMessages, .listOrderInternalMessageReadStates, .markOrderInternalMessagesRead, .addOrderInternalMessage, .deleteOrderInternalMessage, .addOrderInternalMessageS3Object, .readOrderInternalMessageS3ObjectMetadata, .readOrderInternalMessageS3Object, .deleteOrderInternalMessageS3Object, .retryOrderInternalMessageAudioTranscript]

    public init(rawValue: String) {
        switch rawValue {
        case "listDepartments": self = .listDepartments
        case "typeaheadDepartments": self = .typeaheadDepartments
        case "createDepartment": self = .createDepartment
        case "readDepartment": self = .readDepartment
        case "updateDepartment": self = .updateDepartment
        case "addDepartmentOperator": self = .addDepartmentOperator
        case "removeDepartmentOperator": self = .removeDepartmentOperator
        case "deleteDepartment": self = .deleteDepartment
        case "listOperationsTaskListDefaults": self = .listOperationsTaskListDefaults
        case "setOperationsTaskListDefault": self = .setOperationsTaskListDefault
        case "deleteOperationsTaskListDefault": self = .deleteOperationsTaskListDefault
        case "listOperationsTaskLists": self = .listOperationsTaskLists
        case "typeaheadOperationsTaskLists": self = .typeaheadOperationsTaskLists
        case "createOperationsTaskList": self = .createOperationsTaskList
        case "readOperationsTaskList": self = .readOperationsTaskList
        case "updateOperationsTaskList": self = .updateOperationsTaskList
        case "addOperationsTaskListEntry": self = .addOperationsTaskListEntry
        case "updateOperationsTaskListEntry": self = .updateOperationsTaskListEntry
        case "removeOperationsTaskListEntry": self = .removeOperationsTaskListEntry
        case "reorderOperationsTaskListEntries": self = .reorderOperationsTaskListEntries
        case "archiveOperationsTaskList": self = .archiveOperationsTaskList
        case "unarchiveOperationsTaskList": self = .unarchiveOperationsTaskList
        case "applyOperationsTaskListToOrder": self = .applyOperationsTaskListToOrder
        case "removeOperationsTaskListFromOrder": self = .removeOperationsTaskListFromOrder
        case "listExpandedOperationsTasks": self = .listExpandedOperationsTasks
        case "listOperationsTasks": self = .listOperationsTasks
        case "typeaheadOperationsTasks": self = .typeaheadOperationsTasks
        case "createOperationsTask": self = .createOperationsTask
        case "readOperationsTask": self = .readOperationsTask
        case "updateOperationsTask": self = .updateOperationsTask
        case "updateOperationsTaskDepartment": self = .updateOperationsTaskDepartment
        case "setOperationsTaskDeadlines": self = .setOperationsTaskDeadlines
        case "shiftOperationsTaskDeadlines": self = .shiftOperationsTaskDeadlines
        case "setOperationsTaskStatus": self = .setOperationsTaskStatus
        case "addOperationsTaskComment": self = .addOperationsTaskComment
        case "deleteOperationsTaskComment": self = .deleteOperationsTaskComment
        case "deleteOperationsTask": self = .deleteOperationsTask
        case "listOrderInternalMessageThreads": self = .listOrderInternalMessageThreads
        case "listOrderInternalMessages": self = .listOrderInternalMessages
        case "listOrderInternalMessageReadStates": self = .listOrderInternalMessageReadStates
        case "markOrderInternalMessagesRead": self = .markOrderInternalMessagesRead
        case "addOrderInternalMessage": self = .addOrderInternalMessage
        case "deleteOrderInternalMessage": self = .deleteOrderInternalMessage
        case "addOrderInternalMessageS3Object": self = .addOrderInternalMessageS3Object
        case "readOrderInternalMessageS3ObjectMetadata": self = .readOrderInternalMessageS3ObjectMetadata
        case "readOrderInternalMessageS3Object": self = .readOrderInternalMessageS3Object
        case "deleteOrderInternalMessageS3Object": self = .deleteOrderInternalMessageS3Object
        case "retryOrderInternalMessageAudioTranscript": self = .retryOrderInternalMessageAudioTranscript
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .listDepartments: return "listDepartments"
        case .typeaheadDepartments: return "typeaheadDepartments"
        case .createDepartment: return "createDepartment"
        case .readDepartment: return "readDepartment"
        case .updateDepartment: return "updateDepartment"
        case .addDepartmentOperator: return "addDepartmentOperator"
        case .removeDepartmentOperator: return "removeDepartmentOperator"
        case .deleteDepartment: return "deleteDepartment"
        case .listOperationsTaskListDefaults: return "listOperationsTaskListDefaults"
        case .setOperationsTaskListDefault: return "setOperationsTaskListDefault"
        case .deleteOperationsTaskListDefault: return "deleteOperationsTaskListDefault"
        case .listOperationsTaskLists: return "listOperationsTaskLists"
        case .typeaheadOperationsTaskLists: return "typeaheadOperationsTaskLists"
        case .createOperationsTaskList: return "createOperationsTaskList"
        case .readOperationsTaskList: return "readOperationsTaskList"
        case .updateOperationsTaskList: return "updateOperationsTaskList"
        case .addOperationsTaskListEntry: return "addOperationsTaskListEntry"
        case .updateOperationsTaskListEntry: return "updateOperationsTaskListEntry"
        case .removeOperationsTaskListEntry: return "removeOperationsTaskListEntry"
        case .reorderOperationsTaskListEntries: return "reorderOperationsTaskListEntries"
        case .archiveOperationsTaskList: return "archiveOperationsTaskList"
        case .unarchiveOperationsTaskList: return "unarchiveOperationsTaskList"
        case .applyOperationsTaskListToOrder: return "applyOperationsTaskListToOrder"
        case .removeOperationsTaskListFromOrder: return "removeOperationsTaskListFromOrder"
        case .listExpandedOperationsTasks: return "listExpandedOperationsTasks"
        case .listOperationsTasks: return "listOperationsTasks"
        case .typeaheadOperationsTasks: return "typeaheadOperationsTasks"
        case .createOperationsTask: return "createOperationsTask"
        case .readOperationsTask: return "readOperationsTask"
        case .updateOperationsTask: return "updateOperationsTask"
        case .updateOperationsTaskDepartment: return "updateOperationsTaskDepartment"
        case .setOperationsTaskDeadlines: return "setOperationsTaskDeadlines"
        case .shiftOperationsTaskDeadlines: return "shiftOperationsTaskDeadlines"
        case .setOperationsTaskStatus: return "setOperationsTaskStatus"
        case .addOperationsTaskComment: return "addOperationsTaskComment"
        case .deleteOperationsTaskComment: return "deleteOperationsTaskComment"
        case .deleteOperationsTask: return "deleteOperationsTask"
        case .listOrderInternalMessageThreads: return "listOrderInternalMessageThreads"
        case .listOrderInternalMessages: return "listOrderInternalMessages"
        case .listOrderInternalMessageReadStates: return "listOrderInternalMessageReadStates"
        case .markOrderInternalMessagesRead: return "markOrderInternalMessagesRead"
        case .addOrderInternalMessage: return "addOrderInternalMessage"
        case .deleteOrderInternalMessage: return "deleteOrderInternalMessage"
        case .addOrderInternalMessageS3Object: return "addOrderInternalMessageS3Object"
        case .readOrderInternalMessageS3ObjectMetadata: return "readOrderInternalMessageS3ObjectMetadata"
        case .readOrderInternalMessageS3Object: return "readOrderInternalMessageS3Object"
        case .deleteOrderInternalMessageS3Object: return "deleteOrderInternalMessageS3Object"
        case .retryOrderInternalMessageAudioTranscript: return "retryOrderInternalMessageAudioTranscript"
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