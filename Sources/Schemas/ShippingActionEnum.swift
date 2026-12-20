import Foundation

public enum ShippingActionEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case readOrderForShipper
    case readOrderForProvider
    case validateOrderDraft
    case readOrderFeedback
    case readOrderSuggestedDepartment
    case listOrderEvents
    case readOrderEvent
    case listOrdersForShipper
    case listOrdersForProvider
    case countOrders
    case typeaheadOrders
    case typeaheadOrderLabels
    case createOrderDraftFromTemplate
    case extractOrderFromImage
    case updateOrderDraft
    case deleteOrderDraft
    case stageOrder
    case updateOrderLabels
    case updateOrderDepartments
    case updateOrderShipperAccount
    case updateOrderOffChrtReferenceId
    case assignOrderOperators
    case unassignOrderOperators
    case addOrderStagingTaskList
    case removeOrderStagingTaskList
    case addTaskGroup
    case setOrderTaskGroupOrdering
    case addCargo
    case cancelOrder
    case undoCancelOrder
    case readTaskGroupForProvider
    case readTaskGroupForDriver
    case readTaskGroupForShipper
    case readTaskGroupTaskMiles
    case readTaskGroupFlightLegs
    case readFlightLegStatus
    case readFlightLegTrack
    case listTaskGroupsForProvider
    case typeaheadTaskGroups
    case listTaskGroupsForDriver
    case listTaskGroupMessageThreadsForProvider
    case listTaskGroupMessageDriversForProvider
    case listTaskGroupMessageThreadsForDriver
    case listTaskGroupMessageReadStates
    case markTaskGroupMessagesRead
    case addTask
    case deleteTaskGroup
    case setTaskGroupVehicleType
    case setTaskGroupFlightInfo
    case setTaskOrdering
    case startTaskGroup
    case addTaskGroupS3Object
    case addTaskGroupMessage
    case addTaskGroupExecutor
    case removeTaskGroupExecutor
    case updateTaskGroupDriver
    case removeTaskGroupDriver
    case listCargoOnFlightBookings
    case createCargoOnFlightBooking
    case listCargoOnFlightAirWaybills
    case readTaskFlightInfo
    case readTaskWaitTimeGeofence
    case updateTaskOperations
    case updateTaskComments
    case updateTaskContacts
    case deleteTask
    case addTaskArtifact
    case deleteTaskArtifact
    case setTaskLocationFromContact
    case stageTask
    case completeTask
    case attemptTask
    case skipTask
    case correctTaskCompletionTime
    case correctTaskAttemptTime
    case correctTaskSkipTime
    case startTaskWaitTime
    case endTaskWaitTime
    case validateTaskWaitTime
    case overrideTaskWaitTime
    case updateTaskCustodyParties
    case addTaskExecutorNote
    case completeTaskArtifact
    case skipTaskArtifact
    case updateTaskArtifactCustodyParties
    case addTaskArtifactScan
    case deleteTaskArtifactScan
    case addTaskArtifactS3Object
    case duplicateCargo
    case associateCargoWithTask
    case unassociateCargoWithTask
    case updateCargoDetails
    case updateCargoAwbNumber
    case deleteCargo
    case readTaskGroupS3ObjectMetadata
    case readTaskGroupS3Object
    case deleteTaskGroupS3Object
    case retryTaskGroupAudioTranscript
    case readTaskArtifactS3ObjectMetadata
    case readTaskArtifactS3Object
    case deleteTaskArtifactS3Object
    case setTaskArtifactS3ObjectAiImageDescription
    case readCargoOnFlightBooking
    case cancelCargoOnFlightBooking
    case deleteCargoOnFlightBooking
    case listCargoOnFlightBookingSearches
    case readCargoOnFlightBookingSearch
    case readCargoOnFlightAirWaybill
    case createCargoOnFlightAirWaybill
    case updateCargoOnFlightAirWaybill
    case markCargoOnFlightAirWaybillsAccepted
    case deleteCargoOnFlightAirWaybill
    case listCargoOnFlightHouseAirWaybills
    case readCargoOnFlightHouseAirWaybill
    case createCargoOnFlightHouseAirWaybill
    case updateCargoOnFlightHouseAirWaybill
    case deleteCargoOnFlightHouseAirWaybill
    case createOrderTemplate
    case resolveOrderTemplateDate
    case evaluateOrderTemplateCoreFeedback
    case listOrderTemplates
    case typeaheadOrderTemplates
    case readOrderTemplate
    case readOrderTemplateFeedback
    case updateOrderTemplate
    case replaceOrderTemplateCore
    case deleteOrderTemplate
    case archiveOrderTemplate
    case unarchiveOrderTemplate
    case addOrderTemplateCargo
    case duplicateOrderTemplateCargo
    case updateOrderTemplateCargo
    case deleteOrderTemplateCargo
    case reorderOrderTemplateCargos
    case addOrderTemplateTaskGroup
    case updateOrderTemplateTaskGroup
    case deleteOrderTemplateTaskGroup
    case reorderOrderTemplateTaskGroups
    case addOrderTemplateTask
    case updateOrderTemplateTask
    case deleteOrderTemplateTask
    case moveOrderTemplateTask
    case reorderOrderTemplateTasks
    case setOrderTemplateTaskCargoAssociations
    case addOrderTemplateTaskArtifact
    case updateOrderTemplateTaskArtifact
    case deleteOrderTemplateTaskArtifact
    case moveOrderTemplateTaskArtifact
    case reorderOrderTemplateTaskArtifacts
    case listOrgMembersAndDrivers
    case listDrivers
    case typeaheadDrivers
    case createDriverForSelf
    case createDriverForOrgMember
    case listOrgDriverSelfReportedHoursAndMileage
    case readDriverForCaller
    case readDriver
    case readDriverStats
    case updateDriver
    case clearDriverLastSeen
    case setDriverAvailability
    case setOperatorDriverAvailability
    case setDriverAutoAssign
    case archiveDriver
    case unarchiveDriver
    case listDriverComplianceDocuments
    case createDriverComplianceDocument
    case listDriverSelfReportedHoursAndMileage
    case createDriverSelfReportedHoursAndMileage
    case readDriverComplianceDocument
    case updateDriverComplianceDocument
    case addDriverComplianceDocumentS3Object
    case readDriverComplianceDocumentS3ObjectMetadata
    case readDriverComplianceDocumentS3Object
    case deleteDriverComplianceDocumentS3Object
    case readDriverSelfReportedHoursAndMileage
    case updateDriverSelfReportedHoursAndMileage
    case deleteDriverSelfReportedHoursAndMileage
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.readOrderForShipper, .readOrderForProvider, .validateOrderDraft, .readOrderFeedback, .readOrderSuggestedDepartment, .listOrderEvents, .readOrderEvent, .listOrdersForShipper, .listOrdersForProvider, .countOrders, .typeaheadOrders, .typeaheadOrderLabels, .createOrderDraftFromTemplate, .extractOrderFromImage, .updateOrderDraft, .deleteOrderDraft, .stageOrder, .updateOrderLabels, .updateOrderDepartments, .updateOrderShipperAccount, .updateOrderOffChrtReferenceId, .assignOrderOperators, .unassignOrderOperators, .addOrderStagingTaskList, .removeOrderStagingTaskList, .addTaskGroup, .setOrderTaskGroupOrdering, .addCargo, .cancelOrder, .undoCancelOrder, .readTaskGroupForProvider, .readTaskGroupForDriver, .readTaskGroupForShipper, .readTaskGroupTaskMiles, .readTaskGroupFlightLegs, .readFlightLegStatus, .readFlightLegTrack, .listTaskGroupsForProvider, .typeaheadTaskGroups, .listTaskGroupsForDriver, .listTaskGroupMessageThreadsForProvider, .listTaskGroupMessageDriversForProvider, .listTaskGroupMessageThreadsForDriver, .listTaskGroupMessageReadStates, .markTaskGroupMessagesRead, .addTask, .deleteTaskGroup, .setTaskGroupVehicleType, .setTaskGroupFlightInfo, .setTaskOrdering, .startTaskGroup, .addTaskGroupS3Object, .addTaskGroupMessage, .addTaskGroupExecutor, .removeTaskGroupExecutor, .updateTaskGroupDriver, .removeTaskGroupDriver, .listCargoOnFlightBookings, .createCargoOnFlightBooking, .listCargoOnFlightAirWaybills, .readTaskFlightInfo, .readTaskWaitTimeGeofence, .updateTaskOperations, .updateTaskComments, .updateTaskContacts, .deleteTask, .addTaskArtifact, .deleteTaskArtifact, .setTaskLocationFromContact, .stageTask, .completeTask, .attemptTask, .skipTask, .correctTaskCompletionTime, .correctTaskAttemptTime, .correctTaskSkipTime, .startTaskWaitTime, .endTaskWaitTime, .validateTaskWaitTime, .overrideTaskWaitTime, .updateTaskCustodyParties, .addTaskExecutorNote, .completeTaskArtifact, .skipTaskArtifact, .updateTaskArtifactCustodyParties, .addTaskArtifactScan, .deleteTaskArtifactScan, .addTaskArtifactS3Object, .duplicateCargo, .associateCargoWithTask, .unassociateCargoWithTask, .updateCargoDetails, .updateCargoAwbNumber, .deleteCargo, .readTaskGroupS3ObjectMetadata, .readTaskGroupS3Object, .deleteTaskGroupS3Object, .retryTaskGroupAudioTranscript, .readTaskArtifactS3ObjectMetadata, .readTaskArtifactS3Object, .deleteTaskArtifactS3Object, .setTaskArtifactS3ObjectAiImageDescription, .readCargoOnFlightBooking, .cancelCargoOnFlightBooking, .deleteCargoOnFlightBooking, .listCargoOnFlightBookingSearches, .readCargoOnFlightBookingSearch, .readCargoOnFlightAirWaybill, .createCargoOnFlightAirWaybill, .updateCargoOnFlightAirWaybill, .markCargoOnFlightAirWaybillsAccepted, .deleteCargoOnFlightAirWaybill, .listCargoOnFlightHouseAirWaybills, .readCargoOnFlightHouseAirWaybill, .createCargoOnFlightHouseAirWaybill, .updateCargoOnFlightHouseAirWaybill, .deleteCargoOnFlightHouseAirWaybill, .createOrderTemplate, .resolveOrderTemplateDate, .evaluateOrderTemplateCoreFeedback, .listOrderTemplates, .typeaheadOrderTemplates, .readOrderTemplate, .readOrderTemplateFeedback, .updateOrderTemplate, .replaceOrderTemplateCore, .deleteOrderTemplate, .archiveOrderTemplate, .unarchiveOrderTemplate, .addOrderTemplateCargo, .duplicateOrderTemplateCargo, .updateOrderTemplateCargo, .deleteOrderTemplateCargo, .reorderOrderTemplateCargos, .addOrderTemplateTaskGroup, .updateOrderTemplateTaskGroup, .deleteOrderTemplateTaskGroup, .reorderOrderTemplateTaskGroups, .addOrderTemplateTask, .updateOrderTemplateTask, .deleteOrderTemplateTask, .moveOrderTemplateTask, .reorderOrderTemplateTasks, .setOrderTemplateTaskCargoAssociations, .addOrderTemplateTaskArtifact, .updateOrderTemplateTaskArtifact, .deleteOrderTemplateTaskArtifact, .moveOrderTemplateTaskArtifact, .reorderOrderTemplateTaskArtifacts, .listOrgMembersAndDrivers, .listDrivers, .typeaheadDrivers, .createDriverForSelf, .createDriverForOrgMember, .listOrgDriverSelfReportedHoursAndMileage, .readDriverForCaller, .readDriver, .readDriverStats, .updateDriver, .clearDriverLastSeen, .setDriverAvailability, .setOperatorDriverAvailability, .setDriverAutoAssign, .archiveDriver, .unarchiveDriver, .listDriverComplianceDocuments, .createDriverComplianceDocument, .listDriverSelfReportedHoursAndMileage, .createDriverSelfReportedHoursAndMileage, .readDriverComplianceDocument, .updateDriverComplianceDocument, .addDriverComplianceDocumentS3Object, .readDriverComplianceDocumentS3ObjectMetadata, .readDriverComplianceDocumentS3Object, .deleteDriverComplianceDocumentS3Object, .readDriverSelfReportedHoursAndMileage, .updateDriverSelfReportedHoursAndMileage, .deleteDriverSelfReportedHoursAndMileage]

    public init(rawValue: String) {
        switch rawValue {
        case "readOrderForShipper": self = .readOrderForShipper
        case "readOrderForProvider": self = .readOrderForProvider
        case "validateOrderDraft": self = .validateOrderDraft
        case "readOrderFeedback": self = .readOrderFeedback
        case "readOrderSuggestedDepartment": self = .readOrderSuggestedDepartment
        case "listOrderEvents": self = .listOrderEvents
        case "readOrderEvent": self = .readOrderEvent
        case "listOrdersForShipper": self = .listOrdersForShipper
        case "listOrdersForProvider": self = .listOrdersForProvider
        case "countOrders": self = .countOrders
        case "typeaheadOrders": self = .typeaheadOrders
        case "typeaheadOrderLabels": self = .typeaheadOrderLabels
        case "createOrderDraftFromTemplate": self = .createOrderDraftFromTemplate
        case "extractOrderFromImage": self = .extractOrderFromImage
        case "updateOrderDraft": self = .updateOrderDraft
        case "deleteOrderDraft": self = .deleteOrderDraft
        case "stageOrder": self = .stageOrder
        case "updateOrderLabels": self = .updateOrderLabels
        case "updateOrderDepartments": self = .updateOrderDepartments
        case "updateOrderShipperAccount": self = .updateOrderShipperAccount
        case "updateOrderOffChrtReferenceId": self = .updateOrderOffChrtReferenceId
        case "assignOrderOperators": self = .assignOrderOperators
        case "unassignOrderOperators": self = .unassignOrderOperators
        case "addOrderStagingTaskList": self = .addOrderStagingTaskList
        case "removeOrderStagingTaskList": self = .removeOrderStagingTaskList
        case "addTaskGroup": self = .addTaskGroup
        case "setOrderTaskGroupOrdering": self = .setOrderTaskGroupOrdering
        case "addCargo": self = .addCargo
        case "cancelOrder": self = .cancelOrder
        case "undoCancelOrder": self = .undoCancelOrder
        case "readTaskGroupForProvider": self = .readTaskGroupForProvider
        case "readTaskGroupForDriver": self = .readTaskGroupForDriver
        case "readTaskGroupForShipper": self = .readTaskGroupForShipper
        case "readTaskGroupTaskMiles": self = .readTaskGroupTaskMiles
        case "readTaskGroupFlightLegs": self = .readTaskGroupFlightLegs
        case "readFlightLegStatus": self = .readFlightLegStatus
        case "readFlightLegTrack": self = .readFlightLegTrack
        case "listTaskGroupsForProvider": self = .listTaskGroupsForProvider
        case "typeaheadTaskGroups": self = .typeaheadTaskGroups
        case "listTaskGroupsForDriver": self = .listTaskGroupsForDriver
        case "listTaskGroupMessageThreadsForProvider": self = .listTaskGroupMessageThreadsForProvider
        case "listTaskGroupMessageDriversForProvider": self = .listTaskGroupMessageDriversForProvider
        case "listTaskGroupMessageThreadsForDriver": self = .listTaskGroupMessageThreadsForDriver
        case "listTaskGroupMessageReadStates": self = .listTaskGroupMessageReadStates
        case "markTaskGroupMessagesRead": self = .markTaskGroupMessagesRead
        case "addTask": self = .addTask
        case "deleteTaskGroup": self = .deleteTaskGroup
        case "setTaskGroupVehicleType": self = .setTaskGroupVehicleType
        case "setTaskGroupFlightInfo": self = .setTaskGroupFlightInfo
        case "setTaskOrdering": self = .setTaskOrdering
        case "startTaskGroup": self = .startTaskGroup
        case "addTaskGroupS3Object": self = .addTaskGroupS3Object
        case "addTaskGroupMessage": self = .addTaskGroupMessage
        case "addTaskGroupExecutor": self = .addTaskGroupExecutor
        case "removeTaskGroupExecutor": self = .removeTaskGroupExecutor
        case "updateTaskGroupDriver": self = .updateTaskGroupDriver
        case "removeTaskGroupDriver": self = .removeTaskGroupDriver
        case "listCargoOnFlightBookings": self = .listCargoOnFlightBookings
        case "createCargoOnFlightBooking": self = .createCargoOnFlightBooking
        case "listCargoOnFlightAirWaybills": self = .listCargoOnFlightAirWaybills
        case "readTaskFlightInfo": self = .readTaskFlightInfo
        case "readTaskWaitTimeGeofence": self = .readTaskWaitTimeGeofence
        case "updateTaskOperations": self = .updateTaskOperations
        case "updateTaskComments": self = .updateTaskComments
        case "updateTaskContacts": self = .updateTaskContacts
        case "deleteTask": self = .deleteTask
        case "addTaskArtifact": self = .addTaskArtifact
        case "deleteTaskArtifact": self = .deleteTaskArtifact
        case "setTaskLocationFromContact": self = .setTaskLocationFromContact
        case "stageTask": self = .stageTask
        case "completeTask": self = .completeTask
        case "attemptTask": self = .attemptTask
        case "skipTask": self = .skipTask
        case "correctTaskCompletionTime": self = .correctTaskCompletionTime
        case "correctTaskAttemptTime": self = .correctTaskAttemptTime
        case "correctTaskSkipTime": self = .correctTaskSkipTime
        case "startTaskWaitTime": self = .startTaskWaitTime
        case "endTaskWaitTime": self = .endTaskWaitTime
        case "validateTaskWaitTime": self = .validateTaskWaitTime
        case "overrideTaskWaitTime": self = .overrideTaskWaitTime
        case "updateTaskCustodyParties": self = .updateTaskCustodyParties
        case "addTaskExecutorNote": self = .addTaskExecutorNote
        case "completeTaskArtifact": self = .completeTaskArtifact
        case "skipTaskArtifact": self = .skipTaskArtifact
        case "updateTaskArtifactCustodyParties": self = .updateTaskArtifactCustodyParties
        case "addTaskArtifactScan": self = .addTaskArtifactScan
        case "deleteTaskArtifactScan": self = .deleteTaskArtifactScan
        case "addTaskArtifactS3Object": self = .addTaskArtifactS3Object
        case "duplicateCargo": self = .duplicateCargo
        case "associateCargoWithTask": self = .associateCargoWithTask
        case "unassociateCargoWithTask": self = .unassociateCargoWithTask
        case "updateCargoDetails": self = .updateCargoDetails
        case "updateCargoAwbNumber": self = .updateCargoAwbNumber
        case "deleteCargo": self = .deleteCargo
        case "readTaskGroupS3ObjectMetadata": self = .readTaskGroupS3ObjectMetadata
        case "readTaskGroupS3Object": self = .readTaskGroupS3Object
        case "deleteTaskGroupS3Object": self = .deleteTaskGroupS3Object
        case "retryTaskGroupAudioTranscript": self = .retryTaskGroupAudioTranscript
        case "readTaskArtifactS3ObjectMetadata": self = .readTaskArtifactS3ObjectMetadata
        case "readTaskArtifactS3Object": self = .readTaskArtifactS3Object
        case "deleteTaskArtifactS3Object": self = .deleteTaskArtifactS3Object
        case "setTaskArtifactS3ObjectAiImageDescription": self = .setTaskArtifactS3ObjectAiImageDescription
        case "readCargoOnFlightBooking": self = .readCargoOnFlightBooking
        case "cancelCargoOnFlightBooking": self = .cancelCargoOnFlightBooking
        case "deleteCargoOnFlightBooking": self = .deleteCargoOnFlightBooking
        case "listCargoOnFlightBookingSearches": self = .listCargoOnFlightBookingSearches
        case "readCargoOnFlightBookingSearch": self = .readCargoOnFlightBookingSearch
        case "readCargoOnFlightAirWaybill": self = .readCargoOnFlightAirWaybill
        case "createCargoOnFlightAirWaybill": self = .createCargoOnFlightAirWaybill
        case "updateCargoOnFlightAirWaybill": self = .updateCargoOnFlightAirWaybill
        case "markCargoOnFlightAirWaybillsAccepted": self = .markCargoOnFlightAirWaybillsAccepted
        case "deleteCargoOnFlightAirWaybill": self = .deleteCargoOnFlightAirWaybill
        case "listCargoOnFlightHouseAirWaybills": self = .listCargoOnFlightHouseAirWaybills
        case "readCargoOnFlightHouseAirWaybill": self = .readCargoOnFlightHouseAirWaybill
        case "createCargoOnFlightHouseAirWaybill": self = .createCargoOnFlightHouseAirWaybill
        case "updateCargoOnFlightHouseAirWaybill": self = .updateCargoOnFlightHouseAirWaybill
        case "deleteCargoOnFlightHouseAirWaybill": self = .deleteCargoOnFlightHouseAirWaybill
        case "createOrderTemplate": self = .createOrderTemplate
        case "resolveOrderTemplateDate": self = .resolveOrderTemplateDate
        case "evaluateOrderTemplateCoreFeedback": self = .evaluateOrderTemplateCoreFeedback
        case "listOrderTemplates": self = .listOrderTemplates
        case "typeaheadOrderTemplates": self = .typeaheadOrderTemplates
        case "readOrderTemplate": self = .readOrderTemplate
        case "readOrderTemplateFeedback": self = .readOrderTemplateFeedback
        case "updateOrderTemplate": self = .updateOrderTemplate
        case "replaceOrderTemplateCore": self = .replaceOrderTemplateCore
        case "deleteOrderTemplate": self = .deleteOrderTemplate
        case "archiveOrderTemplate": self = .archiveOrderTemplate
        case "unarchiveOrderTemplate": self = .unarchiveOrderTemplate
        case "addOrderTemplateCargo": self = .addOrderTemplateCargo
        case "duplicateOrderTemplateCargo": self = .duplicateOrderTemplateCargo
        case "updateOrderTemplateCargo": self = .updateOrderTemplateCargo
        case "deleteOrderTemplateCargo": self = .deleteOrderTemplateCargo
        case "reorderOrderTemplateCargos": self = .reorderOrderTemplateCargos
        case "addOrderTemplateTaskGroup": self = .addOrderTemplateTaskGroup
        case "updateOrderTemplateTaskGroup": self = .updateOrderTemplateTaskGroup
        case "deleteOrderTemplateTaskGroup": self = .deleteOrderTemplateTaskGroup
        case "reorderOrderTemplateTaskGroups": self = .reorderOrderTemplateTaskGroups
        case "addOrderTemplateTask": self = .addOrderTemplateTask
        case "updateOrderTemplateTask": self = .updateOrderTemplateTask
        case "deleteOrderTemplateTask": self = .deleteOrderTemplateTask
        case "moveOrderTemplateTask": self = .moveOrderTemplateTask
        case "reorderOrderTemplateTasks": self = .reorderOrderTemplateTasks
        case "setOrderTemplateTaskCargoAssociations": self = .setOrderTemplateTaskCargoAssociations
        case "addOrderTemplateTaskArtifact": self = .addOrderTemplateTaskArtifact
        case "updateOrderTemplateTaskArtifact": self = .updateOrderTemplateTaskArtifact
        case "deleteOrderTemplateTaskArtifact": self = .deleteOrderTemplateTaskArtifact
        case "moveOrderTemplateTaskArtifact": self = .moveOrderTemplateTaskArtifact
        case "reorderOrderTemplateTaskArtifacts": self = .reorderOrderTemplateTaskArtifacts
        case "listOrgMembersAndDrivers": self = .listOrgMembersAndDrivers
        case "listDrivers": self = .listDrivers
        case "typeaheadDrivers": self = .typeaheadDrivers
        case "createDriverForSelf": self = .createDriverForSelf
        case "createDriverForOrgMember": self = .createDriverForOrgMember
        case "listOrgDriverSelfReportedHoursAndMileage": self = .listOrgDriverSelfReportedHoursAndMileage
        case "readDriverForCaller": self = .readDriverForCaller
        case "readDriver": self = .readDriver
        case "readDriverStats": self = .readDriverStats
        case "updateDriver": self = .updateDriver
        case "clearDriverLastSeen": self = .clearDriverLastSeen
        case "setDriverAvailability": self = .setDriverAvailability
        case "setOperatorDriverAvailability": self = .setOperatorDriverAvailability
        case "setDriverAutoAssign": self = .setDriverAutoAssign
        case "archiveDriver": self = .archiveDriver
        case "unarchiveDriver": self = .unarchiveDriver
        case "listDriverComplianceDocuments": self = .listDriverComplianceDocuments
        case "createDriverComplianceDocument": self = .createDriverComplianceDocument
        case "listDriverSelfReportedHoursAndMileage": self = .listDriverSelfReportedHoursAndMileage
        case "createDriverSelfReportedHoursAndMileage": self = .createDriverSelfReportedHoursAndMileage
        case "readDriverComplianceDocument": self = .readDriverComplianceDocument
        case "updateDriverComplianceDocument": self = .updateDriverComplianceDocument
        case "addDriverComplianceDocumentS3Object": self = .addDriverComplianceDocumentS3Object
        case "readDriverComplianceDocumentS3ObjectMetadata": self = .readDriverComplianceDocumentS3ObjectMetadata
        case "readDriverComplianceDocumentS3Object": self = .readDriverComplianceDocumentS3Object
        case "deleteDriverComplianceDocumentS3Object": self = .deleteDriverComplianceDocumentS3Object
        case "readDriverSelfReportedHoursAndMileage": self = .readDriverSelfReportedHoursAndMileage
        case "updateDriverSelfReportedHoursAndMileage": self = .updateDriverSelfReportedHoursAndMileage
        case "deleteDriverSelfReportedHoursAndMileage": self = .deleteDriverSelfReportedHoursAndMileage
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .readOrderForShipper: return "readOrderForShipper"
        case .readOrderForProvider: return "readOrderForProvider"
        case .validateOrderDraft: return "validateOrderDraft"
        case .readOrderFeedback: return "readOrderFeedback"
        case .readOrderSuggestedDepartment: return "readOrderSuggestedDepartment"
        case .listOrderEvents: return "listOrderEvents"
        case .readOrderEvent: return "readOrderEvent"
        case .listOrdersForShipper: return "listOrdersForShipper"
        case .listOrdersForProvider: return "listOrdersForProvider"
        case .countOrders: return "countOrders"
        case .typeaheadOrders: return "typeaheadOrders"
        case .typeaheadOrderLabels: return "typeaheadOrderLabels"
        case .createOrderDraftFromTemplate: return "createOrderDraftFromTemplate"
        case .extractOrderFromImage: return "extractOrderFromImage"
        case .updateOrderDraft: return "updateOrderDraft"
        case .deleteOrderDraft: return "deleteOrderDraft"
        case .stageOrder: return "stageOrder"
        case .updateOrderLabels: return "updateOrderLabels"
        case .updateOrderDepartments: return "updateOrderDepartments"
        case .updateOrderShipperAccount: return "updateOrderShipperAccount"
        case .updateOrderOffChrtReferenceId: return "updateOrderOffChrtReferenceId"
        case .assignOrderOperators: return "assignOrderOperators"
        case .unassignOrderOperators: return "unassignOrderOperators"
        case .addOrderStagingTaskList: return "addOrderStagingTaskList"
        case .removeOrderStagingTaskList: return "removeOrderStagingTaskList"
        case .addTaskGroup: return "addTaskGroup"
        case .setOrderTaskGroupOrdering: return "setOrderTaskGroupOrdering"
        case .addCargo: return "addCargo"
        case .cancelOrder: return "cancelOrder"
        case .undoCancelOrder: return "undoCancelOrder"
        case .readTaskGroupForProvider: return "readTaskGroupForProvider"
        case .readTaskGroupForDriver: return "readTaskGroupForDriver"
        case .readTaskGroupForShipper: return "readTaskGroupForShipper"
        case .readTaskGroupTaskMiles: return "readTaskGroupTaskMiles"
        case .readTaskGroupFlightLegs: return "readTaskGroupFlightLegs"
        case .readFlightLegStatus: return "readFlightLegStatus"
        case .readFlightLegTrack: return "readFlightLegTrack"
        case .listTaskGroupsForProvider: return "listTaskGroupsForProvider"
        case .typeaheadTaskGroups: return "typeaheadTaskGroups"
        case .listTaskGroupsForDriver: return "listTaskGroupsForDriver"
        case .listTaskGroupMessageThreadsForProvider: return "listTaskGroupMessageThreadsForProvider"
        case .listTaskGroupMessageDriversForProvider: return "listTaskGroupMessageDriversForProvider"
        case .listTaskGroupMessageThreadsForDriver: return "listTaskGroupMessageThreadsForDriver"
        case .listTaskGroupMessageReadStates: return "listTaskGroupMessageReadStates"
        case .markTaskGroupMessagesRead: return "markTaskGroupMessagesRead"
        case .addTask: return "addTask"
        case .deleteTaskGroup: return "deleteTaskGroup"
        case .setTaskGroupVehicleType: return "setTaskGroupVehicleType"
        case .setTaskGroupFlightInfo: return "setTaskGroupFlightInfo"
        case .setTaskOrdering: return "setTaskOrdering"
        case .startTaskGroup: return "startTaskGroup"
        case .addTaskGroupS3Object: return "addTaskGroupS3Object"
        case .addTaskGroupMessage: return "addTaskGroupMessage"
        case .addTaskGroupExecutor: return "addTaskGroupExecutor"
        case .removeTaskGroupExecutor: return "removeTaskGroupExecutor"
        case .updateTaskGroupDriver: return "updateTaskGroupDriver"
        case .removeTaskGroupDriver: return "removeTaskGroupDriver"
        case .listCargoOnFlightBookings: return "listCargoOnFlightBookings"
        case .createCargoOnFlightBooking: return "createCargoOnFlightBooking"
        case .listCargoOnFlightAirWaybills: return "listCargoOnFlightAirWaybills"
        case .readTaskFlightInfo: return "readTaskFlightInfo"
        case .readTaskWaitTimeGeofence: return "readTaskWaitTimeGeofence"
        case .updateTaskOperations: return "updateTaskOperations"
        case .updateTaskComments: return "updateTaskComments"
        case .updateTaskContacts: return "updateTaskContacts"
        case .deleteTask: return "deleteTask"
        case .addTaskArtifact: return "addTaskArtifact"
        case .deleteTaskArtifact: return "deleteTaskArtifact"
        case .setTaskLocationFromContact: return "setTaskLocationFromContact"
        case .stageTask: return "stageTask"
        case .completeTask: return "completeTask"
        case .attemptTask: return "attemptTask"
        case .skipTask: return "skipTask"
        case .correctTaskCompletionTime: return "correctTaskCompletionTime"
        case .correctTaskAttemptTime: return "correctTaskAttemptTime"
        case .correctTaskSkipTime: return "correctTaskSkipTime"
        case .startTaskWaitTime: return "startTaskWaitTime"
        case .endTaskWaitTime: return "endTaskWaitTime"
        case .validateTaskWaitTime: return "validateTaskWaitTime"
        case .overrideTaskWaitTime: return "overrideTaskWaitTime"
        case .updateTaskCustodyParties: return "updateTaskCustodyParties"
        case .addTaskExecutorNote: return "addTaskExecutorNote"
        case .completeTaskArtifact: return "completeTaskArtifact"
        case .skipTaskArtifact: return "skipTaskArtifact"
        case .updateTaskArtifactCustodyParties: return "updateTaskArtifactCustodyParties"
        case .addTaskArtifactScan: return "addTaskArtifactScan"
        case .deleteTaskArtifactScan: return "deleteTaskArtifactScan"
        case .addTaskArtifactS3Object: return "addTaskArtifactS3Object"
        case .duplicateCargo: return "duplicateCargo"
        case .associateCargoWithTask: return "associateCargoWithTask"
        case .unassociateCargoWithTask: return "unassociateCargoWithTask"
        case .updateCargoDetails: return "updateCargoDetails"
        case .updateCargoAwbNumber: return "updateCargoAwbNumber"
        case .deleteCargo: return "deleteCargo"
        case .readTaskGroupS3ObjectMetadata: return "readTaskGroupS3ObjectMetadata"
        case .readTaskGroupS3Object: return "readTaskGroupS3Object"
        case .deleteTaskGroupS3Object: return "deleteTaskGroupS3Object"
        case .retryTaskGroupAudioTranscript: return "retryTaskGroupAudioTranscript"
        case .readTaskArtifactS3ObjectMetadata: return "readTaskArtifactS3ObjectMetadata"
        case .readTaskArtifactS3Object: return "readTaskArtifactS3Object"
        case .deleteTaskArtifactS3Object: return "deleteTaskArtifactS3Object"
        case .setTaskArtifactS3ObjectAiImageDescription: return "setTaskArtifactS3ObjectAiImageDescription"
        case .readCargoOnFlightBooking: return "readCargoOnFlightBooking"
        case .cancelCargoOnFlightBooking: return "cancelCargoOnFlightBooking"
        case .deleteCargoOnFlightBooking: return "deleteCargoOnFlightBooking"
        case .listCargoOnFlightBookingSearches: return "listCargoOnFlightBookingSearches"
        case .readCargoOnFlightBookingSearch: return "readCargoOnFlightBookingSearch"
        case .readCargoOnFlightAirWaybill: return "readCargoOnFlightAirWaybill"
        case .createCargoOnFlightAirWaybill: return "createCargoOnFlightAirWaybill"
        case .updateCargoOnFlightAirWaybill: return "updateCargoOnFlightAirWaybill"
        case .markCargoOnFlightAirWaybillsAccepted: return "markCargoOnFlightAirWaybillsAccepted"
        case .deleteCargoOnFlightAirWaybill: return "deleteCargoOnFlightAirWaybill"
        case .listCargoOnFlightHouseAirWaybills: return "listCargoOnFlightHouseAirWaybills"
        case .readCargoOnFlightHouseAirWaybill: return "readCargoOnFlightHouseAirWaybill"
        case .createCargoOnFlightHouseAirWaybill: return "createCargoOnFlightHouseAirWaybill"
        case .updateCargoOnFlightHouseAirWaybill: return "updateCargoOnFlightHouseAirWaybill"
        case .deleteCargoOnFlightHouseAirWaybill: return "deleteCargoOnFlightHouseAirWaybill"
        case .createOrderTemplate: return "createOrderTemplate"
        case .resolveOrderTemplateDate: return "resolveOrderTemplateDate"
        case .evaluateOrderTemplateCoreFeedback: return "evaluateOrderTemplateCoreFeedback"
        case .listOrderTemplates: return "listOrderTemplates"
        case .typeaheadOrderTemplates: return "typeaheadOrderTemplates"
        case .readOrderTemplate: return "readOrderTemplate"
        case .readOrderTemplateFeedback: return "readOrderTemplateFeedback"
        case .updateOrderTemplate: return "updateOrderTemplate"
        case .replaceOrderTemplateCore: return "replaceOrderTemplateCore"
        case .deleteOrderTemplate: return "deleteOrderTemplate"
        case .archiveOrderTemplate: return "archiveOrderTemplate"
        case .unarchiveOrderTemplate: return "unarchiveOrderTemplate"
        case .addOrderTemplateCargo: return "addOrderTemplateCargo"
        case .duplicateOrderTemplateCargo: return "duplicateOrderTemplateCargo"
        case .updateOrderTemplateCargo: return "updateOrderTemplateCargo"
        case .deleteOrderTemplateCargo: return "deleteOrderTemplateCargo"
        case .reorderOrderTemplateCargos: return "reorderOrderTemplateCargos"
        case .addOrderTemplateTaskGroup: return "addOrderTemplateTaskGroup"
        case .updateOrderTemplateTaskGroup: return "updateOrderTemplateTaskGroup"
        case .deleteOrderTemplateTaskGroup: return "deleteOrderTemplateTaskGroup"
        case .reorderOrderTemplateTaskGroups: return "reorderOrderTemplateTaskGroups"
        case .addOrderTemplateTask: return "addOrderTemplateTask"
        case .updateOrderTemplateTask: return "updateOrderTemplateTask"
        case .deleteOrderTemplateTask: return "deleteOrderTemplateTask"
        case .moveOrderTemplateTask: return "moveOrderTemplateTask"
        case .reorderOrderTemplateTasks: return "reorderOrderTemplateTasks"
        case .setOrderTemplateTaskCargoAssociations: return "setOrderTemplateTaskCargoAssociations"
        case .addOrderTemplateTaskArtifact: return "addOrderTemplateTaskArtifact"
        case .updateOrderTemplateTaskArtifact: return "updateOrderTemplateTaskArtifact"
        case .deleteOrderTemplateTaskArtifact: return "deleteOrderTemplateTaskArtifact"
        case .moveOrderTemplateTaskArtifact: return "moveOrderTemplateTaskArtifact"
        case .reorderOrderTemplateTaskArtifacts: return "reorderOrderTemplateTaskArtifacts"
        case .listOrgMembersAndDrivers: return "listOrgMembersAndDrivers"
        case .listDrivers: return "listDrivers"
        case .typeaheadDrivers: return "typeaheadDrivers"
        case .createDriverForSelf: return "createDriverForSelf"
        case .createDriverForOrgMember: return "createDriverForOrgMember"
        case .listOrgDriverSelfReportedHoursAndMileage: return "listOrgDriverSelfReportedHoursAndMileage"
        case .readDriverForCaller: return "readDriverForCaller"
        case .readDriver: return "readDriver"
        case .readDriverStats: return "readDriverStats"
        case .updateDriver: return "updateDriver"
        case .clearDriverLastSeen: return "clearDriverLastSeen"
        case .setDriverAvailability: return "setDriverAvailability"
        case .setOperatorDriverAvailability: return "setOperatorDriverAvailability"
        case .setDriverAutoAssign: return "setDriverAutoAssign"
        case .archiveDriver: return "archiveDriver"
        case .unarchiveDriver: return "unarchiveDriver"
        case .listDriverComplianceDocuments: return "listDriverComplianceDocuments"
        case .createDriverComplianceDocument: return "createDriverComplianceDocument"
        case .listDriverSelfReportedHoursAndMileage: return "listDriverSelfReportedHoursAndMileage"
        case .createDriverSelfReportedHoursAndMileage: return "createDriverSelfReportedHoursAndMileage"
        case .readDriverComplianceDocument: return "readDriverComplianceDocument"
        case .updateDriverComplianceDocument: return "updateDriverComplianceDocument"
        case .addDriverComplianceDocumentS3Object: return "addDriverComplianceDocumentS3Object"
        case .readDriverComplianceDocumentS3ObjectMetadata: return "readDriverComplianceDocumentS3ObjectMetadata"
        case .readDriverComplianceDocumentS3Object: return "readDriverComplianceDocumentS3Object"
        case .deleteDriverComplianceDocumentS3Object: return "deleteDriverComplianceDocumentS3Object"
        case .readDriverSelfReportedHoursAndMileage: return "readDriverSelfReportedHoursAndMileage"
        case .updateDriverSelfReportedHoursAndMileage: return "updateDriverSelfReportedHoursAndMileage"
        case .deleteDriverSelfReportedHoursAndMileage: return "deleteDriverSelfReportedHoursAndMileage"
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