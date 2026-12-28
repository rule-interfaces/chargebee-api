public import Chargebee_Types
public import Chargebee_Types_1
public import Coder
import Coder_Macros
public import Email
import Email_Form
import Email_JSON
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ChargebeeContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct HostedPages: HostedPages.Interface, Sendable {
        public protocol Interface {
            var checkoutOneTimeForItems: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems { get }
            var extendSubscription: ChargebeeContracts4.HostedPages.ExtendSubscription { get }
            var events: ChargebeeContracts4.HostedPages.Events { get }
            var checkoutGiftForItems: ChargebeeContracts4.HostedPages.CheckoutGiftForItems { get }
            var viewVoucher: ChargebeeContracts4.HostedPages.ViewVoucher { get }
            var collectNow: ChargebeeContracts4.HostedPages.CollectNow { get }
            var acceptQuote: ChargebeeContracts4.HostedPages.AcceptQuote { get }
            var checkoutNewForItems: ChargebeeContracts4.HostedPages.CheckoutNewForItems { get }
            var claimGift: ChargebeeContracts4.HostedPages.ClaimGift { get }
            var checkoutExistingForItems: ChargebeeContracts4.HostedPages.CheckoutExistingForItems { get }
            var preCancel: ChargebeeContracts4.HostedPages.PreCancel { get }
            var retrieveAgreementPdf: ChargebeeContracts4.HostedPages.RetrieveAgreementPdf { get }
            var managePaymentSources: ChargebeeContracts4.HostedPages.ManagePaymentSources { get }
            func list(
                _ query: ChargebeeContracts4.HostedPages.Request.ListQuery,
                _ headers: ChargebeeContracts4.HostedPages.Request.ListHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts4.HostedPages.Reply.List
            func acknowledge(
                hostedPageId: String,
                _ headers: ChargebeeContracts4.HostedPages.Request.AcknowledgeHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts4.HostedPages.Reply.Acknowledge
            func get(hostedPageId: String, _ headers: ChargebeeContracts4.HostedPages.Request.GetHeaders) async throws(Chargebee.Failure) -> ChargebeeContracts4.HostedPages.Reply.Get
        }
    }
}

extension ChargebeeContracts4.HostedPages: HTTP.Interface {}

extension ChargebeeContracts4.HostedPages.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/hosted_pages"
        HTTP.Query.form(ChargebeeContracts4.HostedPages.Request.ListQuery.self)
        HTTP.Header.record(ChargebeeContracts4.HostedPages.Request.ListHeaders.self)
    }
}

extension ChargebeeContracts4.HostedPages.Acknowledge: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/hosted_pages"
        \.hostedPageId
        "acknowledge"
        HTTP.Header.record(ChargebeeContracts4.HostedPages.Request.AcknowledgeHeaders.self)
    }
}

extension ChargebeeContracts4.HostedPages.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/hosted_pages"
        \.hostedPageId
        HTTP.Header.record(ChargebeeContracts4.HostedPages.Request.GetHeaders.self)
    }
}

extension ChargebeeContracts4.HostedPages {
    public enum Request {}
}

extension ChargebeeContracts4.HostedPages.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var offset: String?
        public var id: ChargebeeContracts4.HostedPages.Request.ListQuery.Id?
        public var type: ChargebeeContracts4.HostedPages.Request.ListQuery.TypeValue?
        public var state: ChargebeeContracts4.HostedPages.Request.ListQuery.State?
        public var updatedAt: ChargebeeContracts4.HostedPages.Request.ListQuery.UpdatedAt?

        public init(
            limit: Int32? = nil,
            offset: String? = nil,
            id: ChargebeeContracts4.HostedPages.Request.ListQuery.Id? = nil,
            type: ChargebeeContracts4.HostedPages.Request.ListQuery.TypeValue? = nil,
            state: ChargebeeContracts4.HostedPages.Request.ListQuery.State? = nil,
            updatedAt: ChargebeeContracts4.HostedPages.Request.ListQuery.UpdatedAt? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.id = id
            self.type = type
            self.state = state
            self.updatedAt = updatedAt
        }
    }
}

extension ChargebeeContracts4.HostedPages.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var chargebeeRequestOriginDevice: String?
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginIp: String?
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts4.HostedPages.Request {
    public struct AcknowledgeHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var chargebeeRequestOriginDevice: String?
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginIp: String?
        public var chargebeeEventActions: String?
        public var chargebeeEventEmail: String?
        public var chargebeeEventWebhook: String?
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts4.HostedPages.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var chargebeeRequestOriginDevice: String?
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginIp: String?
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts4.HostedPages {
    public enum Reply {}
}

extension ChargebeeContracts4.HostedPages.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts4.HostedPages.Reply.List.ListValue]
        public var nextOffset: String?

        public init(list: [ChargebeeContracts4.HostedPages.Reply.List.ListValue], nextOffset: String? = nil) {
            self.list = list
            self.nextOffset = nextOffset
        }
    }
}

