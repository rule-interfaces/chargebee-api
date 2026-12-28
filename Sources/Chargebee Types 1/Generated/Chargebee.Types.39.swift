public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BusinessEntityTransfer: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var resourceType: Chargebee.BusinessEntityTransfer.ResourceType
        public var resourceId: String
        public var activeResourceId: String
        public var destinationBusinessEntityId: String
        public var sourceBusinessEntityId: String
        public let reasonCode: Chargebee.BusinessEntityTransfer.ReasonCode
        public var createdAt: Int64

        public init(
            id: String,
            resourceType: Chargebee.BusinessEntityTransfer.ResourceType,
            resourceId: String,
            activeResourceId: String,
            destinationBusinessEntityId: String,
            sourceBusinessEntityId: String,
            createdAt: Int64
        ) {
            self.id = id
            self.resourceType = resourceType
            self.resourceId = resourceId
            self.activeResourceId = activeResourceId
            self.destinationBusinessEntityId = destinationBusinessEntityId
            self.sourceBusinessEntityId = sourceBusinessEntityId
            self.createdAt = createdAt
            self.reasonCode = .correction
        }

        private init(
            id: String,
            resourceType: Chargebee.BusinessEntityTransfer.ResourceType,
            resourceId: String,
            activeResourceId: String,
            destinationBusinessEntityId: String,
            sourceBusinessEntityId: String,
            reasonCode: Chargebee.BusinessEntityTransfer.ReasonCode,
            createdAt: Int64
        ) {
            self.id = id
            self.resourceType = resourceType
            self.resourceId = resourceId
            self.activeResourceId = activeResourceId
            self.destinationBusinessEntityId = destinationBusinessEntityId
            self.sourceBusinessEntityId = sourceBusinessEntityId
            self.reasonCode = reasonCode
            self.createdAt = createdAt
        }
    }
}

extension Chargebee.BusinessEntityTransfer.ResourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "customer": .customer
            case "subscription": .subscription
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customer: "customer"
        case .subscription: "subscription"
        case .other(let value): value
        }
    }
}

extension Chargebee.BusinessEntityTransfer.ReasonCode {
    public var description: String { rawValue }
}

extension Chargebee.BusinessEntityTransfer {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customer
        case subscription
        case other(String)
    }
}

extension Chargebee.BusinessEntityTransfer {
    public enum ReasonCode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case correction
    }
}
