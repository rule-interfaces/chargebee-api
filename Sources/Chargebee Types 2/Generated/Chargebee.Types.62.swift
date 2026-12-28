public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrivateNote: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var emailConversationId: String
        public var contentHtml: String
        public var createdAt: Int64
        public var updatedAt: Int64
        public var authorType: Chargebee.PrivateNote.AuthorType?
        public var authorId: String?
        public var authorName: String?
        public var contentText: String?
        public var metaData: String?
        public var resourceVersion: Int64?

        public init(
            id: String,
            emailConversationId: String,
            contentHtml: String,
            createdAt: Int64,
            updatedAt: Int64,
            authorType: Chargebee.PrivateNote.AuthorType? = nil,
            authorId: String? = nil,
            authorName: String? = nil,
            contentText: String? = nil,
            metaData: String? = nil,
            resourceVersion: Int64? = nil
        ) {
            self.id = id
            self.emailConversationId = emailConversationId
            self.contentHtml = contentHtml
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.authorType = authorType
            self.authorId = authorId
            self.authorName = authorName
            self.contentText = contentText
            self.metaData = metaData
            self.resourceVersion = resourceVersion
        }
    }
}

extension Chargebee.PrivateNote.AuthorType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "site_user": .siteUser
            case "agent": .agent
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .siteUser: "site_user"
        case .agent: "agent"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Chargebee.PrivateNote {
    public enum AuthorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case siteUser
        case agent
        case other
        case otherValue(String)
    }
}