extension ChargebeeContracts4.HostedPages.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Acknowledge: Hashable, Sendable, JSON.Coded {
        public var hostedPage: Chargebee.HostedPage

        public init(hostedPage: Chargebee.HostedPage) {
            self.hostedPage = hostedPage
        }
    }
}

extension ChargebeeContracts4.HostedPages.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var hostedPage: Chargebee.HostedPage

        public init(hostedPage: Chargebee.HostedPage) {
            self.hostedPage = hostedPage
        }
    }
}

extension ChargebeeContracts4.HostedPages.Request.ListQuery.TypeValue.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.HostedPages.Request.ListQuery.TypeValue.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.HostedPages.Request.ListQuery.TypeValue.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.HostedPages.Request.ListQuery.TypeValue.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.HostedPages.Request.ListQuery.TypeValue {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case checkoutNew = "checkout_new"
        case checkoutExisting = "checkout_existing"
        case managePaymentSources = "manage_payment_sources"
        case collectNow = "collect_now"
        case extendSubscription = "extend_subscription"
        case checkoutOneTime = "checkout_one_time"
        case preCancel = "pre_cancel"
        case viewVoucher = "view_voucher"
        case acceptQuote = "accept_quote"
    }
}

extension ChargebeeContracts4.HostedPages.Request.ListQuery.TypeValue {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case checkoutNew = "checkout_new"
        case checkoutExisting = "checkout_existing"
        case managePaymentSources = "manage_payment_sources"
        case collectNow = "collect_now"
        case extendSubscription = "extend_subscription"
        case checkoutOneTime = "checkout_one_time"
        case preCancel = "pre_cancel"
        case viewVoucher = "view_voucher"
        case acceptQuote = "accept_quote"
    }
}

extension ChargebeeContracts4.HostedPages.Request.ListQuery.TypeValue {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case checkoutNew = "checkout_new"
        case checkoutExisting = "checkout_existing"
        case managePaymentSources = "manage_payment_sources"
        case collectNow = "collect_now"
        case extendSubscription = "extend_subscription"
        case checkoutOneTime = "checkout_one_time"
        case preCancel = "pre_cancel"
        case viewVoucher = "view_voucher"
        case acceptQuote = "accept_quote"
    }
}

extension ChargebeeContracts4.HostedPages.Request.ListQuery.TypeValue {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case checkoutNew = "checkout_new"
        case checkoutExisting = "checkout_existing"
        case managePaymentSources = "manage_payment_sources"
        case collectNow = "collect_now"
        case extendSubscription = "extend_subscription"
        case checkoutOneTime = "checkout_one_time"
        case preCancel = "pre_cancel"
        case viewVoucher = "view_voucher"
        case acceptQuote = "accept_quote"
    }
}

extension ChargebeeContracts4.HostedPages.Request.ListQuery.State.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.HostedPages.Request.ListQuery.State.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.HostedPages.Request.ListQuery.State.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.HostedPages.Request.ListQuery.State.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.HostedPages.Request.ListQuery.State {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case created
        case requested
        case succeeded
        case cancelled
        case acknowledged
    }
}

extension ChargebeeContracts4.HostedPages.Request.ListQuery.State {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case created
        case requested
        case succeeded
        case cancelled
        case acknowledged
    }
}

extension ChargebeeContracts4.HostedPages.Request.ListQuery.State {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case created
        case requested
        case succeeded
        case cancelled
        case acknowledged
    }
}

extension ChargebeeContracts4.HostedPages.Request.ListQuery.State {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case created
        case requested
        case succeeded
        case cancelled
        case acknowledged
    }
}

