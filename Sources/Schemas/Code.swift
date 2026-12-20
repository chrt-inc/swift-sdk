import Foundation

/// Stable code for client behavior; do not parse detail.
public enum Code: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case fileScanPending
    case fileMalwareDetected
    case fileScanUnsupported
    case fileScanFailed
    case fileScanAccessDenied
    case fileScanStatusUnavailable
    case fileDownloadUnavailable
    case fileNotFound
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.fileScanPending, .fileMalwareDetected, .fileScanUnsupported, .fileScanFailed, .fileScanAccessDenied, .fileScanStatusUnavailable, .fileDownloadUnavailable, .fileNotFound]

    public init(rawValue: String) {
        switch rawValue {
        case "FILE_SCAN_PENDING": self = .fileScanPending
        case "FILE_MALWARE_DETECTED": self = .fileMalwareDetected
        case "FILE_SCAN_UNSUPPORTED": self = .fileScanUnsupported
        case "FILE_SCAN_FAILED": self = .fileScanFailed
        case "FILE_SCAN_ACCESS_DENIED": self = .fileScanAccessDenied
        case "FILE_SCAN_STATUS_UNAVAILABLE": self = .fileScanStatusUnavailable
        case "FILE_DOWNLOAD_UNAVAILABLE": self = .fileDownloadUnavailable
        case "FILE_NOT_FOUND": self = .fileNotFound
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .fileScanPending: return "FILE_SCAN_PENDING"
        case .fileMalwareDetected: return "FILE_MALWARE_DETECTED"
        case .fileScanUnsupported: return "FILE_SCAN_UNSUPPORTED"
        case .fileScanFailed: return "FILE_SCAN_FAILED"
        case .fileScanAccessDenied: return "FILE_SCAN_ACCESS_DENIED"
        case .fileScanStatusUnavailable: return "FILE_SCAN_STATUS_UNAVAILABLE"
        case .fileDownloadUnavailable: return "FILE_DOWNLOAD_UNAVAILABLE"
        case .fileNotFound: return "FILE_NOT_FOUND"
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