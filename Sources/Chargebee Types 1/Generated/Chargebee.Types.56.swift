public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailMessage: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var createdAt: Int64
        public var updatedAt: Int64
        public var emailConversationId: String?
        public var messageType: String?
        public var authorType: Chargebee.EmailMessage.AuthorType?
        public var sendStatus: Chargebee.EmailMessage.SendStatus?
        public var contentHtml: String?
        public var contentText: String?
        public var resourceVersion: Int64?
        public var mailboxId: String?
        public var authorId: String?
        public var authorName: String?
        public var fromEmail: String?
        public var toEmails: [String]?
        public var ccEmails: [String]?
        public var attachments: [Chargebee.EmailMessage.Attachments]?

        public init(
            id: String,
            createdAt: Int64,
            updatedAt: Int64,
            emailConversationId: String? = nil,
            messageType: String? = nil,
            authorType: Chargebee.EmailMessage.AuthorType? = nil,
            sendStatus: Chargebee.EmailMessage.SendStatus? = nil,
            contentHtml: String? = nil,
            contentText: String? = nil,
            resourceVersion: Int64? = nil,
            mailboxId: String? = nil,
            authorId: String? = nil,
            authorName: String? = nil,
            fromEmail: String? = nil,
            toEmails: [String]? = nil,
            ccEmails: [String]? = nil,
            attachments: [Chargebee.EmailMessage.Attachments]? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.emailConversationId = emailConversationId
            self.messageType = messageType
            self.authorType = authorType
            self.sendStatus = sendStatus
            self.contentHtml = contentHtml
            self.contentText = contentText
            self.resourceVersion = resourceVersion
            self.mailboxId = mailboxId
            self.authorId = authorId
            self.authorName = authorName
            self.fromEmail = fromEmail
            self.toEmails = toEmails
            self.ccEmails = ccEmails
            self.attachments = attachments
        }
    }
}

extension Chargebee.EmailMessage.AuthorType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact": .contact
            case "site_user": .siteUser
            case "agent": .agent
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contact: "contact"
        case .siteUser: "site_user"
        case .agent: "agent"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Chargebee.EmailMessage.SendStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "sent": .sent
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .sent: "sent"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Chargebee.EmailMessage {
    public enum AuthorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contact
        case siteUser
        case agent
        case other
        case otherValue(String)
    }
}

extension Chargebee.EmailMessage {
    public enum SendStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case sent
        case failed
        case other(String)
    }
}

extension Chargebee.EmailMessage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attachments: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var createdAt: Int64
        public var updatedAt: Int64
        public var emailMessageId: String?
        public var fileName: String?
        public var contentType: String?
        public var sizeBytes: Int64?
        public var contentDisposition: String?
        public var resourceVersion: Int64?

        public init(
            id: String,
            createdAt: Int64,
            updatedAt: Int64,
            emailMessageId: String? = nil,
            fileName: String? = nil,
            contentType: String? = nil,
            sizeBytes: Int64? = nil,
            contentDisposition: String? = nil,
            resourceVersion: Int64? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.emailMessageId = emailMessageId
            self.fileName = fileName
            self.contentType = contentType
            self.sizeBytes = sizeBytes
            self.contentDisposition = contentDisposition
            self.resourceVersion = resourceVersion
        }
    }
}
