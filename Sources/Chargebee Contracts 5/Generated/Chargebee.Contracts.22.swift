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

extension ChargebeeContracts5.Exports {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invoices: Invoices.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ChargebeeContracts5.Exports.Invoices.Request.CreateHeaders,
                _ request: ChargebeeContracts5.Exports.Invoices.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.Invoices.Reply.Create
        }
    }
}

extension ChargebeeContracts5.Exports.Invoices: HTTP.Interface {}

extension ChargebeeContracts5.Exports.Invoices.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/exports/invoices"
        HTTP.Header.record(ChargebeeContracts5.Exports.Invoices.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts5.Exports.Invoices.Request.Create.self)
    }
}

extension ChargebeeContracts5.Exports.Invoices {
    public enum Request {}
}

extension ChargebeeContracts5.Exports.Invoices.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts5.Exports.Invoices.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var paymentOwner: ChargebeeContracts5.Exports.Invoices.Request.Create.PaymentOwner?
        public var invoice: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice?

        @inline(never)
        public init(paymentOwner: ChargebeeContracts5.Exports.Invoices.Request.Create.PaymentOwner? = nil, invoice: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice? = nil) {
            self.paymentOwner = paymentOwner
            self.invoice = invoice
        }
    }
}

extension ChargebeeContracts5.Exports.Invoices {
    public enum Reply {}
}

extension ChargebeeContracts5.Exports.Invoices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var export: Chargebee.Export

        public init(export: Chargebee.Export) {
            self.export = export
        }
    }
}

