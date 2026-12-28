public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meter: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var type: Chargebee.Meter.TypeValue
        public var query: String
        public var createdAt: Int64
        public var description: String?
        public var status: Chargebee.Meter.Status?
        public var updatedAt: Int64?
        public var groupBy: [String]?
        public var columnDefinitions: [Chargebee.Meter.ColumnDefinitions]?
        public var features: [Chargebee.Meter.Features]?

        public init(
            id: String,
            name: String,
            type: Chargebee.Meter.TypeValue,
            query: String,
            createdAt: Int64,
            description: String? = nil,
            status: Chargebee.Meter.Status? = nil,
            updatedAt: Int64? = nil,
            groupBy: [String]? = nil,
            columnDefinitions: [Chargebee.Meter.ColumnDefinitions]? = nil,
            features: [Chargebee.Meter.Features]? = nil
        ) {
            self.id = id
            self.name = name
            self.type = type
            self.query = query
            self.createdAt = createdAt
            self.description = description
            self.status = status
            self.updatedAt = updatedAt
            self.groupBy = groupBy
            self.columnDefinitions = columnDefinitions
            self.features = features
        }
    }
}

extension Chargebee.Meter.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "simple": .simple
            case "compound": .compound
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .simple: "simple"
        case .compound: "compound"
        case .other(let value): value
        }
    }
}

extension Chargebee.Meter.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "archived": .archived
            case "deleted": .deleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .archived: "archived"
        case .deleted: "deleted"
        case .other(let value): value
        }
    }
}

extension Chargebee.Meter.ColumnDefinitions.DataType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "number": .number
            case "string": .string
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .number: "number"
        case .string: "string"
        case .other(let value): value
        }
    }
}

extension Chargebee.Meter.ColumnDefinitions {
    public enum DataType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case number
        case string
        case other(String)
    }
}

extension Chargebee.Meter.Features.Status {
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

extension Chargebee.Meter.Features.TypeValue {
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

extension Chargebee.Meter.Features {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case draft
        case other(String)
    }
}

extension Chargebee.Meter.Features {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `switch`
        case custom
        case quantity
        case range
        case other(String)
    }
}

extension Chargebee.Meter.Features {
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

extension Chargebee.Meter {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case simple
        case compound
        case other(String)
    }
}

extension Chargebee.Meter {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case deleted
        case other(String)
    }
}

extension Chargebee.Meter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ColumnDefinitions: Hashable, Sendable, JSON.Coded {
        public var columnName: String
        public var dataType: Chargebee.Meter.ColumnDefinitions.DataType

        public init(columnName: String, dataType: Chargebee.Meter.ColumnDefinitions.DataType) {
            self.columnName = columnName
            self.dataType = dataType
        }
    }
}

extension Chargebee.Meter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Features: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var createdAt: Int64
        public var metered: Bool
        public var description: String?
        public var status: Chargebee.Meter.Features.Status?
        public var type: Chargebee.Meter.Features.TypeValue?
        public var unit: String?
        public var resourceVersion: Int64?
        public var updatedAt: Int64?
        public var levels: [Chargebee.Meter.Features.Levels]?

        public init(
            id: String,
            name: String,
            createdAt: Int64,
            metered: Bool,
            description: String? = nil,
            status: Chargebee.Meter.Features.Status? = nil,
            type: Chargebee.Meter.Features.TypeValue? = nil,
            unit: String? = nil,
            resourceVersion: Int64? = nil,
            updatedAt: Int64? = nil,
            levels: [Chargebee.Meter.Features.Levels]? = nil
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
        }
    }
}
