public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PriceVariant: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var createdAt: Int64
        public var deleted: Bool
        public var externalName: String?
        public var variantGroup: String?
        public var description: String?
        public var status: Chargebee.PriceVariant.Status?
        public var resourceVersion: Int64?
        public var updatedAt: Int64?
        public var archivedAt: Int64?
        public var businessEntityId: String?
        public var attributes: [Chargebee.PriceVariant.Attributes]?

        public init(
            id: String,
            name: String,
            createdAt: Int64,
            deleted: Bool,
            externalName: String? = nil,
            variantGroup: String? = nil,
            description: String? = nil,
            status: Chargebee.PriceVariant.Status? = nil,
            resourceVersion: Int64? = nil,
            updatedAt: Int64? = nil,
            archivedAt: Int64? = nil,
            businessEntityId: String? = nil,
            attributes: [Chargebee.PriceVariant.Attributes]? = nil
        ) {
            self.id = id
            self.name = name
            self.createdAt = createdAt
            self.deleted = deleted
            self.externalName = externalName
            self.variantGroup = variantGroup
            self.description = description
            self.status = status
            self.resourceVersion = resourceVersion
            self.updatedAt = updatedAt
            self.archivedAt = archivedAt
            self.businessEntityId = businessEntityId
            self.attributes = attributes
        }
    }
}

extension Chargebee.PriceVariant.Status {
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

extension Chargebee.PriceVariant {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case deleted
        case other(String)
    }
}

extension Chargebee.PriceVariant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var value: String

        public init(name: String, value: String) {
            self.name = name
            self.value = value
        }
    }
}
