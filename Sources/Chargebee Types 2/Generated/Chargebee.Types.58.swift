public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OmnichannelOneTimeOrderItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var itemIdAtSource: String
        public var createdAt: Int64
        public var itemTypeAtSource: String?
        public var quantity: Int32?
        public var cancelledAt: Int64?
        public var cancellationReason: Chargebee.OmnichannelOneTimeOrderItem.CancellationReason?
        public var resourceVersion: Int64?

        public init(
            id: String,
            itemIdAtSource: String,
            createdAt: Int64,
            itemTypeAtSource: String? = nil,
            quantity: Int32? = nil,
            cancelledAt: Int64? = nil,
            cancellationReason: Chargebee.OmnichannelOneTimeOrderItem.CancellationReason? = nil,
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

extension Chargebee.OmnichannelOneTimeOrderItem.CancellationReason {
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

extension Chargebee.OmnichannelOneTimeOrderItem {
    public enum CancellationReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customerCancelled
        case customerDidNotConsentToPriceIncrease
        case refundedDueToAppIssue
        case refundedForOtherReason
        case merchantRevoked
        case other(String)
    }
}
