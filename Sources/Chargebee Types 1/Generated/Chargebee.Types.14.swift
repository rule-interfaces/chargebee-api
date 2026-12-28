public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailLog: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var fromAddress: String
        public var toAddress: String
        public var subject: String
        public var status: Chargebee.EmailLog.Status
        public var templateName: String?
        public var sentOn: Int64?
        public var customerId: String?
        public var emailConversationId: String?
        public var siteId: String?
        public var businessEntityId: String?
        public var brandId: String?
        public var errorMessage: String?

        public init(
            id: String,
            fromAddress: String,
            toAddress: String,
            subject: String,
            status: Chargebee.EmailLog.Status,
            templateName: String? = nil,
            sentOn: Int64? = nil,
            customerId: String? = nil,
            emailConversationId: String? = nil,
            siteId: String? = nil,
            businessEntityId: String? = nil,
            brandId: String? = nil,
            errorMessage: String? = nil
        ) {
            self.id = id
            self.fromAddress = fromAddress
            self.toAddress = toAddress
            self.subject = subject
            self.status = status
            self.templateName = templateName
            self.sentOn = sentOn
            self.customerId = customerId
            self.emailConversationId = emailConversationId
            self.siteId = siteId
            self.businessEntityId = businessEntityId
            self.brandId = brandId
            self.errorMessage = errorMessage
        }
    }
}

extension Chargebee.EmailLog.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "scheduled": .scheduled
            case "rescheduled": .rescheduled
            case "succeeded": .succeeded
            case "failed": .failed
            case "deferred": .deferred
            case "delivered": .delivered
            case "opened": .opened
            case "bounced": .bounced
            case "dropped": .dropped
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scheduled: "scheduled"
        case .rescheduled: "rescheduled"
        case .succeeded: "succeeded"
        case .failed: "failed"
        case .deferred: "deferred"
        case .delivered: "delivered"
        case .opened: "opened"
        case .bounced: "bounced"
        case .dropped: "dropped"
        case .other(let value): value
        }
    }
}

extension Chargebee.EmailLog {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduled
        case rescheduled
        case succeeded
        case failed
        case deferred
        case delivered
        case opened
        case bounced
        case dropped
        case other(String)
    }
}
