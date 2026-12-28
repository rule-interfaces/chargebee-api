public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Product: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var externalName: String
        public var hasVariant: Bool
        public var status: Chargebee.Product.Status
        public var shippable: Bool
        public var createdAt: Int64
        public var deleted: Bool
        public var description: String?
        public var sku: String?
        public var resourceVersion: Int64?
        public var updatedAt: Int64?
        public var metadata: JSON?
        public var options: [Chargebee.Product.Options]?

        public init(
            id: String,
            name: String,
            externalName: String,
            hasVariant: Bool,
            status: Chargebee.Product.Status,
            shippable: Bool,
            createdAt: Int64,
            deleted: Bool,
            description: String? = nil,
            sku: String? = nil,
            resourceVersion: Int64? = nil,
            updatedAt: Int64? = nil,
            metadata: JSON? = nil,
            options: [Chargebee.Product.Options]? = nil
        ) {
            self.id = id
            self.name = name
            self.externalName = externalName
            self.hasVariant = hasVariant
            self.status = status
            self.shippable = shippable
            self.createdAt = createdAt
            self.deleted = deleted
            self.description = description
            self.sku = sku
            self.resourceVersion = resourceVersion
            self.updatedAt = updatedAt
            self.metadata = metadata
            self.options = options
        }
    }
}

extension Chargebee.Product.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .other(let value): value
        }
    }
}

extension Chargebee.Product {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension Chargebee.Product {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var values: [JSON]?
        public var defaultValue: String?
        public var type: String?

        public init(id: String? = nil, name: String? = nil, values: [JSON]? = nil, defaultValue: String? = nil, type: String? = nil) {
            self.id = id
            self.name = name
            self.values = values
            self.defaultValue = defaultValue
            self.type = type
        }
    }
}
