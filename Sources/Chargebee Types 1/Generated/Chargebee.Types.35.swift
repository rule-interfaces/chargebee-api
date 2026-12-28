public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Feature: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var createdAt: Int64
        public var metered: Bool
        public var description: String?
        public var status: Chargebee.Feature.Status?
        public var type: Chargebee.Feature.TypeValue?
        public var unit: String?
        public var resourceVersion: Int64?
        public var updatedAt: Int64?
        public var levels: [Chargebee.Feature.Levels]?
        @Rest
        public var additional: [String: JSON]

        public init(
            id: String,
            name: String,
            createdAt: Int64,
            metered: Bool,
            description: String? = nil,
            status: Chargebee.Feature.Status? = nil,
            type: Chargebee.Feature.TypeValue? = nil,
            unit: String? = nil,
            resourceVersion: Int64? = nil,
            updatedAt: Int64? = nil,
            levels: [Chargebee.Feature.Levels]? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.id = id
            self.name = name
            self.createdAt = createdAt
            self.metered = metered
            self.description = description
            self.status = status
            self.type = type
            self.unit = unit
            self.resourceVersion = resourceVersion
            self.updatedAt = updatedAt
            self.levels = levels
            self.additional = additional
        }
    }
}

extension Chargebee.Feature.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "archived": .archived
            case "draft": .draft
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .archived: "archived"
        case .draft: "draft"
        case .other(let value): value
        }
    }
}

extension Chargebee.Feature.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "switch": .`switch`
            case "custom": .custom
            case "quantity": .quantity
            case "range": .range
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`switch`: "switch"
        case .custom: "custom"
        case .quantity: "quantity"
        case .range: "range"
        case .other(let value): value
        }
    }
}

extension Chargebee.Feature {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case draft
        case other(String)
    }
}

extension Chargebee.Feature {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `switch`
        case custom
        case quantity
        case range
        case other(String)
    }
}

extension Chargebee.Feature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Levels: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var level: Int32
        public var isUnlimited: Bool
        public var name: String?

        public init(value: String, level: Int32, isUnlimited: Bool, name: String? = nil) {
            self.value = value
            self.level = level
            self.isUnlimited = isUnlimited
            self.name = name
        }
    }
}
