import Foundation

public enum ListingActionEnum: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case listListingsByOrg
    case listListingsForProviderBidder
    case listBidThreadsForProviderBidder
    case listDriverBiddingGroups
    case createDriverBiddingGroup
    case listOrgBiddingGroups
    case createOrgBiddingGroup
    case createProviderListing
    case createDriverListing
    case listListingsByTaskGroup
    case listListingsForDriverBidder
    case listBidThreadsForDriverBidder
    case readListingForLister
    case listBidThreadsForListing
    case updateListing
    case addProviderParticipants
    case addDriverParticipants
    case removeProviderParticipants
    case removeDriverParticipants
    case cancelListing
    case recordOffChrtProviderBid
    case readListingForBidder
    case createBidThread
    case readBidThread
    case counterBidThread
    case acceptBidThread
    case denyBidThread
    case withdrawBidThread
    case confirmBidThreadAccept
    case readOrgBiddingGroup
    case updateOrgBiddingGroupName
    case addOrgBiddingGroupProvider
    case removeOrgBiddingGroupProvider
    case addOrgBiddingGroupOffChrtProvider
    case removeOrgBiddingGroupOffChrtProvider
    case deleteOrgBiddingGroup
    case readDriverBiddingGroup
    case updateDriverBiddingGroupName
    case addDriverBiddingGroupMember
    case removeDriverBiddingGroupMember
    case deleteDriverBiddingGroup
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.listListingsByOrg, .listListingsForProviderBidder, .listBidThreadsForProviderBidder, .listDriverBiddingGroups, .createDriverBiddingGroup, .listOrgBiddingGroups, .createOrgBiddingGroup, .createProviderListing, .createDriverListing, .listListingsByTaskGroup, .listListingsForDriverBidder, .listBidThreadsForDriverBidder, .readListingForLister, .listBidThreadsForListing, .updateListing, .addProviderParticipants, .addDriverParticipants, .removeProviderParticipants, .removeDriverParticipants, .cancelListing, .recordOffChrtProviderBid, .readListingForBidder, .createBidThread, .readBidThread, .counterBidThread, .acceptBidThread, .denyBidThread, .withdrawBidThread, .confirmBidThreadAccept, .readOrgBiddingGroup, .updateOrgBiddingGroupName, .addOrgBiddingGroupProvider, .removeOrgBiddingGroupProvider, .addOrgBiddingGroupOffChrtProvider, .removeOrgBiddingGroupOffChrtProvider, .deleteOrgBiddingGroup, .readDriverBiddingGroup, .updateDriverBiddingGroupName, .addDriverBiddingGroupMember, .removeDriverBiddingGroupMember, .deleteDriverBiddingGroup]

    public init(rawValue: String) {
        switch rawValue {
        case "listListingsByOrg": self = .listListingsByOrg
        case "listListingsForProviderBidder": self = .listListingsForProviderBidder
        case "listBidThreadsForProviderBidder": self = .listBidThreadsForProviderBidder
        case "listDriverBiddingGroups": self = .listDriverBiddingGroups
        case "createDriverBiddingGroup": self = .createDriverBiddingGroup
        case "listOrgBiddingGroups": self = .listOrgBiddingGroups
        case "createOrgBiddingGroup": self = .createOrgBiddingGroup
        case "createProviderListing": self = .createProviderListing
        case "createDriverListing": self = .createDriverListing
        case "listListingsByTaskGroup": self = .listListingsByTaskGroup
        case "listListingsForDriverBidder": self = .listListingsForDriverBidder
        case "listBidThreadsForDriverBidder": self = .listBidThreadsForDriverBidder
        case "readListingForLister": self = .readListingForLister
        case "listBidThreadsForListing": self = .listBidThreadsForListing
        case "updateListing": self = .updateListing
        case "addProviderParticipants": self = .addProviderParticipants
        case "addDriverParticipants": self = .addDriverParticipants
        case "removeProviderParticipants": self = .removeProviderParticipants
        case "removeDriverParticipants": self = .removeDriverParticipants
        case "cancelListing": self = .cancelListing
        case "recordOffChrtProviderBid": self = .recordOffChrtProviderBid
        case "readListingForBidder": self = .readListingForBidder
        case "createBidThread": self = .createBidThread
        case "readBidThread": self = .readBidThread
        case "counterBidThread": self = .counterBidThread
        case "acceptBidThread": self = .acceptBidThread
        case "denyBidThread": self = .denyBidThread
        case "withdrawBidThread": self = .withdrawBidThread
        case "confirmBidThreadAccept": self = .confirmBidThreadAccept
        case "readOrgBiddingGroup": self = .readOrgBiddingGroup
        case "updateOrgBiddingGroupName": self = .updateOrgBiddingGroupName
        case "addOrgBiddingGroupProvider": self = .addOrgBiddingGroupProvider
        case "removeOrgBiddingGroupProvider": self = .removeOrgBiddingGroupProvider
        case "addOrgBiddingGroupOffChrtProvider": self = .addOrgBiddingGroupOffChrtProvider
        case "removeOrgBiddingGroupOffChrtProvider": self = .removeOrgBiddingGroupOffChrtProvider
        case "deleteOrgBiddingGroup": self = .deleteOrgBiddingGroup
        case "readDriverBiddingGroup": self = .readDriverBiddingGroup
        case "updateDriverBiddingGroupName": self = .updateDriverBiddingGroupName
        case "addDriverBiddingGroupMember": self = .addDriverBiddingGroupMember
        case "removeDriverBiddingGroupMember": self = .removeDriverBiddingGroupMember
        case "deleteDriverBiddingGroup": self = .deleteDriverBiddingGroup
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .listListingsByOrg: return "listListingsByOrg"
        case .listListingsForProviderBidder: return "listListingsForProviderBidder"
        case .listBidThreadsForProviderBidder: return "listBidThreadsForProviderBidder"
        case .listDriverBiddingGroups: return "listDriverBiddingGroups"
        case .createDriverBiddingGroup: return "createDriverBiddingGroup"
        case .listOrgBiddingGroups: return "listOrgBiddingGroups"
        case .createOrgBiddingGroup: return "createOrgBiddingGroup"
        case .createProviderListing: return "createProviderListing"
        case .createDriverListing: return "createDriverListing"
        case .listListingsByTaskGroup: return "listListingsByTaskGroup"
        case .listListingsForDriverBidder: return "listListingsForDriverBidder"
        case .listBidThreadsForDriverBidder: return "listBidThreadsForDriverBidder"
        case .readListingForLister: return "readListingForLister"
        case .listBidThreadsForListing: return "listBidThreadsForListing"
        case .updateListing: return "updateListing"
        case .addProviderParticipants: return "addProviderParticipants"
        case .addDriverParticipants: return "addDriverParticipants"
        case .removeProviderParticipants: return "removeProviderParticipants"
        case .removeDriverParticipants: return "removeDriverParticipants"
        case .cancelListing: return "cancelListing"
        case .recordOffChrtProviderBid: return "recordOffChrtProviderBid"
        case .readListingForBidder: return "readListingForBidder"
        case .createBidThread: return "createBidThread"
        case .readBidThread: return "readBidThread"
        case .counterBidThread: return "counterBidThread"
        case .acceptBidThread: return "acceptBidThread"
        case .denyBidThread: return "denyBidThread"
        case .withdrawBidThread: return "withdrawBidThread"
        case .confirmBidThreadAccept: return "confirmBidThreadAccept"
        case .readOrgBiddingGroup: return "readOrgBiddingGroup"
        case .updateOrgBiddingGroupName: return "updateOrgBiddingGroupName"
        case .addOrgBiddingGroupProvider: return "addOrgBiddingGroupProvider"
        case .removeOrgBiddingGroupProvider: return "removeOrgBiddingGroupProvider"
        case .addOrgBiddingGroupOffChrtProvider: return "addOrgBiddingGroupOffChrtProvider"
        case .removeOrgBiddingGroupOffChrtProvider: return "removeOrgBiddingGroupOffChrtProvider"
        case .deleteOrgBiddingGroup: return "deleteOrgBiddingGroup"
        case .readDriverBiddingGroup: return "readDriverBiddingGroup"
        case .updateDriverBiddingGroupName: return "updateDriverBiddingGroupName"
        case .addDriverBiddingGroupMember: return "addDriverBiddingGroupMember"
        case .removeDriverBiddingGroupMember: return "removeDriverBiddingGroupMember"
        case .deleteDriverBiddingGroup: return "deleteDriverBiddingGroup"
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