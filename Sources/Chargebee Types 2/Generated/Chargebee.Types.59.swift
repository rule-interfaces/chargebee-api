public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OmnichannelSubscriptionItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var itemIdAtSource: String
        public var status: Chargebee.OmnichannelSubscriptionItem.Status
        public var hasScheduledChanges: Bool
        public var updatedAt: Int64
        public var itemParentIdAtSource: String?
        public var autoRenewStatus: Chargebee.OmnichannelSubscriptionItem.AutoRenewStatus?
        public var currentTermStart: Int64?
        public var currentTermEnd: Int64?
        public var expiredAt: Int64?
        public var expirationReason: Chargebee.OmnichannelSubscriptionItem.ExpirationReason?
        public var expirationReasonAtSource: String?
        public var cancelledAt: Int64?
        public var cancellationReason: Chargebee.OmnichannelSubscriptionItem.CancellationReason?
        public var cancellationReasonAtSource: String?
        public var gracePeriodExpiresAt: Int64?
        public var resumesAt: Int64?
        public var resourceVersion: Int64?
        public var omnichannelSubscriptionItemOffers: [Chargebee.OmnichannelSubscriptionItem.OmnichannelSubscriptionItemOffers]?
        public var upcomingRenewal: Chargebee.OmnichannelSubscriptionItem.UpcomingRenewal?
        public var linkedItem: Chargebee.OmnichannelSubscriptionItem.LinkedItem?

        public init(
            id: String,
            itemIdAtSource: String,
            status: Chargebee.OmnichannelSubscriptionItem.Status,
            hasScheduledChanges: Bool,
            updatedAt: Int64,
            itemParentIdAtSource: String? = nil,
            autoRenewStatus: Chargebee.OmnichannelSubscriptionItem.AutoRenewStatus? = nil,
            currentTermStart: Int64? = nil,
            currentTermEnd: Int64? = nil,
            expiredAt: Int64? = nil,
            expirationReason: Chargebee.OmnichannelSubscriptionItem.ExpirationReason? = nil,
            expirationReasonAtSource: String? = nil,
            cancelledAt: Int64? = nil,
            cancellationReason: Chargebee.OmnichannelSubscriptionItem.CancellationReason? = nil,
            cancellationReasonAtSource: String? = nil,
            gracePeriodExpiresAt: Int64? = nil,
            resumesAt: Int64? = nil,
            resourceVersion: Int64? = nil,
            omnichannelSubscriptionItemOffers: [Chargebee.OmnichannelSubscriptionItem.OmnichannelSubscriptionItemOffers]? = nil,
            upcomingRenewal: Chargebee.OmnichannelSubscriptionItem.UpcomingRenewal? = nil,
            linkedItem: Chargebee.OmnichannelSubscriptionItem.LinkedItem? = nil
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

extension Chargebee.OmnichannelSubscriptionItem.Status {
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

extension Chargebee.OmnichannelSubscriptionItem.AutoRenewStatus {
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

extension Chargebee.OmnichannelSubscriptionItem.ExpirationReason {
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

extension Chargebee.OmnichannelSubscriptionItem.CancellationReason {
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

extension Chargebee.OmnichannelSubscriptionItem.OmnichannelSubscriptionItemOffers.Category {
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

extension Chargebee.OmnichannelSubscriptionItem.OmnichannelSubscriptionItemOffers.TypeValue {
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

extension Chargebee.OmnichannelSubscriptionItem.OmnichannelSubscriptionItemOffers.DiscountType {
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

extension Chargebee.OmnichannelSubscriptionItem.OmnichannelSubscriptionItemOffers {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case introductory
        case promotional
        case developerDetermined
        case other(String)
    }
}

extension Chargebee.OmnichannelSubscriptionItem.OmnichannelSubscriptionItemOffers {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case freeTrial
        case payUpFront
        case payAsYouGo
        case other(String)
    }
}

extension Chargebee.OmnichannelSubscriptionItem.OmnichannelSubscriptionItemOffers {
    public enum DiscountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedAmount
        case percentage
        case price
        case other(String)
    }
}

extension Chargebee.OmnichannelSubscriptionItem {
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

extension Chargebee.OmnichannelSubscriptionItem {
    public enum AutoRenewStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case on
        case other(String)
    }
}

extension Chargebee.OmnichannelSubscriptionItem {
    public enum ExpirationReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case billingError
        case productNotAvailable
        case other
        case subscriptionNotFoundInSource
        case otherValue(String)
    }
}

extension Chargebee.OmnichannelSubscriptionItem {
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

extension Chargebee.OmnichannelSubscriptionItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OmnichannelSubscriptionItemOffers: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var category: Chargebee.OmnichannelSubscriptionItem.OmnichannelSubscriptionItemOffers.Category
        public var type: Chargebee.OmnichannelSubscriptionItem.OmnichannelSubscriptionItemOffers.TypeValue
        public var duration: String
        public var offerIdAtSource: String?
        public var categoryAtSource: String?
        public var typeAtSource: String?
        public var discountType: Chargebee.OmnichannelSubscriptionItem.OmnichannelSubscriptionItemOffers.DiscountType?
        public var percentage: Double?
        public var priceCurrency: String?
        public var priceUnits: Int64?
        public var priceNanos: Int64?
        public var offerTermStart: Int64?
        public var offerTermEnd: Int64?
        public var resourceVersion: Int64?

        public init(
            id: String,
            category: Chargebee.OmnichannelSubscriptionItem.OmnichannelSubscriptionItemOffers.Category,
            type: Chargebee.OmnichannelSubscriptionItem.OmnichannelSubscriptionItemOffers.TypeValue,
            duration: String,
            offerIdAtSource: String? = nil,
            categoryAtSource: String? = nil,
            typeAtSource: String? = nil,
            discountType: Chargebee.OmnichannelSubscriptionItem.OmnichannelSubscriptionItemOffers.DiscountType? = nil,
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

extension Chargebee.OmnichannelSubscriptionItem {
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

extension Chargebee.OmnichannelSubscriptionItem {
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
