public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InAppSubscription: Hashable, Sendable, JSON.Coded {
        public var subscriptionId: String
        public var customerId: String?
        public var planId: String?
        public var storeStatus: Chargebee.InAppSubscription.StoreStatus?
        public var invoiceId: String?

        public init(subscriptionId: String, customerId: String? = nil, planId: String? = nil, storeStatus: Chargebee.InAppSubscription.StoreStatus? = nil, invoiceId: String? = nil) {
            self.subscriptionId = subscriptionId
            self.customerId = customerId
            self.planId = planId
            self.storeStatus = storeStatus
            self.invoiceId = invoiceId
        }
    }
}

extension Chargebee.InAppSubscription.StoreStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_trial": .inTrial
            case "active": .active
            case "cancelled": .cancelled
            case "paused": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inTrial: "in_trial"
        case .active: "active"
        case .cancelled: "cancelled"
        case .paused: "paused"
        case .other(let value): value
        }
    }
}

extension Chargebee.InAppSubscription {
    public enum StoreStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inTrial
        case active
        case cancelled
        case paused
        case other(String)
    }
}
