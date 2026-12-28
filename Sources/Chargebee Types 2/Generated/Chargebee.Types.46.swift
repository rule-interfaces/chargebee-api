public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OmnichannelOneTimeOrder: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var appId: String
        public var idAtSource: String
        public var source: Chargebee.OmnichannelOneTimeOrder.Source
        public var createdAt: Int64
        public var omnichannelOneTimeOrderItems: [Chargebee.OmnichannelOneTimeOrder.OmnichannelOneTimeOrderItems]
        public var customerId: String?
        public var origin: String?
        public var resourceVersion: Int64?
        public var purchaseTransaction: Chargebee.OmnichannelOneTimeOrder.PurchaseTransaction?

        public init(
            id: String,
            appId: String,
            idAtSource: String,
            source: Chargebee.OmnichannelOneTimeOrder.Source,
            createdAt: Int64,
            omnichannelOneTimeOrderItems: [Chargebee.OmnichannelOneTimeOrder.OmnichannelOneTimeOrderItems],
            customerId: String? = nil,
            origin: String? = nil,
            resourceVersion: Int64? = nil,
            purchaseTransaction: Chargebee.OmnichannelOneTimeOrder.PurchaseTransaction? = nil
        ) {
            self.id = id
            self.appId = appId
            self.idAtSource = idAtSource
            self.source = source
            self.createdAt = createdAt
            self.omnichannelOneTimeOrderItems = omnichannelOneTimeOrderItems
            self.customerId = customerId
            self.origin = origin
            self.resourceVersion = resourceVersion
            self.purchaseTransaction = purchaseTransaction
        }
    }
}

extension Chargebee.OmnichannelOneTimeOrder.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "apple_app_store": .appleAppStore
            case "google_play_store": .googlePlayStore
            case "roku": .roku
            case "amazon_app_store": .amazonAppStore
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .appleAppStore: "apple_app_store"
        case .googlePlayStore: "google_play_store"
        case .roku: "roku"
        case .amazonAppStore: "amazon_app_store"
        case .other(let value): value
        }
    }
}

extension Chargebee.OmnichannelOneTimeOrder.OmnichannelOneTimeOrderItems.CancellationReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "customer_cancelled": .customerCancelled
            case "customer_did_not_consent_to_price_increase": .customerDidNotConsentToPriceIncrease
            case "refunded_due_to_app_issue": .refundedDueToAppIssue
            case "refunded_for_other_reason": .refundedForOtherReason
            case "merchant_revoked": .merchantRevoked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customerCancelled: "customer_cancelled"
        case .customerDidNotConsentToPriceIncrease: "customer_did_not_consent_to_price_increase"
        case .refundedDueToAppIssue: "refunded_due_to_app_issue"
        case .refundedForOtherReason: "refunded_for_other_reason"
        case .merchantRevoked: "merchant_revoked"
        case .other(let value): value
        }
    }
}

extension Chargebee.OmnichannelOneTimeOrder.OmnichannelOneTimeOrderItems {
    public enum CancellationReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customerCancelled
        case customerDidNotConsentToPriceIncrease
        case refundedDueToAppIssue
        case refundedForOtherReason
        case merchantRevoked
        case other(String)
    }
}

extension Chargebee.OmnichannelOneTimeOrder.PurchaseTransaction.TypeValue {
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

extension Chargebee.OmnichannelOneTimeOrder.PurchaseTransaction {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case purchase
        case renewal
        case other(String)
    }
}

extension Chargebee.OmnichannelOneTimeOrder.PurchaseTransaction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkedOmnichannelSubscriptions: Hashable, Sendable, JSON.Coded {
        public var omnichannelSubscriptionId: String?

        public init(omnichannelSubscriptionId: String? = nil) {
            self.omnichannelSubscriptionId = omnichannelSubscriptionId
        }
    }
}

extension Chargebee.OmnichannelOneTimeOrder.PurchaseTransaction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkedOmnichannelOneTimeOrders: Hashable, Sendable, JSON.Coded {
        public var omnichannelOneTimeOrderId: String?

        public init(omnichannelOneTimeOrderId: String? = nil) {
            self.omnichannelOneTimeOrderId = omnichannelOneTimeOrderId
        }
    }
}

extension Chargebee.OmnichannelOneTimeOrder {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case appleAppStore
        case googlePlayStore
        case roku
        case amazonAppStore
        case other(String)
    }
}

extension Chargebee.OmnichannelOneTimeOrder {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OmnichannelOneTimeOrderItems: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var itemIdAtSource: String
        public var createdAt: Int64
        public var itemTypeAtSource: String?
        public var quantity: Int32?
        public var cancelledAt: Int64?
        public var cancellationReason: Chargebee.OmnichannelOneTimeOrder.OmnichannelOneTimeOrderItems.CancellationReason?
        public var resourceVersion: Int64?

        public init(
            id: String,
            itemIdAtSource: String,
            createdAt: Int64,
            itemTypeAtSource: String? = nil,
            quantity: Int32? = nil,
            cancelledAt: Int64? = nil,
            cancellationReason: Chargebee.OmnichannelOneTimeOrder.OmnichannelOneTimeOrderItems.CancellationReason? = nil,
            resourceVersion: Int64? = nil
        ) {
            self.id = id
            self.itemIdAtSource = itemIdAtSource
            self.createdAt = createdAt
            self.itemTypeAtSource = itemTypeAtSource
            self.quantity = quantity
            self.cancelledAt = cancelledAt
            self.cancellationReason = cancellationReason
            self.resourceVersion = resourceVersion
        }
    }
}

extension Chargebee.OmnichannelOneTimeOrder {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PurchaseTransaction: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var idAtSource: String
        public var appId: String
        public var type: Chargebee.OmnichannelOneTimeOrder.PurchaseTransaction.TypeValue
        public var createdAt: Int64
        public var priceCurrency: String?
        public var priceUnits: Int64?
        public var priceNanos: Int64?
        public var transactedAt: Int64?
        public var resourceVersion: Int64?
        public var linkedOmnichannelSubscriptions: [Chargebee.OmnichannelOneTimeOrder.PurchaseTransaction.LinkedOmnichannelSubscriptions]?
        public var linkedOmnichannelOneTimeOrders: [Chargebee.OmnichannelOneTimeOrder.PurchaseTransaction.LinkedOmnichannelOneTimeOrders]?

        public init(
            id: String,
            idAtSource: String,
            appId: String,
            type: Chargebee.OmnichannelOneTimeOrder.PurchaseTransaction.TypeValue,
            createdAt: Int64,
            priceCurrency: String? = nil,
            priceUnits: Int64? = nil,
            priceNanos: Int64? = nil,
            transactedAt: Int64? = nil,
            resourceVersion: Int64? = nil,
            linkedOmnichannelSubscriptions: [Chargebee.OmnichannelOneTimeOrder.PurchaseTransaction.LinkedOmnichannelSubscriptions]? = nil,
            linkedOmnichannelOneTimeOrders: [Chargebee.OmnichannelOneTimeOrder.PurchaseTransaction.LinkedOmnichannelOneTimeOrders]? = nil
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
