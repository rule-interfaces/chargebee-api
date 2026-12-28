public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersonalizedOffer: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var offerId: String
        public var content: Chargebee.PersonalizedOffer.Content
        public var options: [Chargebee.PersonalizedOffer.Options]

        public init(id: String, offerId: String, content: Chargebee.PersonalizedOffer.Content, options: [Chargebee.PersonalizedOffer.Options]) {
            self.id = id
            self.offerId = offerId
            self.content = content
            self.options = options
        }
    }
}

extension Chargebee.PersonalizedOffer.Options.ProcessingType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "billing_update": .billingUpdate
            case "checkout": .checkout
            case "url_redirect": .urlRedirect
            case "webhook": .webhook
            case "email": .email
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .billingUpdate: "billing_update"
        case .checkout: "checkout"
        case .urlRedirect: "url_redirect"
        case .webhook: "webhook"
        case .email: "email"
        case .other(let value): value
        }
    }
}

extension Chargebee.PersonalizedOffer.Options.ProcessingLayout {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_app": .inApp
            case "full_page": .fullPage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inApp: "in_app"
        case .fullPage: "full_page"
        case .other(let value): value
        }
    }
}

extension Chargebee.PersonalizedOffer.Options {
    public enum ProcessingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case billingUpdate
        case checkout
        case urlRedirect
        case webhook
        case email
        case other(String)
    }
}

extension Chargebee.PersonalizedOffer.Options {
    public enum ProcessingLayout: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inApp
        case fullPage
        case other(String)
    }
}

extension Chargebee.PersonalizedOffer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Content: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var description: String

        public init(title: String, description: String) {
            self.title = title
            self.description = description
        }
    }
}

extension Chargebee.PersonalizedOffer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var label: String
        public var processingType: Chargebee.PersonalizedOffer.Options.ProcessingType
        public var processingLayout: Chargebee.PersonalizedOffer.Options.ProcessingLayout
        public var redirectUrl: String

        public init(
            id: String,
            label: String,
            processingType: Chargebee.PersonalizedOffer.Options.ProcessingType,
            processingLayout: Chargebee.PersonalizedOffer.Options.ProcessingLayout,
            redirectUrl: String
        ) {
            self.id = id
            self.label = label
            self.processingType = processingType
            self.processingLayout = processingLayout
            self.redirectUrl = redirectUrl
        }
    }
}
