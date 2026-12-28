public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollectionsDispute: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var customerId: String
        public var invoiceId: String
        public var currencyCode: String
        public var billedAmount: Int64
        public var claimedDeduction: Int64
        public var status: Chargebee.CollectionsDispute.Status
        public var disputeReasonCode: String
        public var openedAt: Int64
        public var createdAt: Int64
        public var updatedAt: Int64
        public var lineItemId: String?
        public var resolvedReasonCode: String?
        public var reason: String?
        public var resolvedAt: Int64?
        public var resourceVersion: Int64?
        public var undisputedAmount: Int64?

        public init(
            id: String,
            customerId: String,
            invoiceId: String,
            currencyCode: String,
            billedAmount: Int64,
            claimedDeduction: Int64,
            status: Chargebee.CollectionsDispute.Status,
            disputeReasonCode: String,
            openedAt: Int64,
            createdAt: Int64,
            updatedAt: Int64,
            lineItemId: String? = nil,
            resolvedReasonCode: String? = nil,
            reason: String? = nil,
            resolvedAt: Int64? = nil,
            resourceVersion: Int64? = nil,
            undisputedAmount: Int64? = nil
        ) {
            self.id = id
            self.customerId = customerId
            self.invoiceId = invoiceId
            self.currencyCode = currencyCode
            self.billedAmount = billedAmount
            self.claimedDeduction = claimedDeduction
            self.status = status
            self.disputeReasonCode = disputeReasonCode
            self.openedAt = openedAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.lineItemId = lineItemId
            self.resolvedReasonCode = resolvedReasonCode
            self.reason = reason
            self.resolvedAt = resolvedAt
            self.resourceVersion = resourceVersion
            self.undisputedAmount = undisputedAmount
        }
    }
}

extension Chargebee.CollectionsDispute.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "open": .open
            case "resolved": .resolved
            case "withdrawn": .withdrawn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "open"
        case .resolved: "resolved"
        case .withdrawn: "withdrawn"
        case .other(let value): value
        }
    }
}

extension Chargebee.CollectionsDispute {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case resolved
        case withdrawn
        case other(String)
    }
}
