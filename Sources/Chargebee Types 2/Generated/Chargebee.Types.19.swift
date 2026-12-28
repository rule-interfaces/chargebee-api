public import Chargebee_Types_1
public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PortalSession: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var token: String
        public var accessUrl: String
        public var status: Chargebee.PortalSession.Status
        public var createdAt: Int64
        public var customerId: String
        public var redirectUrl: String?
        public var expiresAt: Int64?
        public var loginAt: Int64?
        public var logoutAt: Int64?
        public var loginIpaddress: String?
        public var logoutIpaddress: String?
        public var linkedCustomers: [Chargebee.PortalSession.LinkedCustomers]?

        public init(
            id: String,
            token: String,
            accessUrl: String,
            status: Chargebee.PortalSession.Status,
            createdAt: Int64,
            customerId: String,
            redirectUrl: String? = nil,
            expiresAt: Int64? = nil,
            loginAt: Int64? = nil,
            logoutAt: Int64? = nil,
            loginIpaddress: String? = nil,
            logoutIpaddress: String? = nil,
            linkedCustomers: [Chargebee.PortalSession.LinkedCustomers]? = nil
        ) {
            self.id = id
            self.token = token
            self.accessUrl = accessUrl
            self.status = status
            self.createdAt = createdAt
            self.customerId = customerId
            self.redirectUrl = redirectUrl
            self.expiresAt = expiresAt
            self.loginAt = loginAt
            self.logoutAt = logoutAt
            self.loginIpaddress = loginIpaddress
            self.logoutIpaddress = logoutIpaddress
            self.linkedCustomers = linkedCustomers
        }
    }
}

extension Chargebee.PortalSession.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "created": .created
            case "logged_in": .loggedIn
            case "logged_out": .loggedOut
            case "not_yet_activated": .notYetActivated
            case "activated": .activated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "created"
        case .loggedIn: "logged_in"
        case .loggedOut: "logged_out"
        case .notYetActivated: "not_yet_activated"
        case .activated: "activated"
        case .other(let value): value
        }
    }
}

extension Chargebee.PortalSession {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case loggedIn
        case loggedOut
        case notYetActivated
        case activated
        case other(String)
    }
}

extension Chargebee.PortalSession {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkedCustomers: Hashable, Sendable, JSON.Coded {
        public var customerId: String
        public var hasBillingAddress: Bool
        public var hasPaymentMethod: Bool
        public var hasActiveSubscription: Bool
        public var email: Coder::Coder.Text<Email::Email.Address>?

        public init(customerId: String, hasBillingAddress: Bool, hasPaymentMethod: Bool, hasActiveSubscription: Bool, email: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.customerId = customerId
            self.hasBillingAddress = hasBillingAddress
            self.hasPaymentMethod = hasPaymentMethod
            self.hasActiveSubscription = hasActiveSubscription
            self.email = email
        }
    }
}