extension ChargebeeContracts5.Exports.Invoices.Request.CreateHeaders {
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

extension ChargebeeContracts5.Exports.Invoices.Request.CreateHeaders {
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

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.SubscriptionId.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.SubscriptionId {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Recurring.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Recurring {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Status.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Status.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Status.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Status.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Status {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case paid
        case posted
        case paymentDue = "payment_due"
        case notPaid = "not_paid"
        case voided
        case pending
    }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Status {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case paid
        case posted
        case paymentDue = "payment_due"
        case notPaid = "not_paid"
        case voided
        case pending
    }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Status {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case paid
        case posted
        case paymentDue = "payment_due"
        case notPaid = "not_paid"
        case voided
        case pending
    }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Status {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case paid
        case posted
        case paymentDue = "payment_due"
        case notPaid = "not_paid"
        case voided
        case pending
    }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.PriceType.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.PriceType.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.PriceType.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.PriceType.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.PriceType {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case taxExclusive = "tax_exclusive"
        case taxInclusive = "tax_inclusive"
    }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.PriceType {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case taxExclusive = "tax_exclusive"
        case taxInclusive = "tax_inclusive"
    }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.PriceType {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case taxExclusive = "tax_exclusive"
        case taxInclusive = "tax_inclusive"
    }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.PriceType {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case taxExclusive = "tax_exclusive"
        case taxInclusive = "tax_inclusive"
    }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.DunningStatus.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.DunningStatus.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.DunningStatus.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.DunningStatus.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.DunningStatus.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.DunningStatus {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inProgress = "in_progress"
        case exhausted
        case stopped
        case success
    }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.DunningStatus {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inProgress = "in_progress"
        case exhausted
        case stopped
        case success
    }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.DunningStatus {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inProgress = "in_progress"
        case exhausted
        case stopped
        case success
    }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.DunningStatus {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inProgress = "in_progress"
        case exhausted
        case stopped
        case success
    }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.DunningStatus {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Channel.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Channel.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Channel.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Channel.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Channel {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Channel {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Channel {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Channel {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice {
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

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice {
    @Form(keys: .snake)
    public struct SubscriptionId: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var isPresent: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.SubscriptionId.IsPresent?
        public var `in`: String?
        public var notIn: String?

        public init(
            is: String? = nil,
            isNot: String? = nil,
            startsWith: String? = nil,
            isPresent: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.SubscriptionId.IsPresent? = nil,
            in: String? = nil,
            notIn: String? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
            self.isPresent = isPresent
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice {
    @Form(keys: .snake)
    public struct CustomerId: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice {
    @Form(keys: .snake)
    public struct Recurring: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Recurring.Is?

        public init(is: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Recurring.Is? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice {
    @Form(keys: .snake)
    public struct Status: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Status.Is?
        public var isNot: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Status.IsNot?
        public var `in`: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Status.In?
        public var notIn: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Status.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Status.Is? = nil,
            isNot: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Status.IsNot? = nil,
            in: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Status.In? = nil,
            notIn: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Status.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice {
    @Form(keys: .snake)
    public struct PriceType: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.PriceType.Is?
        public var isNot: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.PriceType.IsNot?
        public var `in`: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.PriceType.In?
        public var notIn: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.PriceType.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.PriceType.Is? = nil,
            isNot: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.PriceType.IsNot? = nil,
            in: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.PriceType.In? = nil,
            notIn: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.PriceType.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice {
    @Form(keys: .snake)
    public struct Date: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice {
    @Form(keys: .snake)
    public struct PaidAt: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice {
    @Form(keys: .snake)
    public struct Total: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var lt: String?
        public var lte: String?
        public var gt: String?
        public var gte: String?
        public var between: String?

        public init(is: String? = nil, isNot: String? = nil, lt: String? = nil, lte: String? = nil, gt: String? = nil, gte: String? = nil, between: String? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.lt = lt
            self.lte = lte
            self.gt = gt
            self.gte = gte
            self.between = between
        }
    }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice {
    @Form(keys: .snake)
    public struct AmountPaid: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var lt: String?
        public var lte: String?
        public var gt: String?
        public var gte: String?
        public var between: String?

        public init(is: String? = nil, isNot: String? = nil, lt: String? = nil, lte: String? = nil, gt: String? = nil, gte: String? = nil, between: String? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.lt = lt
            self.lte = lte
            self.gt = gt
            self.gte = gte
            self.between = between
        }
    }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice {
    @Form(keys: .snake)
    public struct AmountAdjusted: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var lt: String?
        public var lte: String?
        public var gt: String?
        public var gte: String?
        public var between: String?

        public init(is: String? = nil, isNot: String? = nil, lt: String? = nil, lte: String? = nil, gt: String? = nil, gte: String? = nil, between: String? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.lt = lt
            self.lte = lte
            self.gt = gt
            self.gte = gte
            self.between = between
        }
    }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice {
    @Form(keys: .snake)
    public struct CreditsApplied: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var lt: String?
        public var lte: String?
        public var gt: String?
        public var gte: String?
        public var between: String?

        public init(is: String? = nil, isNot: String? = nil, lt: String? = nil, lte: String? = nil, gt: String? = nil, gte: String? = nil, between: String? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.lt = lt
            self.lte = lte
            self.gt = gt
            self.gte = gte
            self.between = between
        }
    }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice {
    @Form(keys: .snake)
    public struct AmountDue: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var lt: String?
        public var lte: String?
        public var gt: String?
        public var gte: String?
        public var between: String?

        public init(is: String? = nil, isNot: String? = nil, lt: String? = nil, lte: String? = nil, gt: String? = nil, gte: String? = nil, between: String? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.lt = lt
            self.lte = lte
            self.gt = gt
            self.gte = gte
            self.between = between
        }
    }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice {
    @Form(keys: .snake)
    public struct DunningStatus: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.DunningStatus.Is?
        public var isNot: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.DunningStatus.IsNot?
        public var `in`: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.DunningStatus.In?
        public var notIn: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.DunningStatus.NotIn?
        public var isPresent: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.DunningStatus.IsPresent?

        public init(
            is: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.DunningStatus.Is? = nil,
            isNot: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.DunningStatus.IsNot? = nil,
            in: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.DunningStatus.In? = nil,
            notIn: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.DunningStatus.NotIn? = nil,
            isPresent: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.DunningStatus.IsPresent? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
            self.isPresent = isPresent
        }
    }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice {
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

extension ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice {
    @Form(keys: .snake)
    public struct Channel: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Channel.Is?
        public var isNot: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Channel.IsNot?
        public var `in`: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Channel.In?
        public var notIn: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Channel.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Channel.Is? = nil,
            isNot: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Channel.IsNot? = nil,
            in: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Channel.In? = nil,
            notIn: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Channel.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.Invoices.Request.Create {
    @Form(keys: .snake)
    public struct PaymentOwner: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.Exports.Invoices.Request.Create {
    @Form(keys: .snake)
    public struct Invoice: Hashable, Sendable, Form.Coded {
        public var id: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Id?
        public var subscriptionId: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.SubscriptionId?
        public var customerId: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.CustomerId?
        public var recurring: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Recurring?
        public var status: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Status?
        public var priceType: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.PriceType?
        public var date: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Date?
        public var paidAt: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.PaidAt?
        public var total: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Total?
        public var amountPaid: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.AmountPaid?
        public var amountAdjusted: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.AmountAdjusted?
        public var creditsApplied: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.CreditsApplied?
        public var amountDue: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.AmountDue?
        public var dunningStatus: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.DunningStatus?
        public var updatedAt: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.UpdatedAt?
        public var channel: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Channel?

        @inline(never)
        public init(
            id: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Id? = nil,
            subscriptionId: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.SubscriptionId? = nil,
            customerId: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.CustomerId? = nil,
            recurring: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Recurring? = nil,
            status: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Status? = nil,
            priceType: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.PriceType? = nil,
            date: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Date? = nil,
            paidAt: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.PaidAt? = nil,
            total: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Total? = nil,
            amountPaid: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.AmountPaid? = nil,
            amountAdjusted: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.AmountAdjusted? = nil,
            creditsApplied: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.CreditsApplied? = nil,
            amountDue: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.AmountDue? = nil,
            dunningStatus: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.DunningStatus? = nil,
            updatedAt: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.UpdatedAt? = nil,
            channel: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice.Channel? = nil
        ) {
            self.id = id
            self.subscriptionId = subscriptionId
            self.customerId = customerId
            self.recurring = recurring
            self.status = status
            self.priceType = priceType
            self.date = date
            self.paidAt = paidAt
            self.total = total
            self.amountPaid = amountPaid
            self.amountAdjusted = amountAdjusted
            self.creditsApplied = creditsApplied
            self.amountDue = amountDue
            self.dunningStatus = dunningStatus
            self.updatedAt = updatedAt
            self.channel = channel
        }
    }
}
