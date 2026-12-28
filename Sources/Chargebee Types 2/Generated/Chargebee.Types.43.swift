public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OmnichannelSubscription: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var idAtSource: String
        public var appId: String
        public var source: Chargebee.OmnichannelSubscription.Source
        public var createdAt: Int64
        public var updatedAt: Int64
        public var omnichannelSubscriptionItems: [Chargebee.OmnichannelSubscription.OmnichannelSubscriptionItems]
        public var customerId: String?
        public var origin: String?
        public var purchasedAt: Int64?
        public var resourceVersion: Int64?
        public var initialPurchaseTransaction: Chargebee.OmnichannelSubscription.InitialPurchaseTransaction?

        public init(
            id: String,
            idAtSource: String,
            appId: String,
            source: Chargebee.OmnichannelSubscription.Source,
            createdAt: Int64,
            updatedAt: Int64,
            omnichannelSubscriptionItems: [Chargebee.OmnichannelSubscription.OmnichannelSubscriptionItems],
            customerId: String? = nil,
            origin: String? = nil,
            purchasedAt: Int64? = nil,
            resourceVersion: Int64? = nil,
            initialPurchaseTransaction: Chargebee.OmnichannelSubscription.InitialPurchaseTransaction? = nil
        ) {
            self.id = id
            self.idAtSource = idAtSource
            self.appId = appId
            self.source = source
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.omnichannelSubscriptionItems = omnichannelSubscriptionItems
            self.customerId = customerId
            self.origin = origin
            self.purchasedAt = purchasedAt
            self.resourceVersion = resourceVersion
            self.initialPurchaseTransaction = initialPurchaseTransaction
        }
    }
}

extension Chargebee.OmnichannelSubscription.Source {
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

extension Chargebee.OmnichannelSubscription.OmnichannelSubscriptionItems.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "expired": .expired
            case "cancelled": .cancelled
            case "in_dunning": .inDunning
            case "in_grace_period": .inGracePeriod
            case "paused": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .expired: "expired"
        case .cancelled: "cancelled"
        case .inDunning: "in_dunning"
        case .inGracePeriod: "in_grace_period"
        case .paused: "paused"
        case .other(let value): value
        }
    }
}

extension Chargebee.OmnichannelSubscription.OmnichannelSubscriptionItems.AutoRenewStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "on": .on
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .on: "on"
        case .other(let value): value
        }
    }
}

extension Chargebee.OmnichannelSubscription.OmnichannelSubscriptionItems.ExpirationReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "billing_error": .billingError
            case "product_not_available": .productNotAvailable
            case "other": .other
            case "subscription_not_found_in_source": .subscriptionNotFoundInSource
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .billingError: "billing_error"
        case .productNotAvailable: "product_not_available"
        case .other: "other"
        case .subscriptionNotFoundInSource: "subscription_not_found_in_source"
        case .otherValue(let value): value
        }
    }
}

extension Chargebee.OmnichannelSubscription.OmnichannelSubscriptionItems.CancellationReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "customer_cancelled": .customerCancelled
            case "customer_did_not_consent_to_price_increase": .customerDidNotConsentToPriceIncrease
            case "refunded_due_to_app_issue": .refundedDueToAppIssue
            case "refunded_for_other_reason": .refundedForOtherReason
            case "merchant_revoked": .merchantRevoked
            case "other": .other
            default: .otherValue(rawValue)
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
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Chargebee.OmnichannelSubscription.OmnichannelSubscriptionItems.OmnichannelSubscriptionItemOffers.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "introductory": .introductory
            case "promotional": .promotional
            case "developer_determined": .developerDetermined
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .introductory: "introductory"
        case .promotional: "promotional"
        case .developerDetermined: "developer_determined"
        case .other(let value): value
        }
    }
}

extension Chargebee.OmnichannelSubscription.OmnichannelSubscriptionItems.OmnichannelSubscriptionItemOffers.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "free_trial": .freeTrial
            case "pay_up_front": .payUpFront
            case "pay_as_you_go": .payAsYouGo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .freeTrial: "free_trial"
        case .payUpFront: "pay_up_front"
        case .payAsYouGo: "pay_as_you_go"
        case .other(let value): value
        }
    }
}

