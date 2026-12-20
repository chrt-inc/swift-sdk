import Foundation

public enum OrgsActionEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case readOrgPrivateData
    case readOrgIac
    case updateOrgPrivateData
    case listOrgComplianceDocuments
    case createOrgComplianceDocument
    case readOrgComplianceDocument
    case updateOrgComplianceDocument
    case addOrgComplianceDocumentS3Object
    case readOrgComplianceDocumentS3ObjectMetadata
    case readOrgComplianceDocumentS3Object
    case deleteOrgComplianceDocumentS3Object
    case listContacts
    case typeaheadContacts
    case createContact
    case listAccounts
    case typeaheadAccounts
    case createAccount
    case readContact
    case updateContact
    case addContactAccount
    case removeContactAccount
    case deleteContact
    case readAccount
    case updateAccount
    case listAirWaybillStockNumbers
    case summarizeAirWaybillStockNumbers
    case addAirWaybillStockNumber
    case listIataCassOffices
    case listAirlineCargoAccounts
    case markAirWaybillStockNumberUsed
    case voidAirWaybillStockNumber
    case markAirWaybillStockNumberAvailable
    case deleteAirWaybillStockNumber
    case readIataCassOffice
    case updateIataCassOffice
    case archiveIataCassOffice
    case updateAirlineCargoAccount
    case archiveAirlineCargoAccount
    case listCounterpartyOrgData
    case createCounterpartyOrgData
    case listOffChrtOrgData
    case typeaheadOffChrtOrgData
    case createOffChrtOrgData
    case readCounterpartyOrgData
    case updateCounterpartyOrgData
    case readOffChrtOrgData
    case updateOffChrtOrgData
    case readOwnOrgPublicData
    case updateOrgPublicData
    case addOrgProfileS3Object
    case deleteOrgProfileS3Object
    case listOrgMembers
    case typeaheadOrgMembers
    case readStripeConnectAccountId
    case listShippersForCoordinator
    case listCoordinatorsForShipper
    case listCoordinatorsForExecutor
    case listExecutorsForCoordinator
    case geoSearchExecutorsForCoordinator
    case typeaheadCoordinators
    case typeaheadShippers
    case typeaheadExecutors
    case createConnectionToProvider
    case createConnectionToShipper
    case setShipperCoordinatorDefaultDepartment
    case setShipperCoordinatorKnownShipper
    case setCoordinatorExecutorAutoAssign
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.readOrgPrivateData, .readOrgIac, .updateOrgPrivateData, .listOrgComplianceDocuments, .createOrgComplianceDocument, .readOrgComplianceDocument, .updateOrgComplianceDocument, .addOrgComplianceDocumentS3Object, .readOrgComplianceDocumentS3ObjectMetadata, .readOrgComplianceDocumentS3Object, .deleteOrgComplianceDocumentS3Object, .listContacts, .typeaheadContacts, .createContact, .listAccounts, .typeaheadAccounts, .createAccount, .readContact, .updateContact, .addContactAccount, .removeContactAccount, .deleteContact, .readAccount, .updateAccount, .listAirWaybillStockNumbers, .summarizeAirWaybillStockNumbers, .addAirWaybillStockNumber, .listIataCassOffices, .listAirlineCargoAccounts, .markAirWaybillStockNumberUsed, .voidAirWaybillStockNumber, .markAirWaybillStockNumberAvailable, .deleteAirWaybillStockNumber, .readIataCassOffice, .updateIataCassOffice, .archiveIataCassOffice, .updateAirlineCargoAccount, .archiveAirlineCargoAccount, .listCounterpartyOrgData, .createCounterpartyOrgData, .listOffChrtOrgData, .typeaheadOffChrtOrgData, .createOffChrtOrgData, .readCounterpartyOrgData, .updateCounterpartyOrgData, .readOffChrtOrgData, .updateOffChrtOrgData, .readOwnOrgPublicData, .updateOrgPublicData, .addOrgProfileS3Object, .deleteOrgProfileS3Object, .listOrgMembers, .typeaheadOrgMembers, .readStripeConnectAccountId, .listShippersForCoordinator, .listCoordinatorsForShipper, .listCoordinatorsForExecutor, .listExecutorsForCoordinator, .geoSearchExecutorsForCoordinator, .typeaheadCoordinators, .typeaheadShippers, .typeaheadExecutors, .createConnectionToProvider, .createConnectionToShipper, .setShipperCoordinatorDefaultDepartment, .setShipperCoordinatorKnownShipper, .setCoordinatorExecutorAutoAssign]

    public init(rawValue: String) {
        switch rawValue {
        case "readOrgPrivateData": self = .readOrgPrivateData
        case "readOrgIac": self = .readOrgIac
        case "updateOrgPrivateData": self = .updateOrgPrivateData
        case "listOrgComplianceDocuments": self = .listOrgComplianceDocuments
        case "createOrgComplianceDocument": self = .createOrgComplianceDocument
        case "readOrgComplianceDocument": self = .readOrgComplianceDocument
        case "updateOrgComplianceDocument": self = .updateOrgComplianceDocument
        case "addOrgComplianceDocumentS3Object": self = .addOrgComplianceDocumentS3Object
        case "readOrgComplianceDocumentS3ObjectMetadata": self = .readOrgComplianceDocumentS3ObjectMetadata
        case "readOrgComplianceDocumentS3Object": self = .readOrgComplianceDocumentS3Object
        case "deleteOrgComplianceDocumentS3Object": self = .deleteOrgComplianceDocumentS3Object
        case "listContacts": self = .listContacts
        case "typeaheadContacts": self = .typeaheadContacts
        case "createContact": self = .createContact
        case "listAccounts": self = .listAccounts
        case "typeaheadAccounts": self = .typeaheadAccounts
        case "createAccount": self = .createAccount
        case "readContact": self = .readContact
        case "updateContact": self = .updateContact
        case "addContactAccount": self = .addContactAccount
        case "removeContactAccount": self = .removeContactAccount
        case "deleteContact": self = .deleteContact
        case "readAccount": self = .readAccount
        case "updateAccount": self = .updateAccount
        case "listAirWaybillStockNumbers": self = .listAirWaybillStockNumbers
        case "summarizeAirWaybillStockNumbers": self = .summarizeAirWaybillStockNumbers
        case "addAirWaybillStockNumber": self = .addAirWaybillStockNumber
        case "listIataCassOffices": self = .listIataCassOffices
        case "listAirlineCargoAccounts": self = .listAirlineCargoAccounts
        case "markAirWaybillStockNumberUsed": self = .markAirWaybillStockNumberUsed
        case "voidAirWaybillStockNumber": self = .voidAirWaybillStockNumber
        case "markAirWaybillStockNumberAvailable": self = .markAirWaybillStockNumberAvailable
        case "deleteAirWaybillStockNumber": self = .deleteAirWaybillStockNumber
        case "readIataCassOffice": self = .readIataCassOffice
        case "updateIataCassOffice": self = .updateIataCassOffice
        case "archiveIataCassOffice": self = .archiveIataCassOffice
        case "updateAirlineCargoAccount": self = .updateAirlineCargoAccount
        case "archiveAirlineCargoAccount": self = .archiveAirlineCargoAccount
        case "listCounterpartyOrgData": self = .listCounterpartyOrgData
        case "createCounterpartyOrgData": self = .createCounterpartyOrgData
        case "listOffChrtOrgData": self = .listOffChrtOrgData
        case "typeaheadOffChrtOrgData": self = .typeaheadOffChrtOrgData
        case "createOffChrtOrgData": self = .createOffChrtOrgData
        case "readCounterpartyOrgData": self = .readCounterpartyOrgData
        case "updateCounterpartyOrgData": self = .updateCounterpartyOrgData
        case "readOffChrtOrgData": self = .readOffChrtOrgData
        case "updateOffChrtOrgData": self = .updateOffChrtOrgData
        case "readOwnOrgPublicData": self = .readOwnOrgPublicData
        case "updateOrgPublicData": self = .updateOrgPublicData
        case "addOrgProfileS3Object": self = .addOrgProfileS3Object
        case "deleteOrgProfileS3Object": self = .deleteOrgProfileS3Object
        case "listOrgMembers": self = .listOrgMembers
        case "typeaheadOrgMembers": self = .typeaheadOrgMembers
        case "readStripeConnectAccountId": self = .readStripeConnectAccountId
        case "listShippersForCoordinator": self = .listShippersForCoordinator
        case "listCoordinatorsForShipper": self = .listCoordinatorsForShipper
        case "listCoordinatorsForExecutor": self = .listCoordinatorsForExecutor
        case "listExecutorsForCoordinator": self = .listExecutorsForCoordinator
        case "geoSearchExecutorsForCoordinator": self = .geoSearchExecutorsForCoordinator
        case "typeaheadCoordinators": self = .typeaheadCoordinators
        case "typeaheadShippers": self = .typeaheadShippers
        case "typeaheadExecutors": self = .typeaheadExecutors
        case "createConnectionToProvider": self = .createConnectionToProvider
        case "createConnectionToShipper": self = .createConnectionToShipper
        case "setShipperCoordinatorDefaultDepartment": self = .setShipperCoordinatorDefaultDepartment
        case "setShipperCoordinatorKnownShipper": self = .setShipperCoordinatorKnownShipper
        case "setCoordinatorExecutorAutoAssign": self = .setCoordinatorExecutorAutoAssign
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .readOrgPrivateData: return "readOrgPrivateData"
        case .readOrgIac: return "readOrgIac"
        case .updateOrgPrivateData: return "updateOrgPrivateData"
        case .listOrgComplianceDocuments: return "listOrgComplianceDocuments"
        case .createOrgComplianceDocument: return "createOrgComplianceDocument"
        case .readOrgComplianceDocument: return "readOrgComplianceDocument"
        case .updateOrgComplianceDocument: return "updateOrgComplianceDocument"
        case .addOrgComplianceDocumentS3Object: return "addOrgComplianceDocumentS3Object"
        case .readOrgComplianceDocumentS3ObjectMetadata: return "readOrgComplianceDocumentS3ObjectMetadata"
        case .readOrgComplianceDocumentS3Object: return "readOrgComplianceDocumentS3Object"
        case .deleteOrgComplianceDocumentS3Object: return "deleteOrgComplianceDocumentS3Object"
        case .listContacts: return "listContacts"
        case .typeaheadContacts: return "typeaheadContacts"
        case .createContact: return "createContact"
        case .listAccounts: return "listAccounts"
        case .typeaheadAccounts: return "typeaheadAccounts"
        case .createAccount: return "createAccount"
        case .readContact: return "readContact"
        case .updateContact: return "updateContact"
        case .addContactAccount: return "addContactAccount"
        case .removeContactAccount: return "removeContactAccount"
        case .deleteContact: return "deleteContact"
        case .readAccount: return "readAccount"
        case .updateAccount: return "updateAccount"
        case .listAirWaybillStockNumbers: return "listAirWaybillStockNumbers"
        case .summarizeAirWaybillStockNumbers: return "summarizeAirWaybillStockNumbers"
        case .addAirWaybillStockNumber: return "addAirWaybillStockNumber"
        case .listIataCassOffices: return "listIataCassOffices"
        case .listAirlineCargoAccounts: return "listAirlineCargoAccounts"
        case .markAirWaybillStockNumberUsed: return "markAirWaybillStockNumberUsed"
        case .voidAirWaybillStockNumber: return "voidAirWaybillStockNumber"
        case .markAirWaybillStockNumberAvailable: return "markAirWaybillStockNumberAvailable"
        case .deleteAirWaybillStockNumber: return "deleteAirWaybillStockNumber"
        case .readIataCassOffice: return "readIataCassOffice"
        case .updateIataCassOffice: return "updateIataCassOffice"
        case .archiveIataCassOffice: return "archiveIataCassOffice"
        case .updateAirlineCargoAccount: return "updateAirlineCargoAccount"
        case .archiveAirlineCargoAccount: return "archiveAirlineCargoAccount"
        case .listCounterpartyOrgData: return "listCounterpartyOrgData"
        case .createCounterpartyOrgData: return "createCounterpartyOrgData"
        case .listOffChrtOrgData: return "listOffChrtOrgData"
        case .typeaheadOffChrtOrgData: return "typeaheadOffChrtOrgData"
        case .createOffChrtOrgData: return "createOffChrtOrgData"
        case .readCounterpartyOrgData: return "readCounterpartyOrgData"
        case .updateCounterpartyOrgData: return "updateCounterpartyOrgData"
        case .readOffChrtOrgData: return "readOffChrtOrgData"
        case .updateOffChrtOrgData: return "updateOffChrtOrgData"
        case .readOwnOrgPublicData: return "readOwnOrgPublicData"
        case .updateOrgPublicData: return "updateOrgPublicData"
        case .addOrgProfileS3Object: return "addOrgProfileS3Object"
        case .deleteOrgProfileS3Object: return "deleteOrgProfileS3Object"
        case .listOrgMembers: return "listOrgMembers"
        case .typeaheadOrgMembers: return "typeaheadOrgMembers"
        case .readStripeConnectAccountId: return "readStripeConnectAccountId"
        case .listShippersForCoordinator: return "listShippersForCoordinator"
        case .listCoordinatorsForShipper: return "listCoordinatorsForShipper"
        case .listCoordinatorsForExecutor: return "listCoordinatorsForExecutor"
        case .listExecutorsForCoordinator: return "listExecutorsForCoordinator"
        case .geoSearchExecutorsForCoordinator: return "geoSearchExecutorsForCoordinator"
        case .typeaheadCoordinators: return "typeaheadCoordinators"
        case .typeaheadShippers: return "typeaheadShippers"
        case .typeaheadExecutors: return "typeaheadExecutors"
        case .createConnectionToProvider: return "createConnectionToProvider"
        case .createConnectionToShipper: return "createConnectionToShipper"
        case .setShipperCoordinatorDefaultDepartment: return "setShipperCoordinatorDefaultDepartment"
        case .setShipperCoordinatorKnownShipper: return "setShipperCoordinatorKnownShipper"
        case .setCoordinatorExecutorAutoAssign: return "setCoordinatorExecutorAutoAssign"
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