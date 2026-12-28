public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OmnichannelTransaction: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var idAtSource: String
        public var appId: String
        public var type: Chargebee.OmnichannelTransaction.TypeValue
        public var createdAt: Int64
        public var priceCurrency: String?
        public var priceUnits: Int64?
        public var priceNanos: Int64?
        public var transactedAt: Int64?
        public var resourceVersion: Int64?
        public var linkedOmnichannelSubscriptions: [Chargebee.OmnichannelTransaction.LinkedOmnichannelSubscriptions]?
        public var linkedOmnichannelOneTimeOrders: [Chargebee.OmnichannelTransaction.LinkedOmnichannelOneTimeOrders]?

        public init(
            id: String,
            idAtSource: String,
            appId: String,
            type: Chargebee.OmnichannelTransaction.TypeValue,
            createdAt: Int64,
            priceCurrency: String? = nil,
            priceUnits: Int64? = nil,
            priceNanos: Int64? = nil,
            transactedAt: Int64? = nil,
            resourceVersion: Int64? = nil,
            linkedOmnichannelSubscriptions: [Chargebee.OmnichannelTransaction.LinkedOmnichannelSubscriptions]? = nil,
            linkedOmnichannelOneTimeOrders: [Chargebee.OmnichannelTransaction.LinkedOmnichannelOneTimeOrders]? = nil
        ) {
            self.id = id
            self.idAtSource = idAtSource
            self.appId = appId
            self.type = type
            self.createdAt = createdAt
            self.priceCurrency = priceCurrency
            self.priceUnits = priceUnits
            self.priceNanos = priceNanos
            self.transactedAt = transactedAt
            self.resourceVersion = resourceVersion
            self.linkedOmnichannelSubscriptions = linkedOmnichannelSubscriptions
            self.linkedOmnichannelOneTimeOrders = linkedOmnichannelOneTimeOrders
        }
    }
}

extension Chargebee.OmnichannelTransaction.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "purchase": .purchase
            case "renewal": .renewal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .purchase: "purchase"
        case .renewal: "renewal"
        case .other(let value): value
        }
    }
}

extension Chargebee.OmnichannelTransaction {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case purchase
        case renewal
        case other(String)
    }
}

extension Chargebee.OmnichannelTransaction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkedOmnichannelSubscriptions: Hashable, Sendable, JSON.Coded {
        public var omnichannelSubscriptionId: String?

        public init(omnichannelSubscriptionId: String? = nil) {
            self.omnichannelSubscriptionId = omnichannelSubscriptionId
        }
    }
}

extension Chargebee.OmnichannelTransaction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkedOmnichannelOneTimeOrders: Hashable, Sendable, JSON.Coded {
        public var omnichannelOneTimeOrderId: String?

        public init(omnichannelOneTimeOrderId: String? = nil) {
            self.omnichannelOneTimeOrderId = omnichannelOneTimeOrderId
        }
    }
}