extension ChargebeeContracts4.HostedPages.Request.ListQuery {
    @Form(keys: .snake)
    public struct Id: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var `in`: String?
        public var notIn: String?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil, in: String? = nil, notIn: String? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts4.HostedPages.Request.ListQuery {
    @Form(keys: .snake)
    public struct TypeValue: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts4.HostedPages.Request.ListQuery.TypeValue.Is?
        public var isNot: ChargebeeContracts4.HostedPages.Request.ListQuery.TypeValue.IsNot?
        public var `in`: ChargebeeContracts4.HostedPages.Request.ListQuery.TypeValue.In?
        public var notIn: ChargebeeContracts4.HostedPages.Request.ListQuery.TypeValue.NotIn?

        public init(
            is: ChargebeeContracts4.HostedPages.Request.ListQuery.TypeValue.Is? = nil,
            isNot: ChargebeeContracts4.HostedPages.Request.ListQuery.TypeValue.IsNot? = nil,
            in: ChargebeeContracts4.HostedPages.Request.ListQuery.TypeValue.In? = nil,
            notIn: ChargebeeContracts4.HostedPages.Request.ListQuery.TypeValue.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts4.HostedPages.Request.ListQuery {
    @Form(keys: .snake)
    public struct State: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts4.HostedPages.Request.ListQuery.State.Is?
        public var isNot: ChargebeeContracts4.HostedPages.Request.ListQuery.State.IsNot?
        public var `in`: ChargebeeContracts4.HostedPages.Request.ListQuery.State.In?
        public var notIn: ChargebeeContracts4.HostedPages.Request.ListQuery.State.NotIn?

        public init(
            is: ChargebeeContracts4.HostedPages.Request.ListQuery.State.Is? = nil,
            isNot: ChargebeeContracts4.HostedPages.Request.ListQuery.State.IsNot? = nil,
            in: ChargebeeContracts4.HostedPages.Request.ListQuery.State.In? = nil,
            notIn: ChargebeeContracts4.HostedPages.Request.ListQuery.State.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts4.HostedPages.Request.ListQuery {
    @Form(keys: .snake)
    public struct UpdatedAt: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var before: String?
        public var on: String?
        public var between: String?

        public init(after: String? = nil, before: String? = nil, on: String? = nil, between: String? = nil) {
            self.after = after
            self.before = before
            self.on = on
            self.between = between
        }
    }
}

extension ChargebeeContracts4.HostedPages.Request.ListHeaders {
    public static var names: [String] {
        ["chargebee-request-origin-device", "chargebee-request-origin-user", "chargebee-request-origin-user-encoded", "chargebee-request-origin-ip", "chargebee-business-entity-id"]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            chargebeeRequestOriginDevice: values.chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: values.chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: values.chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: values.chargebeeRequestOriginIp,
            chargebeeBusinessEntityId: values.chargebeeBusinessEntityId
        )
    }

    public var values: Values {
        .init(
            chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: chargebeeRequestOriginIp,
            chargebeeBusinessEntityId: chargebeeBusinessEntityId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ChargebeeContracts4.HostedPages.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("chargebee-request-origin-device")
        public var chargebeeRequestOriginDevice: String?
        @Named("chargebee-request-origin-user")
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-user-encoded")
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-ip")
        public var chargebeeRequestOriginIp: String?
        @Named("chargebee-business-entity-id")
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts4.HostedPages.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListValue: Hashable, Sendable, JSON.Coded {
        public var hostedPage: Chargebee.HostedPage

        public init(hostedPage: Chargebee.HostedPage) {
            self.hostedPage = hostedPage
        }
    }
}

extension ChargebeeContracts4.HostedPages.Request.AcknowledgeHeaders {
    public static var names: [String] {
        [
            "chargebee-request-origin-device",
            "chargebee-request-origin-user",
            "chargebee-request-origin-user-encoded",
            "chargebee-request-origin-ip",
            "chargebee-event-actions",
            "chargebee-event-email",
            "chargebee-event-webhook",
            "chargebee-business-entity-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            chargebeeRequestOriginDevice: values.chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: values.chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: values.chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: values.chargebeeRequestOriginIp,
            chargebeeEventActions: values.chargebeeEventActions,
            chargebeeEventEmail: values.chargebeeEventEmail,
            chargebeeEventWebhook: values.chargebeeEventWebhook,
            chargebeeBusinessEntityId: values.chargebeeBusinessEntityId
        )
    }

    public var values: Values {
        .init(
            chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: chargebeeRequestOriginIp,
            chargebeeEventActions: chargebeeEventActions,
            chargebeeEventEmail: chargebeeEventEmail,
            chargebeeEventWebhook: chargebeeEventWebhook,
            chargebeeBusinessEntityId: chargebeeBusinessEntityId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ChargebeeContracts4.HostedPages.Request.AcknowledgeHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("chargebee-request-origin-device")
        public var chargebeeRequestOriginDevice: String?
        @Named("chargebee-request-origin-user")
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-user-encoded")
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-ip")
        public var chargebeeRequestOriginIp: String?
        @Named("chargebee-event-actions")
        public var chargebeeEventActions: String?
        @Named("chargebee-event-email")
        public var chargebeeEventEmail: String?
        @Named("chargebee-event-webhook")
        public var chargebeeEventWebhook: String?
        @Named("chargebee-business-entity-id")
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts4.HostedPages.Request.GetHeaders {
    public static var names: [String] {
        ["chargebee-request-origin-device", "chargebee-request-origin-user", "chargebee-request-origin-user-encoded", "chargebee-request-origin-ip", "chargebee-business-entity-id"]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            chargebeeRequestOriginDevice: values.chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: values.chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: values.chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: values.chargebeeRequestOriginIp,
            chargebeeBusinessEntityId: values.chargebeeBusinessEntityId
        )
    }

    public var values: Values {
        .init(
            chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: chargebeeRequestOriginIp,
            chargebeeBusinessEntityId: chargebeeBusinessEntityId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ChargebeeContracts4.HostedPages.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("chargebee-request-origin-device")
        public var chargebeeRequestOriginDevice: String?
        @Named("chargebee-request-origin-user")
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-user-encoded")
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-ip")
        public var chargebeeRequestOriginIp: String?
        @Named("chargebee-business-entity-id")
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}
