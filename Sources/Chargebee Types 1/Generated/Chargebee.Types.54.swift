public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollectionsReminderSequence: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var invoiceId: String
        public var customerId: String
        public var status: Chargebee.CollectionsReminderSequence.Status
        public var createdAt: Int64
        public var updatedAt: Int64
        public var pausedUntil: Int64?
        public var pauseNote: String?
        public var startedAt: Int64?
        public var completedAt: Int64?
        public var resourceVersion: Int64?
        public var actionLogs: [Chargebee.CollectionsReminderSequence.ActionLogs]?

        public init(
            id: String,
            invoiceId: String,
            customerId: String,
            status: Chargebee.CollectionsReminderSequence.Status,
            createdAt: Int64,
            updatedAt: Int64,
            pausedUntil: Int64? = nil,
            pauseNote: String? = nil,
            startedAt: Int64? = nil,
            completedAt: Int64? = nil,
            resourceVersion: Int64? = nil,
            actionLogs: [Chargebee.CollectionsReminderSequence.ActionLogs]? = nil
        ) {
            self.id = id
            self.invoiceId = invoiceId
            self.customerId = customerId
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.pausedUntil = pausedUntil
            self.pauseNote = pauseNote
            self.startedAt = startedAt
            self.completedAt = completedAt
            self.resourceVersion = resourceVersion
            self.actionLogs = actionLogs
        }
    }
}

extension Chargebee.CollectionsReminderSequence.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "completed": .completed
            case "paused": .paused
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .completed: "completed"
        case .paused: "paused"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Chargebee.CollectionsReminderSequence.ActionLogs.ActionType {
    public var description: String { rawValue }
}

extension Chargebee.CollectionsReminderSequence.ActionLogs.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "completed": .completed
            case "scheduled": .scheduled
            case "skipped": .skipped
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "completed"
        case .scheduled: "scheduled"
        case .skipped: "skipped"
        case .other(let value): value
        }
    }
}

extension Chargebee.CollectionsReminderSequence.ActionLogs.ReasonCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "date_already_passed": .dateAlreadyPassed
            case "before_invoice_date": .beforeInvoiceDate
            case "trigger_event_not_received": .triggerEventNotReceived
            case "sequence_paused": .sequencePaused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dateAlreadyPassed: "date_already_passed"
        case .beforeInvoiceDate: "before_invoice_date"
        case .triggerEventNotReceived: "trigger_event_not_received"
        case .sequencePaused: "sequence_paused"
        case .other(let value): value
        }
    }
}

extension Chargebee.CollectionsReminderSequence.ActionLogs {
    public enum ActionType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendEmail = "send_email"
    }
}

extension Chargebee.CollectionsReminderSequence.ActionLogs {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case scheduled
        case skipped
        case other(String)
    }
}

extension Chargebee.CollectionsReminderSequence.ActionLogs {
    public enum ReasonCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dateAlreadyPassed
        case beforeInvoiceDate
        case triggerEventNotReceived
        case sequencePaused
        case other(String)
    }
}

extension Chargebee.CollectionsReminderSequence {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case completed
        case paused
        case failed
        case other(String)
    }
}

extension Chargebee.CollectionsReminderSequence {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionLogs: Hashable, Sendable, JSON.Coded {
        public let actionType: Chargebee.CollectionsReminderSequence.ActionLogs.ActionType
        public var status: Chargebee.CollectionsReminderSequence.ActionLogs.Status
        public var reasonCode: Chargebee.CollectionsReminderSequence.ActionLogs.ReasonCode?
        public var executedAt: Int64?
        public var scheduledAt: Int64?

        public init(
            status: Chargebee.CollectionsReminderSequence.ActionLogs.Status,
            reasonCode: Chargebee.CollectionsReminderSequence.ActionLogs.ReasonCode? = nil,
            executedAt: Int64? = nil,
            scheduledAt: Int64? = nil
        ) {
            self.status = status
            self.reasonCode = reasonCode
            self.executedAt = executedAt
            self.scheduledAt = scheduledAt
            self.actionType = .sendEmail
        }

        private init(
            actionType: Chargebee.CollectionsReminderSequence.ActionLogs.ActionType,
            status: Chargebee.CollectionsReminderSequence.ActionLogs.Status,
            reasonCode: Chargebee.CollectionsReminderSequence.ActionLogs.ReasonCode?,
            executedAt: Int64?,
            scheduledAt: Int64?
        ) {
            self.actionType = actionType
            self.status = status
            self.reasonCode = reasonCode
            self.executedAt = executedAt
            self.scheduledAt = scheduledAt
        }
    }
}
