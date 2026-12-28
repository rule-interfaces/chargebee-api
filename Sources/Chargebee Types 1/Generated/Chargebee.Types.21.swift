public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dispute: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var customerId: String
        public var transactionId: String
        public var gatewayAccountId: String
        public var currencyCode: String
        public var amount: Int64
        public var status: Chargebee.Dispute.Status
        public var type: Chargebee.Dispute.TypeValue
        public var isPartialDispute: Bool
        public var createdAt: Int64
        public var idAtGateway: String?
        public var reason: String?
        public var resourceVersion: Int64?
        public var updatedAt: Int64?

        public init(
            id: String,
            customerId: String,
            transactionId: String,
            gatewayAccountId: String,
            currencyCode: String,
            amount: Int64,
            status: Chargebee.Dispute.Status,
            type: Chargebee.Dispute.TypeValue,
            isPartialDispute: Bool,
            createdAt: Int64,
            idAtGateway: String? = nil,
            reason: String? = nil,
            resourceVersion: Int64? = nil,
            updatedAt: Int64? = nil
        ) {
            self.id = id
            self.customerId = customerId
            self.transactionId = transactionId
            self.gatewayAccountId = gatewayAccountId
            self.currencyCode = currencyCode
            self.amount = amount
            self.status = status
            self.type = type
            self.isPartialDispute = isPartialDispute
            self.createdAt = createdAt
            self.idAtGateway = idAtGateway
            self.reason = reason
            self.resourceVersion = resourceVersion
            self.updatedAt = updatedAt
        }
    }
}

extension Chargebee.Dispute.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "initiated": .initiated
            case "funds_withdrawn": .fundsWithdrawn
            case "in_review": .inReview
            case "cancelled": .cancelled
            case "lost": .lost
            case "won": .won
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .initiated: "initiated"
        case .fundsWithdrawn: "funds_withdrawn"
        case .inReview: "in_review"
        case .cancelled: "cancelled"
        case .lost: "lost"
        case .won: "won"
        case .other(let value): value
        }
    }
}

extension Chargebee.Dispute.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "chargeback": .chargeback
            case "inquiry": .inquiry
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .chargeback: "chargeback"
        case .inquiry: "inquiry"
        case .other(let value): value
        }
    }
}

extension Chargebee.Dispute {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case initiated
        case fundsWithdrawn
        case inReview
        case cancelled
        case lost
        case won
        case other(String)
    }
}

extension Chargebee.Dispute {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case chargeback
        case inquiry
        case other(String)
    }
}
