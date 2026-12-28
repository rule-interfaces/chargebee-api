public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GrantBlock: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var subscriptionId: String
        public var unitId: String
        public let unitType: Chargebee.GrantBlock.UnitType
        public var accountType: Chargebee.GrantBlock.AccountType
        public var effectiveFrom: Int64
        public var expiresAt: Int64
        public var status: Chargebee.GrantBlock.Status
        public var grantSource: Chargebee.GrantBlock.GrantSource
        public var createdAt: Int64
        public var modifiedAt: Int64
        public var originGrantBlockId: String?
        public var resourceVersion: Int64?
        public var metadata: JSON?
        public var provisionedBlockBalance: Chargebee.GrantBlock.ProvisionedBlockBalance?
        public var overdraftBlockBalance: Chargebee.GrantBlock.OverdraftBlockBalance?
        public var billingMetadata: Chargebee.GrantBlock.BillingMetadata?

        public init(
            id: String,
            subscriptionId: String,
            unitId: String,
            accountType: Chargebee.GrantBlock.AccountType,
            effectiveFrom: Int64,
            expiresAt: Int64,
            status: Chargebee.GrantBlock.Status,
            grantSource: Chargebee.GrantBlock.GrantSource,
            createdAt: Int64,
            modifiedAt: Int64,
            originGrantBlockId: String? = nil,
            resourceVersion: Int64? = nil,
            metadata: JSON? = nil,
            provisionedBlockBalance: Chargebee.GrantBlock.ProvisionedBlockBalance? = nil,
            overdraftBlockBalance: Chargebee.GrantBlock.OverdraftBlockBalance? = nil,
            billingMetadata: Chargebee.GrantBlock.BillingMetadata? = nil
        ) {
            self.id = id
            self.subscriptionId = subscriptionId
            self.unitId = unitId
            self.accountType = accountType
            self.effectiveFrom = effectiveFrom
            self.expiresAt = expiresAt
            self.status = status
            self.grantSource = grantSource
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.originGrantBlockId = originGrantBlockId
            self.resourceVersion = resourceVersion
            self.metadata = metadata
            self.provisionedBlockBalance = provisionedBlockBalance
            self.overdraftBlockBalance = overdraftBlockBalance
            self.billingMetadata = billingMetadata
            self.unitType = .creditUnit
        }

        private init(
            id: String,
            subscriptionId: String,
            unitId: String,
            unitType: Chargebee.GrantBlock.UnitType,
            accountType: Chargebee.GrantBlock.AccountType,
            effectiveFrom: Int64,
            expiresAt: Int64,
            status: Chargebee.GrantBlock.Status,
            grantSource: Chargebee.GrantBlock.GrantSource,
            createdAt: Int64,
            modifiedAt: Int64,
            originGrantBlockId: String?,
            resourceVersion: Int64?,
            metadata: JSON?,
            provisionedBlockBalance: Chargebee.GrantBlock.ProvisionedBlockBalance?,
            overdraftBlockBalance: Chargebee.GrantBlock.OverdraftBlockBalance?,
            billingMetadata: Chargebee.GrantBlock.BillingMetadata?
        ) {
            self.id = id
            self.subscriptionId = subscriptionId
            self.unitId = unitId
            self.unitType = unitType
            self.accountType = accountType
            self.effectiveFrom = effectiveFrom
            self.expiresAt = expiresAt
            self.status = status
            self.grantSource = grantSource
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.originGrantBlockId = originGrantBlockId
            self.resourceVersion = resourceVersion
            self.metadata = metadata
            self.provisionedBlockBalance = provisionedBlockBalance
            self.overdraftBlockBalance = overdraftBlockBalance
            self.billingMetadata = billingMetadata
        }
    }
}

extension Chargebee.GrantBlock.UnitType {
    public var description: String { rawValue }
}

extension Chargebee.GrantBlock.AccountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "provisioned": .provisioned
            case "overdraft": .overdraft
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .provisioned: "provisioned"
        case .overdraft: "overdraft"
        case .other(let value): value
        }
    }
}