extension Chargebee.OmnichannelSubscription.OmnichannelSubscriptionItems.OmnichannelSubscriptionItemOffers.DiscountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fixed_amount": .fixedAmount
            case "percentage": .percentage
            case "price": .price
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixedAmount: "fixed_amount"
        case .percentage: "percentage"
        case .price: "price"
        case .other(let value): value
        }
    }
}

extension Chargebee.OmnichannelSubscription.OmnichannelSubscriptionItems.OmnichannelSubscriptionItemOffers {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case introductory
        case promotional
        case developerDetermined
        case other(String)
    }
}

extension Chargebee.OmnichannelSubscription.OmnichannelSubscriptionItems.OmnichannelSubscriptionItemOffers {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case freeTrial
        case payUpFront
        case payAsYouGo
        case other(String)
    }
}

extension Chargebee.OmnichannelSubscription.OmnichannelSubscriptionItems.OmnichannelSubscriptionItemOffers {
    public enum DiscountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedAmount
        case percentage
        case price
        case other(String)
    }
}

extension Chargebee.OmnichannelSubscription.OmnichannelSubscriptionItems {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case expired
        case cancelled
        case inDunning
        case inGracePeriod
        case paused
        case other(String)
    }
}

extension Chargebee.OmnichannelSubscription.OmnichannelSubscriptionItems {
    public enum AutoRenewStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case on
        case other(String)
    }
}

extension Chargebee.OmnichannelSubscription.OmnichannelSubscriptionItems {
    public enum ExpirationReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case billingError
        case productNotAvailable
        case other
        case subscriptionNotFoundInSource
        case otherValue(String)
    }
}

extension Chargebee.OmnichannelSubscription.OmnichannelSubscriptionItems {
    public enum CancellationReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customerCancelled
        case customerDidNotConsentToPriceIncrease
        case refundedDueToAppIssue
        case refundedForOtherReason
        case merchantRevoked
        case other
        case otherValue(String)
    }
}

extension Chargebee.OmnichannelSubscription.OmnichannelSubscriptionItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OmnichannelSubscriptionItemOffers: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var category: Chargebee.OmnichannelSubscription.OmnichannelSubscriptionItems.OmnichannelSubscriptionItemOffers.Category
        public var type: Chargebee.OmnichannelSubscription.OmnichannelSubscriptionItems.OmnichannelSubscriptionItemOffers.TypeValue
        public var duration: String
        public var offerIdAtSource: String?
        public var categoryAtSource: String?
        public var typeAtSource: String?
        public var discountType: Chargebee.OmnichannelSubscription.OmnichannelSubscriptionItems.OmnichannelSubscriptionItemOffers.DiscountType?
        public var percentage: Double?
        public var priceCurrency: String?
        public var priceUnits: Int64?
        public var priceNanos: Int64?
        public var offerTermStart: Int64?
        public var offerTermEnd: Int64?
        public var resourceVersion: Int64?

        public init(
            id: String,
            category: Chargebee.OmnichannelSubscription.OmnichannelSubscriptionItems.OmnichannelSubscriptionItemOffers.Category,
            type: Chargebee.OmnichannelSubscription.OmnichannelSubscriptionItems.OmnichannelSubscriptionItemOffers.TypeValue,
            duration: String,
            offerIdAtSource: String? = nil,
            categoryAtSource: String? = nil,
            typeAtSource: String? = nil,
            discountType: Chargebee.OmnichannelSubscription.OmnichannelSubscriptionItems.OmnichannelSubscriptionItemOffers.DiscountType? = nil,
            percentage: Double? = nil,
            priceCurrency: String? = nil,
            priceUnits: Int64? = nil,
            priceNanos: Int64? = nil,
            offerTermStart: Int64? = nil,
            offerTermEnd: Int64? = nil,
            resourceVersion: Int64? = nil
        ) {
            self.id = id
            self.category = category
            self.type = type
            self.duration = duration
            self.offerIdAtSource = offerIdAtSource
            self.categoryAtSource = categoryAtSource
            self.typeAtSource = typeAtSource
            self.discountType = discountType
            self.percentage = percentage
            self.priceCurrency = priceCurrency
            self.priceUnits = priceUnits
            self.priceNanos = priceNanos
            self.offerTermStart = offerTermStart
            self.offerTermEnd = offerTermEnd
            self.resourceVersion = resourceVersion
        }
    }
}

