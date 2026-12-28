public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LedgerAccountBalance: Hashable, Sendable, JSON.Coded {
        public var subscriptionId: String
        public var unitId: String
        public let unitType: Chargebee.LedgerAccountBalance.UnitType
        public var createdAt: Int64
        public var modifiedAt: Int64
        public var resourceVersion: Int64?
        public var provisionedBalance: Chargebee.LedgerAccountBalance.ProvisionedBalance?
        public var overdraftBalance: Chargebee.LedgerAccountBalance.OverdraftBalance?

        public init(
            subscriptionId: String,
            unitId: String,
            createdAt: Int64,
            modifiedAt: Int64,
            resourceVersion: Int64? = nil,
            provisionedBalance: Chargebee.LedgerAccountBalance.ProvisionedBalance? = nil,
            overdraftBalance: Chargebee.LedgerAccountBalance.OverdraftBalance? = nil
        ) {
            self.subscriptionId = subscriptionId
            self.unitId = unitId
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.resourceVersion = resourceVersion
            self.provisionedBalance = provisionedBalance
            self.overdraftBalance = overdraftBalance
            self.unitType = .creditUnit
        }

        private init(
            subscriptionId: String,
            unitId: String,
            unitType: Chargebee.LedgerAccountBalance.UnitType,
            createdAt: Int64,
            modifiedAt: Int64,
            resourceVersion: Int64?,
            provisionedBalance: Chargebee.LedgerAccountBalance.ProvisionedBalance?,
            overdraftBalance: Chargebee.LedgerAccountBalance.OverdraftBalance?
        ) {
            self.subscriptionId = subscriptionId
            self.unitId = unitId
            self.unitType = unitType
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.resourceVersion = resourceVersion
            self.provisionedBalance = provisionedBalance
            self.overdraftBalance = overdraftBalance
        }
    }
}

extension Chargebee.LedgerAccountBalance.UnitType {
    public var description: String { rawValue }
}

extension Chargebee.LedgerAccountBalance {
    public enum UnitType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case creditUnit = "credit_unit"
    }
}

extension Chargebee.LedgerAccountBalance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProvisionedBalance: Hashable, Sendable, JSON.Coded {
        public var totalBalance: String
        public var usableBalance: String
        public var holdAmount: String

        public init(totalBalance: String, usableBalance: String, holdAmount: String) {
            self.totalBalance = totalBalance
            self.usableBalance = usableBalance
            self.holdAmount = holdAmount
        }
    }
}

extension Chargebee.LedgerAccountBalance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OverdraftBalance: Hashable, Sendable, JSON.Coded {
        public var isUnlimited: Bool
        public var usedAmount: String
        public var holdAmount: String
        public var limit: String?
        public var totalBalance: String?
        public var usableBalance: String?

        public init(isUnlimited: Bool, usedAmount: String, holdAmount: String, limit: String? = nil, totalBalance: String? = nil, usableBalance: String? = nil) {
            self.isUnlimited = isUnlimited
            self.usedAmount = usedAmount
            self.holdAmount = holdAmount
            self.limit = limit
            self.totalBalance = totalBalance
            self.usableBalance = usableBalance
        }
    }
}
