import Foundation

public enum CargoTypeEnum1: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    case spareParts
    case blood
    case labSpecimen
    case organ
    case tissue
    case manufacturingEquipment
    case aircraftParts
    case medicalDevices
    case medicalSupplies
    case pharmaceuticals
    case documents
    case electronics
    case clothing
    case chemicals
    case hazardousMaterials
    case perishable
    case frozen
    case liveAnimals
    case rodents
    case fish
    case birds
    case reptiles
    case mammals
    case insects
    case crickets
    case other
    case unspecified
    /// A value this version of the SDK does not recognize, such as one the API added later.
    case __unknown(String)

    public static let allCases: [Self] = [.spareParts, .blood, .labSpecimen, .organ, .tissue, .manufacturingEquipment, .aircraftParts, .medicalDevices, .medicalSupplies, .pharmaceuticals, .documents, .electronics, .clothing, .chemicals, .hazardousMaterials, .perishable, .frozen, .liveAnimals, .rodents, .fish, .birds, .reptiles, .mammals, .insects, .crickets, .other, .unspecified]

    public init(rawValue: String) {
        switch rawValue {
        case "spare_parts": self = .spareParts
        case "blood": self = .blood
        case "lab_specimen": self = .labSpecimen
        case "organ": self = .organ
        case "tissue": self = .tissue
        case "manufacturing_equipment": self = .manufacturingEquipment
        case "aircraft_parts": self = .aircraftParts
        case "medical_devices": self = .medicalDevices
        case "medical_supplies": self = .medicalSupplies
        case "pharmaceuticals": self = .pharmaceuticals
        case "documents": self = .documents
        case "electronics": self = .electronics
        case "clothing": self = .clothing
        case "chemicals": self = .chemicals
        case "hazardous_materials": self = .hazardousMaterials
        case "perishable": self = .perishable
        case "frozen": self = .frozen
        case "live_animals": self = .liveAnimals
        case "rodents": self = .rodents
        case "fish": self = .fish
        case "birds": self = .birds
        case "reptiles": self = .reptiles
        case "mammals": self = .mammals
        case "insects": self = .insects
        case "crickets": self = .crickets
        case "other": self = .other
        case "unspecified": self = .unspecified
        default: self = .__unknown(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .spareParts: return "spare_parts"
        case .blood: return "blood"
        case .labSpecimen: return "lab_specimen"
        case .organ: return "organ"
        case .tissue: return "tissue"
        case .manufacturingEquipment: return "manufacturing_equipment"
        case .aircraftParts: return "aircraft_parts"
        case .medicalDevices: return "medical_devices"
        case .medicalSupplies: return "medical_supplies"
        case .pharmaceuticals: return "pharmaceuticals"
        case .documents: return "documents"
        case .electronics: return "electronics"
        case .clothing: return "clothing"
        case .chemicals: return "chemicals"
        case .hazardousMaterials: return "hazardous_materials"
        case .perishable: return "perishable"
        case .frozen: return "frozen"
        case .liveAnimals: return "live_animals"
        case .rodents: return "rodents"
        case .fish: return "fish"
        case .birds: return "birds"
        case .reptiles: return "reptiles"
        case .mammals: return "mammals"
        case .insects: return "insects"
        case .crickets: return "crickets"
        case .other: return "other"
        case .unspecified: return "unspecified"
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