extension Chargebee.OmnichannelSubscription.OmnichannelSubscriptionItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpcomingRenewal: Hashable, Sendable, JSON.Coded {
        public var priceCurrency: String?
        public var priceUnits: Int64?
        public var priceNanos: Int64?

        public init(priceCurrency: String? = nil, priceUnits: Int64? = nil, priceNanos: Int64? = nil) {
            self.priceCurrency = priceCurrency
            self.priceUnits = priceUnits
            self.priceNanos = priceNanos
        }
    }
}

extension Chargebee.OmnichannelSubscription.OmnichannelSubscriptionItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkedItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var linkedAt: Int64?

        public init(id: String, linkedAt: Int64? = nil) {
            self.id = id
            self.linkedAt = linkedAt
        }
    }
}

extension Chargebee.OmnichannelSubscription.InitialPurchaseTransaction.TypeValue {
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

extension Chargebee.OmnichannelSubscription.InitialPurchaseTransaction {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case purchase
        case renewal
        case other(String)
    }
}

extension Chargebee.OmnichannelSubscription.InitialPurchaseTransaction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkedOmnichannelSubscriptions: Hashable, Sendable, JSON.Coded {
        public var omnichannelSubscriptionId: String?

        public init(omnichannelSubscriptionId: String? = nil) {
            self.omnichannelSubscriptionId = omnichannelSubscriptionId
        }
    }
}

extension Chargebee.OmnichannelSubscription.InitialPurchaseTransaction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkedOmnichannelOneTimeOrders: Hashable, Sendable, JSON.Coded {
        public var omnichannelOneTimeOrderId: String?

        public init(omnichannelOneTimeOrderId: String? = nil) {
            self.omnichannelOneTimeOrderId = omnichannelOneTimeOrderId
        }
    }
}

extension Chargebee.OmnichannelSubscription {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case appleAppStore
        case googlePlayStore
        case roku
        case amazonAppStore
        case other(String)
    }
}

