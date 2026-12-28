public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Variant: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var deleted: Bool
        public var productId: String
        public var createdAt: Int64
        public var id: String?
        public var externalName: String?
        public var description: String?
        public var sku: String?
        public var status: Chargebee.Variant.Status?
        public var resourceVersion: Int64?
        public var updatedAt: Int64?
        public var metadata: JSON?
        public var optionValues: [Chargebee.Variant.OptionValues]?

        public init(
            name: String,
            deleted: Bool,
            productId: String,
            createdAt: Int64,
            id: String? = nil,
            externalName: String? = nil,
            description: String? = nil,
            sku: String? = nil,
            status: Chargebee.Variant.Status? = nil,
            resourceVersion: Int64? = nil,
            updatedAt: Int64? = nil,
            metadata: JSON? = nil,
            optionValues: [Chargebee.Variant.OptionValues]? = nil
        ) {
            self.name = name
            self.deleted = deleted
            self.productId = productId
            self.createdAt = createdAt
            self.id = id
            self.externalName = externalName
            self.description = description
            self.sku = sku
            self.status = status
            self.resourceVersion = resourceVersion
            self.updatedAt = updatedAt
            self.metadata = metadata
            self.optionValues = optionValues
        }
    }
}

extension Chargebee.Variant.Status {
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

extension Chargebee.Variant {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension Chargebee.Variant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OptionValues: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var value: String?

        public init(name: String? = nil, value: String? = nil) {
            self.name = name
            self.value = value
        }
    }
}
