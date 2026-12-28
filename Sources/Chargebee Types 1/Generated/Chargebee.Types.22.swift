public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostedPage: Hashable, Sendable, JSON.Coded {
        public var brandId: String?
        public var id: String?
        public var type: Chargebee.HostedPage.TypeValue?
        public var url: String?
        public var state: Chargebee.HostedPage.State?
        public var passThruContent: String?
        public var createdAt: Int64?
        public var expiresAt: Int64?
        public var layout: Chargebee.HostedPage.Layout?
        public var content: JSON?
        public var updatedAt: Int64?
        public var resourceVersion: Int64?
        public var checkoutInfo: JSON?
        public var businessEntityId: String?

        public init(
            brandId: String? = nil,
            id: String? = nil,
            type: Chargebee.HostedPage.TypeValue? = nil,
            url: String? = nil,
            state: Chargebee.HostedPage.State? = nil,
            passThruContent: String? = nil,
            createdAt: Int64? = nil,
            expiresAt: Int64? = nil,
            layout: Chargebee.HostedPage.Layout? = nil,
            content: JSON? = nil,
            updatedAt: Int64? = nil,
            resourceVersion: Int64? = nil,
            checkoutInfo: JSON? = nil,
            businessEntityId: String? = nil
        ) {
            self.brandId = brandId
            self.id = id
            self.type = type
            self.url = url
            self.state = state
            self.passThruContent = passThruContent
            self.createdAt = createdAt
            self.expiresAt = expiresAt
            self.layout = layout
            self.content = content
            self.updatedAt = updatedAt
            self.resourceVersion = resourceVersion
            self.checkoutInfo = checkoutInfo
            self.businessEntityId = businessEntityId
        }
    }
}

extension Chargebee.HostedPage.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "checkout_new": .checkoutNew
            case "checkout_existing": .checkoutExisting
            case "manage_payment_sources": .managePaymentSources
            case "collect_now": .collectNow
            case "extend_subscription": .extendSubscription
            case "checkout_one_time": .checkoutOneTime
            case "pre_cancel": .preCancel
            case "view_voucher": .viewVoucher
            case "accept_quote": .acceptQuote
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .checkoutNew: "checkout_new"
        case .checkoutExisting: "checkout_existing"
        case .managePaymentSources: "manage_payment_sources"
        case .collectNow: "collect_now"
        case .extendSubscription: "extend_subscription"
        case .checkoutOneTime: "checkout_one_time"
        case .preCancel: "pre_cancel"
        case .viewVoucher: "view_voucher"
        case .acceptQuote: "accept_quote"
        case .other(let value): value
        }
    }
}

extension Chargebee.HostedPage.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "created": .created
            case "requested": .requested
            case "succeeded": .succeeded
            case "cancelled": .cancelled
            case "acknowledged": .acknowledged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "created"
        case .requested: "requested"
        case .succeeded: "succeeded"
        case .cancelled: "cancelled"
        case .acknowledged: "acknowledged"
        case .other(let value): value
        }
    }
}

extension Chargebee.HostedPage.Layout {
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

extension Chargebee.HostedPage {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case checkoutNew
        case checkoutExisting
        case managePaymentSources
        case collectNow
        case extendSubscription
        case checkoutOneTime
        case preCancel
        case viewVoucher
        case acceptQuote
        case other(String)
    }
}

extension Chargebee.HostedPage {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case requested
        case succeeded
        case cancelled
        case acknowledged
        case other(String)
    }
}

extension Chargebee.HostedPage {
    public enum Layout: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inApp
        case fullPage
        case other(String)
    }
}