extension Chargebee.OmnichannelSubscription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OmnichannelSubscriptionItems: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var itemIdAtSource: String
        public var status: Chargebee.OmnichannelSubscription.OmnichannelSubscriptionItems.Status
        public var hasScheduledChanges: Bool
        public var updatedAt: Int64
        public var itemParentIdAtSource: String?
        public var autoRenewStatus: Chargebee.OmnichannelSubscription.OmnichannelSubscriptionItems.AutoRenewStatus?
        public var currentTermStart: Int64?
        public var currentTermEnd: Int64?
        public var expiredAt: Int64?
        public var expirationReason: Chargebee.OmnichannelSubscription.OmnichannelSubscriptionItems.ExpirationReason?
        public var expirationReasonAtSource: String?
        public var cancelledAt: Int64?
        public var cancellationReason: Chargebee.OmnichannelSubscription.OmnichannelSubscriptionItems.CancellationReason?
        public var cancellationReasonAtSource: String?
        public var gracePeriodExpiresAt: Int64?
        public var resumesAt: Int64?
        public var resourceVersion: Int64?
        public var omnichannelSubscriptionItemOffers: [Chargebee.OmnichannelSubscription.OmnichannelSubscriptionItems.OmnichannelSubscriptionItemOffers]?
        public var upcomingRenewal: Chargebee.OmnichannelSubscription.OmnichannelSubscriptionItems.UpcomingRenewal?
        public var linkedItem: Chargebee.OmnichannelSubscription.OmnichannelSubscriptionItems.LinkedItem?

        public init(
            id: String,
            itemIdAtSource: String,
            status: Chargebee.OmnichannelSubscription.OmnichannelSubscriptionItems.Status,
            hasScheduledChanges: Bool,
            updatedAt: Int64,
            itemParentIdAtSource: String? = nil,
            autoRenewStatus: Chargebee.OmnichannelSubscription.OmnichannelSubscriptionItems.AutoRenewStatus? = nil,
            currentTermStart: Int64? = nil,
            currentTermEnd: Int64? = nil,
            expiredAt: Int64? = nil,
            expirationReason: Chargebee.OmnichannelSubscription.OmnichannelSubscriptionItems.ExpirationReason? = nil,
            expirationReasonAtSource: String? = nil,
            cancelledAt: Int64? = nil,
            cancellationReason: Chargebee.OmnichannelSubscription.OmnichannelSubscriptionItems.CancellationReason? = nil,
            cancellationReasonAtSource: String? = nil,
            gracePeriodExpiresAt: Int64? = nil,
            resumesAt: Int64? = nil,
            resourceVersion: Int64? = nil,
            omnichannelSubscriptionItemOffers: [Chargebee.OmnichannelSubscription.OmnichannelSubscriptionItems.OmnichannelSubscriptionItemOffers]? = nil,
            upcomingRenewal: Chargebee.OmnichannelSubscription.OmnichannelSubscriptionItems.UpcomingRenewal? = nil,
            linkedItem: Chargebee.OmnichannelSubscription.OmnichannelSubscriptionItems.LinkedItem? = nil
        ) {
            self.id = id
            self.itemIdAtSource = itemIdAtSource
            self.status = status
            self.hasScheduledChanges = hasScheduledChanges
            self.updatedAt = updatedAt
            self.itemParentIdAtSource = itemParentIdAtSource
            self.autoRenewStatus = autoRenewStatus
            self.currentTermStart = currentTermStart
            self.currentTermEnd = currentTermEnd
            self.expiredAt = expiredAt
            self.expirationReason = expirationReason
            self.expirationReasonAtSource = expirationReasonAtSource
            self.cancelledAt = cancelledAt
            self.cancellationReason = cancellationReason
            self.cancellationReasonAtSource = cancellationReasonAtSource
            self.gracePeriodExpiresAt = gracePeriodExpiresAt
            self.resumesAt = resumesAt
            self.resourceVersion = resourceVersion
            self.omnichannelSubscriptionItemOffers = omnichannelSubscriptionItemOffers
            self.upcomingRenewal = upcomingRenewal
            self.linkedItem = linkedItem
        }
    }
}

extension Chargebee.OmnichannelSubscription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InitialPurchaseTransaction: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var idAtSource: String
        public var appId: String
        public var type: Chargebee.OmnichannelSubscription.InitialPurchaseTransaction.TypeValue
        public var createdAt: Int64
        public var priceCurrency: String?
        public var priceUnits: Int64?
        public var priceNanos: Int64?
        public var transactedAt: Int64?
        public var resourceVersion: Int64?
        public var linkedOmnichannelSubscriptions: [Chargebee.OmnichannelSubscription.InitialPurchaseTransaction.LinkedOmnichannelSubscriptions]?
        public var linkedOmnichannelOneTimeOrders: [Chargebee.OmnichannelSubscription.InitialPurchaseTransaction.LinkedOmnichannelOneTimeOrders]?

        public init(
            id: String,
            idAtSource: String,
            appId: String,
            type: Chargebee.OmnichannelSubscription.InitialPurchaseTransaction.TypeValue,
            createdAt: Int64,
            priceCurrency: String? = nil,
            priceUnits: Int64? = nil,
            priceNanos: Int64? = nil,
            transactedAt: Int64? = nil,
            resourceVersion: Int64? = nil,
            linkedOmnichannelSubscriptions: [Chargebee.OmnichannelSubscription.InitialPurchaseTransaction.LinkedOmnichannelSubscriptions]? = nil,
            linkedOmnichannelOneTimeOrders: [Chargebee.OmnichannelSubscription.InitialPurchaseTransaction.LinkedOmnichannelOneTimeOrders]? = nil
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
