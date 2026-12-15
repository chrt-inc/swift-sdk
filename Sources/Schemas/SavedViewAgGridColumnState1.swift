import Foundation

/// AG Grid `ColumnState` entry returned by `gridApi.getColumnState()`.
public struct SavedViewAgGridColumnState1: Codable, Hashable, Sendable {
    public let aggFunc: String?
    public let colId: String
    public let flex: Double?
    public let hide: Bool?
    public let pinned: Pinned?
    public let pivot: Bool?
    public let pivotIndex: Int?
    public let rowGroup: Bool?
    public let rowGroupIndex: Int?
    public let sort: Sort?
    public let sortIndex: Int?
    public let width: Double?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        aggFunc: String? = nil,
        colId: String,
        flex: Double? = nil,
        hide: Bool? = nil,
        pinned: Pinned? = nil,
        pivot: Bool? = nil,
        pivotIndex: Int? = nil,
        rowGroup: Bool? = nil,
        rowGroupIndex: Int? = nil,
        sort: Sort? = nil,
        sortIndex: Int? = nil,
        width: Double? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.aggFunc = aggFunc
        self.colId = colId
        self.flex = flex
        self.hide = hide
        self.pinned = pinned
        self.pivot = pivot
        self.pivotIndex = pivotIndex
        self.rowGroup = rowGroup
        self.rowGroupIndex = rowGroupIndex
        self.sort = sort
        self.sortIndex = sortIndex
        self.width = width
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.aggFunc = try container.decodeIfPresent(String.self, forKey: .aggFunc)
        self.colId = try container.decode(String.self, forKey: .colId)
        self.flex = try container.decodeIfPresent(Double.self, forKey: .flex)
        self.hide = try container.decodeIfPresent(Bool.self, forKey: .hide)
        self.pinned = try container.decodeIfPresent(Pinned.self, forKey: .pinned)
        self.pivot = try container.decodeIfPresent(Bool.self, forKey: .pivot)
        self.pivotIndex = try container.decodeIfPresent(Int.self, forKey: .pivotIndex)
        self.rowGroup = try container.decodeIfPresent(Bool.self, forKey: .rowGroup)
        self.rowGroupIndex = try container.decodeIfPresent(Int.self, forKey: .rowGroupIndex)
        self.sort = try container.decodeIfPresent(Sort.self, forKey: .sort)
        self.sortIndex = try container.decodeIfPresent(Int.self, forKey: .sortIndex)
        self.width = try container.decodeIfPresent(Double.self, forKey: .width)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.aggFunc, forKey: .aggFunc)
        try container.encode(self.colId, forKey: .colId)
        try container.encodeIfPresent(self.flex, forKey: .flex)
        try container.encodeIfPresent(self.hide, forKey: .hide)
        try container.encodeIfPresent(self.pinned, forKey: .pinned)
        try container.encodeIfPresent(self.pivot, forKey: .pivot)
        try container.encodeIfPresent(self.pivotIndex, forKey: .pivotIndex)
        try container.encodeIfPresent(self.rowGroup, forKey: .rowGroup)
        try container.encodeIfPresent(self.rowGroupIndex, forKey: .rowGroupIndex)
        try container.encodeIfPresent(self.sort, forKey: .sort)
        try container.encodeIfPresent(self.sortIndex, forKey: .sortIndex)
        try container.encodeIfPresent(self.width, forKey: .width)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case aggFunc
        case colId
        case flex
        case hide
        case pinned
        case pivot
        case pivotIndex
        case rowGroup
        case rowGroupIndex
        case sort
        case sortIndex
        case width
    }
}