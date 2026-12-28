public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentSchedule: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var schemeId: String
        public let entityType: Chargebee.PaymentSchedule.EntityType
        public var entityId: String
        public var createdAt: Int64
        public var amount: Int64?
        public var resourceVersion: Int64?
        public var updatedAt: Int64?
        public var currencyCode: String?
        public var scheduleEntries: [Chargebee.PaymentSchedule.ScheduleEntries]?
        public var referenceTransactions: [Chargebee.PaymentSchedule.ReferenceTransactions]?

        public init(
            id: String,
            schemeId: String,
            entityId: String,
            createdAt: Int64,
            amount: Int64? = nil,
            resourceVersion: Int64? = nil,
            updatedAt: Int64? = nil,
            currencyCode: String? = nil,
            scheduleEntries: [Chargebee.PaymentSchedule.ScheduleEntries]? = nil,
            referenceTransactions: [Chargebee.PaymentSchedule.ReferenceTransactions]? = nil
        ) {
            self.id = id
            self.schemeId = schemeId
            self.entityId = entityId
            self.createdAt = createdAt
            self.amount = amount
            self.resourceVersion = resourceVersion
            self.updatedAt = updatedAt
            self.currencyCode = currencyCode
            self.scheduleEntries = scheduleEntries
            self.referenceTransactions = referenceTransactions
            self.entityType = .invoice
        }

        private init(
            id: String,
            schemeId: String,
            entityType: Chargebee.PaymentSchedule.EntityType,
            entityId: String,
            createdAt: Int64,
            amount: Int64?,
            resourceVersion: Int64?,
            updatedAt: Int64?,
            currencyCode: String?,
            scheduleEntries: [Chargebee.PaymentSchedule.ScheduleEntries]?,
            referenceTransactions: [Chargebee.PaymentSchedule.ReferenceTransactions]?
        ) {
            self.id = id
            self.schemeId = schemeId
            self.entityType = entityType
            self.entityId = entityId
            self.createdAt = createdAt
            self.amount = amount
            self.resourceVersion = resourceVersion
            self.updatedAt = updatedAt
            self.currencyCode = currencyCode
            self.scheduleEntries = scheduleEntries
            self.referenceTransactions = referenceTransactions
        }
    }
}

extension Chargebee.PaymentSchedule.EntityType {
    public var description: String { rawValue }
}

extension Chargebee.PaymentSchedule.ScheduleEntries.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "posted": .posted
            case "payment_due": .paymentDue
            case "paid": .paid
            case "voided": .voided
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .posted: "posted"
        case .paymentDue: "payment_due"
        case .paid: "paid"
        case .voided: "voided"
        case .other(let value): value
        }
    }
}

extension Chargebee.PaymentSchedule.ScheduleEntries {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case posted
        case paymentDue
        case paid
        case voided
        case other(String)
    }
}

extension Chargebee.PaymentSchedule.ReferenceTransactions.TxnStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "success": .success
            case "voided": .voided
            case "failure": .failure
            case "timeout": .timeout
            case "needs_attention": .needsAttention
            case "late_failure": .lateFailure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .success: "success"
        case .voided: "voided"
        case .failure: "failure"
        case .timeout: "timeout"
        case .needsAttention: "needs_attention"
        case .lateFailure: "late_failure"
        case .other(let value): value
        }
    }
}

extension Chargebee.PaymentSchedule.ReferenceTransactions {
    public enum TxnStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case success
        case voided
        case failure
        case timeout
        case needsAttention
        case lateFailure
        case other(String)
    }
}

extension Chargebee.PaymentSchedule {
    public enum EntityType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invoice
    }
}

extension Chargebee.PaymentSchedule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleEntries: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var date: Int64
        public var amount: Int64
        public var scheduledAmount: Int64
        public var status: Chargebee.PaymentSchedule.ScheduleEntries.Status

        public init(id: String, date: Int64, amount: Int64, scheduledAmount: Int64, status: Chargebee.PaymentSchedule.ScheduleEntries.Status) {
            self.id = id
            self.date = date
            self.amount = amount
            self.scheduledAmount = scheduledAmount
            self.status = status
        }
    }
}

extension Chargebee.PaymentSchedule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReferenceTransactions: Hashable, Sendable, JSON.Coded {
        public var scheduleEntryId: String
        public var txnId: String
        public var appliedAmount: Int64?
        public var txnStatus: Chargebee.PaymentSchedule.ReferenceTransactions.TxnStatus?
        public var txnDate: Int64?
        public var txnAmount: Int64?

        public init(
            scheduleEntryId: String,
            txnId: String,
            appliedAmount: Int64? = nil,
            txnStatus: Chargebee.PaymentSchedule.ReferenceTransactions.TxnStatus? = nil,
            txnDate: Int64? = nil,
            txnAmount: Int64? = nil
        ) {
            self.scheduleEntryId = scheduleEntryId
            self.txnId = txnId
            self.appliedAmount = appliedAmount
            self.txnStatus = txnStatus
            self.txnDate = txnDate
            self.txnAmount = txnAmount
        }
    }
}
