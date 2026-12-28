public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LedgerEntry: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var subscriptionId: String
        public var unitId: String
        public let unitType: Chargebee.LedgerEntry.UnitType
        public var accountType: Chargebee.LedgerEntry.AccountType
        public var amount: String
        public var grantBlockStartBalance: String
        public var grantBlockEndBalance: String
        public var accountStartBalance: String
        public var accountEndBalance: String
        public var type: Chargebee.LedgerEntry.TypeValue
        public var ledgerOperationId: String
        public var grantBlockId: String
        public var createdAt: Int64
        public var modifiedAt: Int64
        public var sequenceNumber: Int64

        public init(
            id: String,
            subscriptionId: String,
            unitId: String,
            accountType: Chargebee.LedgerEntry.AccountType,
            amount: String,
            grantBlockStartBalance: String,
            grantBlockEndBalance: String,
            accountStartBalance: String,
            accountEndBalance: String,
            type: Chargebee.LedgerEntry.TypeValue,
            ledgerOperationId: String,
            grantBlockId: String,
            createdAt: Int64,
            modifiedAt: Int64,
            sequenceNumber: Int64
        ) {
            self.id = id
            self.subscriptionId = subscriptionId
            self.unitId = unitId
            self.accountType = accountType
            self.amount = amount
            self.grantBlockStartBalance = grantBlockStartBalance
            self.grantBlockEndBalance = grantBlockEndBalance
            self.accountStartBalance = accountStartBalance
            self.accountEndBalance = accountEndBalance
            self.type = type
            self.ledgerOperationId = ledgerOperationId
            self.grantBlockId = grantBlockId
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.sequenceNumber = sequenceNumber
            self.unitType = .creditUnit
        }

        private init(
            id: String,
            subscriptionId: String,
            unitId: String,
            unitType: Chargebee.LedgerEntry.UnitType,
            accountType: Chargebee.LedgerEntry.AccountType,
            amount: String,
            grantBlockStartBalance: String,
            grantBlockEndBalance: String,
            accountStartBalance: String,
            accountEndBalance: String,
            type: Chargebee.LedgerEntry.TypeValue,
            ledgerOperationId: String,
            grantBlockId: String,
            createdAt: Int64,
            modifiedAt: Int64,
            sequenceNumber: Int64
        ) {
            self.id = id
            self.subscriptionId = subscriptionId
            self.unitId = unitId
            self.unitType = unitType
            self.accountType = accountType
            self.amount = amount
            self.grantBlockStartBalance = grantBlockStartBalance
            self.grantBlockEndBalance = grantBlockEndBalance
            self.accountStartBalance = accountStartBalance
            self.accountEndBalance = accountEndBalance
            self.type = type
            self.ledgerOperationId = ledgerOperationId
            self.grantBlockId = grantBlockId
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.sequenceNumber = sequenceNumber
        }
    }
}

extension Chargebee.LedgerEntry.UnitType {
    public var description: String { rawValue }
}

extension Chargebee.LedgerEntry.AccountType {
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

extension Chargebee.LedgerEntry.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "credit": .credit
            case "debit": .debit
            case "hold": .hold
            case "unhold": .unhold
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .credit: "credit"
        case .debit: "debit"
        case .hold: "hold"
        case .unhold: "unhold"
        case .other(let value): value
        }
    }
}

extension Chargebee.LedgerEntry {
    public enum UnitType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case creditUnit = "credit_unit"
    }
}

extension Chargebee.LedgerEntry {
    public enum AccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case provisioned
        case overdraft
        case other(String)
    }
}

extension Chargebee.LedgerEntry {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case debit
        case hold
        case unhold
        case other(String)
    }
}
