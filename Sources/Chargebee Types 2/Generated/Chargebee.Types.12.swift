public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromotionalCredit: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var customerId: String
        public var type: Chargebee.PromotionalCredit.TypeValue
        public var amount: Int64
        public var currencyCode: String
        public var description: String
        public var creditType: Chargebee.PromotionalCredit.CreditType
        public var closingBalance: Int64
        public var createdAt: Int64
        public var amountInDecimal: String?
        public var reference: String?
        public var doneBy: String?
        public var businessEntityId: String?

        public init(
            id: String,
            customerId: String,
            type: Chargebee.PromotionalCredit.TypeValue,
            amount: Int64,
            currencyCode: String,
            description: String,
            creditType: Chargebee.PromotionalCredit.CreditType,
            closingBalance: Int64,
            createdAt: Int64,
            amountInDecimal: String? = nil,
            reference: String? = nil,
            doneBy: String? = nil,
            businessEntityId: String? = nil
        ) {
            self.id = id
            self.customerId = customerId
            self.type = type
            self.amount = amount
            self.currencyCode = currencyCode
            self.description = description
            self.creditType = creditType
            self.closingBalance = closingBalance
            self.createdAt = createdAt
            self.amountInDecimal = amountInDecimal
            self.reference = reference
            self.doneBy = doneBy
            self.businessEntityId = businessEntityId
        }
    }
}

extension Chargebee.PromotionalCredit.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "increment": .increment
            case "decrement": .decrement
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .increment: "increment"
        case .decrement: "decrement"
        case .other(let value): value
        }
    }
}

extension Chargebee.PromotionalCredit.CreditType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "loyalty_credits": .loyaltyCredits
            case "referral_rewards": .referralRewards
            case "general": .general
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .loyaltyCredits: "loyalty_credits"
        case .referralRewards: "referral_rewards"
        case .general: "general"
        case .other(let value): value
        }
    }
}

extension Chargebee.PromotionalCredit {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case increment
        case decrement
        case other(String)
    }
}

extension Chargebee.PromotionalCredit {
    public enum CreditType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case loyaltyCredits
        case referralRewards
        case general
        case other(String)
    }
}