extension Chargebee.GrantBlock.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "available": .available
            case "exhausted": .exhausted
            case "scheduled": .scheduled
            case "in_grace_period": .inGracePeriod
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .available: "available"
        case .exhausted: "exhausted"
        case .scheduled: "scheduled"
        case .inGracePeriod: "in_grace_period"
        case .other(let value): value
        }
    }
}

extension Chargebee.GrantBlock.GrantSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "subscription_created": .subscriptionCreated
            case "subscription_changed": .subscriptionChanged
            case "top_up": .topUp
            case "promotional_grants": .promotionalGrants
            case "rollover": .rollover
            case "grant_renewal": .grantRenewal
            case "subscription_renewed": .subscriptionRenewed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .subscriptionCreated: "subscription_created"
        case .subscriptionChanged: "subscription_changed"
        case .topUp: "top_up"
        case .promotionalGrants: "promotional_grants"
        case .rollover: "rollover"
        case .grantRenewal: "grant_renewal"
        case .subscriptionRenewed: "subscription_renewed"
        case .other(let value): value
        }
    }
}

extension Chargebee.GrantBlock.BillingMetadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItems: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var invoiceNumber: String?
        public var quantity: JSON.Decimal?

        public init(id: String? = nil, invoiceNumber: String? = nil, quantity: JSON.Decimal? = nil) {
            self.id = id
            self.invoiceNumber = invoiceNumber
            self.quantity = quantity
        }
    }
}

extension Chargebee.GrantBlock {
    public enum UnitType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case creditUnit = "credit_unit"
    }
}

extension Chargebee.GrantBlock {
    public enum AccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case provisioned
        case overdraft
        case other(String)
    }
}

extension Chargebee.GrantBlock {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case available
        case exhausted
        case scheduled
        case inGracePeriod
        case other(String)
    }
}

extension Chargebee.GrantBlock {
    public enum GrantSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case subscriptionCreated
        case subscriptionChanged
        case topUp
        case promotionalGrants
        case rollover
        case grantRenewal
        case subscriptionRenewed
        case other(String)
    }
}

extension Chargebee.GrantBlock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProvisionedBlockBalance: Hashable, Sendable, JSON.Coded {
        public var grantedAmount: String?
        public var totalBalance: String?
        public var usableBalance: String?
        public var holdAmount: String?
        public var usedAmount: String?
        public var expiredAmount: String?
        public var rolledOverAmount: String?
        public var voidedAmount: String?

        public init(
            grantedAmount: String? = nil,
            totalBalance: String? = nil,
            usableBalance: String? = nil,
            holdAmount: String? = nil,
            usedAmount: String? = nil,
            expiredAmount: String? = nil,
            rolledOverAmount: String? = nil,
            voidedAmount: String? = nil
        ) {
            self.grantedAmount = grantedAmount
            self.totalBalance = totalBalance
            self.usableBalance = usableBalance
            self.holdAmount = holdAmount
            self.usedAmount = usedAmount
            self.expiredAmount = expiredAmount
            self.rolledOverAmount = rolledOverAmount
            self.voidedAmount = voidedAmount
        }
    }
}

extension Chargebee.GrantBlock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OverdraftBlockBalance: Hashable, Sendable, JSON.Coded {
        public var isUnlimited: Bool
        public var limit: String?
        public var totalBalance: String?
        public var usableBalance: String?
        public var usedAmount: String?

        public init(isUnlimited: Bool, limit: String? = nil, totalBalance: String? = nil, usableBalance: String? = nil, usedAmount: String? = nil) {
            self.isUnlimited = isUnlimited
            self.limit = limit
            self.totalBalance = totalBalance
            self.usableBalance = usableBalance
            self.usedAmount = usedAmount
        }
    }
}

extension Chargebee.GrantBlock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingMetadata: Hashable, Sendable, JSON.Coded {
        public var itemPriceId: String?
        public var lineItems: [Chargebee.GrantBlock.BillingMetadata.LineItems]?

        public init(itemPriceId: String? = nil, lineItems: [Chargebee.GrantBlock.BillingMetadata.LineItems]? = nil) {
            self.itemPriceId = itemPriceId
            self.lineItems = lineItems
        }
    }
}
