public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LedgerOperation: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var subscriptionId: String
        public var unitId: String
        public let unitType: Chargebee.LedgerOperation.UnitType
        public var type: Chargebee.LedgerOperation.TypeValue
        public var amount: String
        public var provisionedStartBalance: String
        public var provisionedEndBalance: String
        public var overdraftStartBalance: String
        public var overdraftEndBalance: String
        public var ledgerOperationTimestamp: Int64
        public var createdAt: Int64
        public var modifiedAt: Int64
        public var sequenceNumber: Int64
        public var parentLedgerOperationId: String?
        public var autoReleaseTimestamp: Int64?
        public var metadata: JSON?

        public init(
            id: String,
            subscriptionId: String,
            unitId: String,
            type: Chargebee.LedgerOperation.TypeValue,
            amount: String,
            provisionedStartBalance: String,
            provisionedEndBalance: String,
            overdraftStartBalance: String,
            overdraftEndBalance: String,
            ledgerOperationTimestamp: Int64,
            createdAt: Int64,
            modifiedAt: Int64,
            sequenceNumber: Int64,
            parentLedgerOperationId: String? = nil,
            autoReleaseTimestamp: Int64? = nil,
            metadata: JSON? = nil
        ) {
            self.id = id
            self.subscriptionId = subscriptionId
            self.unitId = unitId
            self.type = type
            self.amount = amount
            self.provisionedStartBalance = provisionedStartBalance
            self.provisionedEndBalance = provisionedEndBalance
            self.overdraftStartBalance = overdraftStartBalance
            self.overdraftEndBalance = overdraftEndBalance
            self.ledgerOperationTimestamp = ledgerOperationTimestamp
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.sequenceNumber = sequenceNumber
            self.parentLedgerOperationId = parentLedgerOperationId
            self.autoReleaseTimestamp = autoReleaseTimestamp
            self.metadata = metadata
            self.unitType = .creditUnit
        }

        private init(
            id: String,
            subscriptionId: String,
            unitId: String,
            unitType: Chargebee.LedgerOperation.UnitType,
            type: Chargebee.LedgerOperation.TypeValue,
            amount: String,
            provisionedStartBalance: String,
            provisionedEndBalance: String,
            overdraftStartBalance: String,
            overdraftEndBalance: String,
            ledgerOperationTimestamp: Int64,
            createdAt: Int64,
            modifiedAt: Int64,
            sequenceNumber: Int64,
            parentLedgerOperationId: String?,
            autoReleaseTimestamp: Int64?,
            metadata: JSON?
        ) {
            self.id = id
            self.subscriptionId = subscriptionId
            self.unitId = unitId
            self.unitType = unitType
            self.type = type
            self.amount = amount
            self.provisionedStartBalance = provisionedStartBalance
            self.provisionedEndBalance = provisionedEndBalance
            self.overdraftStartBalance = overdraftStartBalance
            self.overdraftEndBalance = overdraftEndBalance
            self.ledgerOperationTimestamp = ledgerOperationTimestamp
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.sequenceNumber = sequenceNumber
            self.parentLedgerOperationId = parentLedgerOperationId
            self.autoReleaseTimestamp = autoReleaseTimestamp
            self.metadata = metadata
        }
    }
}

extension Chargebee.LedgerOperation.UnitType {
    public var description: String { rawValue }
}

extension Chargebee.LedgerOperation.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allocation": .allocation
            case "capture": .capture
            case "authorize": .authorize
            case "release_authorization": .releaseAuthorization
            case "capture_authorization": .captureAuthorization
            case "expiry": .expiry
            case "void": .void
            case "rollover": .rollover
            case "adjustment": .adjustment
            case "overdraft_settlement": .overdraftSettlement
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allocation: "allocation"
        case .capture: "capture"
        case .authorize: "authorize"
        case .releaseAuthorization: "release_authorization"
        case .captureAuthorization: "capture_authorization"
        case .expiry: "expiry"
        case .void: "void"
        case .rollover: "rollover"
        case .adjustment: "adjustment"
        case .overdraftSettlement: "overdraft_settlement"
        case .other(let value): value
        }
    }
}

extension Chargebee.LedgerOperation {
    public enum UnitType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case creditUnit = "credit_unit"
    }
}

extension Chargebee.LedgerOperation {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allocation
        case capture
        case authorize
        case releaseAuthorization
        case captureAuthorization
        case expiry
        case void
        case rollover
        case adjustment
        case overdraftSettlement
        case other(String)
    }
}
