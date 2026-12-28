public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollectionsPaymentPromise: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var customerId: String
        public var invoiceId: String
        public var status: Chargebee.CollectionsPaymentPromise.Status
        public var promisedOn: Int64
        public var createdAt: Int64
        public var updatedAt: Int64
        public var reason: String?
        public var promisedBy: String?
        public var resourceVersion: Int64?

        public init(
            id: String,
            customerId: String,
            invoiceId: String,
            status: Chargebee.CollectionsPaymentPromise.Status,
            promisedOn: Int64,
            createdAt: Int64,
            updatedAt: Int64,
            reason: String? = nil,
            promisedBy: String? = nil,
            resourceVersion: Int64? = nil
        ) {
            self.id = id
            self.customerId = customerId
            self.invoiceId = invoiceId
            self.status = status
            self.promisedOn = promisedOn
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.reason = reason
            self.promisedBy = promisedBy
            self.resourceVersion = resourceVersion
        }
    }
}

extension Chargebee.CollectionsPaymentPromise.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "fulfilled": .fulfilled
            case "broken": .broken
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .fulfilled: "fulfilled"
        case .broken: "broken"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension Chargebee.CollectionsPaymentPromise {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case fulfilled
        case broken
        case cancelled
        case other(String)
    }
}
