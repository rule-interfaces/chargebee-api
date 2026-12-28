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
    public struct RevenueRecognition: RevenueRecognition.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ChargebeeContracts5.Exports.RevenueRecognition.Request.CreateHeaders,
                _ request: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.RevenueRecognition.Reply.Create
        }
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition: HTTP.Interface {}

extension ChargebeeContracts5.Exports.RevenueRecognition.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/exports/revenue_recognition"
        HTTP.Header.record(ChargebeeContracts5.Exports.RevenueRecognition.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.self)
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition {
    public enum Request {}
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request {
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

extension ChargebeeContracts5.Exports.RevenueRecognition.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var reportBy: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.ReportBy
        public var reportFromMonth: Int32
        public var reportFromYear: Int32
        public var reportToMonth: Int32
        public var reportToYear: Int32
        public var currencyCode: String?
        public var includeDiscounts: Bool?
        public var paymentOwner: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.PaymentOwner?
        public var itemId: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.ItemId?
        public var itemPriceId: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.ItemPriceId?
        public var cancelReasonCode: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.CancelReasonCode?
        public var businessEntityId: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.BusinessEntityId?
        public var invoice: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice?
        public var subscription: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription?
        public var customer: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer?
        public var relationship: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Relationship?

        @inline(never)
        public init(
            reportBy: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.ReportBy,
            reportFromMonth: Int32,
            reportFromYear: Int32,
            reportToMonth: Int32,
            reportToYear: Int32,
            currencyCode: String? = nil,
            includeDiscounts: Bool? = nil,
            paymentOwner: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.PaymentOwner? = nil,
            itemId: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.ItemId? = nil,
            itemPriceId: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.ItemPriceId? = nil,
            cancelReasonCode: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.CancelReasonCode? = nil,
            businessEntityId: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.BusinessEntityId? = nil,
            invoice: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice? = nil,
            subscription: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription? = nil,
            customer: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer? = nil,
            relationship: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Relationship? = nil
        ) {
            self.reportBy = reportBy
            self.reportFromMonth = reportFromMonth
            self.reportFromYear = reportFromYear
            self.reportToMonth = reportToMonth
            self.reportToYear = reportToYear
            self.currencyCode = currencyCode
            self.includeDiscounts = includeDiscounts
            self.paymentOwner = paymentOwner
            self.itemId = itemId
            self.itemPriceId = itemPriceId
            self.cancelReasonCode = cancelReasonCode
            self.businessEntityId = businessEntityId
            self.invoice = invoice
            self.subscription = subscription
            self.customer = customer
            self.relationship = relationship
        }
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition {
    public enum Reply {}
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var export: Chargebee.Export

        public init(export: Chargebee.Export) {
            self.export = export
        }
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.CreateHeaders {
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

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.CreateHeaders {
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

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.ReportBy {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Recurring.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Recurring {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Status.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Status.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Status.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Status.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Status {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case paid
        case posted
        case paymentDue = "payment_due"
        case notPaid = "not_paid"
        case voided
        case pending
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Status {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case paid
        case posted
        case paymentDue = "payment_due"
        case notPaid = "not_paid"
        case voided
        case pending
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Status {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case paid
        case posted
        case paymentDue = "payment_due"
        case notPaid = "not_paid"
        case voided
        case pending
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Status {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case paid
        case posted
        case paymentDue = "payment_due"
        case notPaid = "not_paid"
        case voided
        case pending
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.PriceType.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.PriceType.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.PriceType.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.PriceType.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.PriceType {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case taxExclusive = "tax_exclusive"
        case taxInclusive = "tax_inclusive"
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.PriceType {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case taxExclusive = "tax_exclusive"
        case taxInclusive = "tax_inclusive"
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.PriceType {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case taxExclusive = "tax_exclusive"
        case taxInclusive = "tax_inclusive"
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.PriceType {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case taxExclusive = "tax_exclusive"
        case taxInclusive = "tax_inclusive"
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.DunningStatus.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.DunningStatus.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.DunningStatus.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.DunningStatus.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.DunningStatus.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.DunningStatus {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inProgress = "in_progress"
        case exhausted
        case stopped
        case success
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.DunningStatus {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inProgress = "in_progress"
        case exhausted
        case stopped
        case success
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.DunningStatus {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inProgress = "in_progress"
        case exhausted
        case stopped
        case success
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.DunningStatus {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inProgress = "in_progress"
        case exhausted
        case stopped
        case success
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.DunningStatus {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Channel.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Channel.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Channel.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Channel.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Channel {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Channel {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Channel {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Channel {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice {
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

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice {
    @Form(keys: .snake)
    public struct Recurring: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Recurring.Is?

        public init(is: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Recurring.Is? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice {
    @Form(keys: .snake)
    public struct Status: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Status.Is?
        public var isNot: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Status.IsNot?
        public var `in`: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Status.In?
        public var notIn: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Status.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Status.Is? = nil,
            isNot: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Status.IsNot? = nil,
            in: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Status.In? = nil,
            notIn: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Status.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice {
    @Form(keys: .snake)
    public struct PriceType: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.PriceType.Is?
        public var isNot: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.PriceType.IsNot?
        public var `in`: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.PriceType.In?
        public var notIn: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.PriceType.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.PriceType.Is? = nil,
            isNot: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.PriceType.IsNot? = nil,
            in: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.PriceType.In? = nil,
            notIn: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.PriceType.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice {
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

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice {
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

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice {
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

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice {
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

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice {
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

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice {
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

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice {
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

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice {
    @Form(keys: .snake)
    public struct DunningStatus: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.DunningStatus.Is?
        public var isNot: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.DunningStatus.IsNot?
        public var `in`: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.DunningStatus.In?
        public var notIn: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.DunningStatus.NotIn?
        public var isPresent: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.DunningStatus.IsPresent?

        public init(
            is: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.DunningStatus.Is? = nil,
            isNot: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.DunningStatus.IsNot? = nil,
            in: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.DunningStatus.In? = nil,
            notIn: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.DunningStatus.NotIn? = nil,
            isPresent: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.DunningStatus.IsPresent? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
            self.isPresent = isPresent
        }
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice {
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

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice {
    @Form(keys: .snake)
    public struct Channel: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Channel.Is?
        public var isNot: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Channel.IsNot?
        public var `in`: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Channel.In?
        public var notIn: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Channel.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Channel.Is? = nil,
            isNot: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Channel.IsNot? = nil,
            in: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Channel.In? = nil,
            notIn: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Channel.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.Status.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.Status.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.Status.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.Status.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.Status {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case future
        case inTrial = "in_trial"
        case active
        case nonRenewing = "non_renewing"
        case paused
        case cancelled
        case transferred
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.Status {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case future
        case inTrial = "in_trial"
        case active
        case nonRenewing = "non_renewing"
        case paused
        case cancelled
        case transferred
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.Status {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case future
        case inTrial = "in_trial"
        case active
        case nonRenewing = "non_renewing"
        case paused
        case cancelled
        case transferred
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.Status {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case future
        case inTrial = "in_trial"
        case active
        case nonRenewing = "non_renewing"
        case paused
        case cancelled
        case transferred
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.CancelReason.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.CancelReason.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.CancelReason.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.CancelReason.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.CancelReason.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.CancelReason {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notPaid = "not_paid"
        case noCard = "no_card"
        case fraudReviewFailed = "fraud_review_failed"
        case nonCompliantEuCustomer = "non_compliant_eu_customer"
        case taxCalculationFailed = "tax_calculation_failed"
        case currencyIncompatibleWithGateway = "currency_incompatible_with_gateway"
        case nonCompliantCustomer = "non_compliant_customer"
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.CancelReason {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notPaid = "not_paid"
        case noCard = "no_card"
        case fraudReviewFailed = "fraud_review_failed"
        case nonCompliantEuCustomer = "non_compliant_eu_customer"
        case taxCalculationFailed = "tax_calculation_failed"
        case currencyIncompatibleWithGateway = "currency_incompatible_with_gateway"
        case nonCompliantCustomer = "non_compliant_customer"
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.CancelReason {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notPaid = "not_paid"
        case noCard = "no_card"
        case fraudReviewFailed = "fraud_review_failed"
        case nonCompliantEuCustomer = "non_compliant_eu_customer"
        case taxCalculationFailed = "tax_calculation_failed"
        case currencyIncompatibleWithGateway = "currency_incompatible_with_gateway"
        case nonCompliantCustomer = "non_compliant_customer"
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.CancelReason {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notPaid = "not_paid"
        case noCard = "no_card"
        case fraudReviewFailed = "fraud_review_failed"
        case nonCompliantEuCustomer = "non_compliant_eu_customer"
        case taxCalculationFailed = "tax_calculation_failed"
        case currencyIncompatibleWithGateway = "currency_incompatible_with_gateway"
        case nonCompliantCustomer = "non_compliant_customer"
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.CancelReason {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.RemainingBillingCycles.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.RemainingBillingCycles {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.ActivatedAt.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.ActivatedAt {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.HasScheduledChanges.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.HasScheduledChanges {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.OfflinePaymentMethod.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.OfflinePaymentMethod.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.OfflinePaymentMethod.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.OfflinePaymentMethod.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.OfflinePaymentMethod {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case noPreference = "no_preference"
        case cash
        case check
        case bankTransfer = "bank_transfer"
        case achCredit = "ach_credit"
        case sepaCredit = "sepa_credit"
        case boleto
        case usAutomatedBankTransfer = "us_automated_bank_transfer"
        case euAutomatedBankTransfer = "eu_automated_bank_transfer"
        case ukAutomatedBankTransfer = "uk_automated_bank_transfer"
        case jpAutomatedBankTransfer = "jp_automated_bank_transfer"
        case mxAutomatedBankTransfer = "mx_automated_bank_transfer"
        case custom
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.OfflinePaymentMethod {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case noPreference = "no_preference"
        case cash
        case check
        case bankTransfer = "bank_transfer"
        case achCredit = "ach_credit"
        case sepaCredit = "sepa_credit"
        case boleto
        case usAutomatedBankTransfer = "us_automated_bank_transfer"
        case euAutomatedBankTransfer = "eu_automated_bank_transfer"
        case ukAutomatedBankTransfer = "uk_automated_bank_transfer"
        case jpAutomatedBankTransfer = "jp_automated_bank_transfer"
        case mxAutomatedBankTransfer = "mx_automated_bank_transfer"
        case custom
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.OfflinePaymentMethod {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case noPreference = "no_preference"
        case cash
        case check
        case bankTransfer = "bank_transfer"
        case achCredit = "ach_credit"
        case sepaCredit = "sepa_credit"
        case boleto
        case usAutomatedBankTransfer = "us_automated_bank_transfer"
        case euAutomatedBankTransfer = "eu_automated_bank_transfer"
        case ukAutomatedBankTransfer = "uk_automated_bank_transfer"
        case jpAutomatedBankTransfer = "jp_automated_bank_transfer"
        case mxAutomatedBankTransfer = "mx_automated_bank_transfer"
        case custom
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.OfflinePaymentMethod {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case noPreference = "no_preference"
        case cash
        case check
        case bankTransfer = "bank_transfer"
        case achCredit = "ach_credit"
        case sepaCredit = "sepa_credit"
        case boleto
        case usAutomatedBankTransfer = "us_automated_bank_transfer"
        case euAutomatedBankTransfer = "eu_automated_bank_transfer"
        case ukAutomatedBankTransfer = "uk_automated_bank_transfer"
        case jpAutomatedBankTransfer = "jp_automated_bank_transfer"
        case mxAutomatedBankTransfer = "mx_automated_bank_transfer"
        case custom
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.AutoCloseInvoices.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.AutoCloseInvoices {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.Channel.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.Channel.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.Channel.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.Channel.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.Channel {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.Channel {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.Channel {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.Channel {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription {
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

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription {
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

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription {
    @Form(keys: .snake)
    public struct Status: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.Status.Is?
        public var isNot: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.Status.IsNot?
        public var `in`: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.Status.In?
        public var notIn: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.Status.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.Status.Is? = nil,
            isNot: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.Status.IsNot? = nil,
            in: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.Status.In? = nil,
            notIn: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.Status.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription {
    @Form(keys: .snake)
    public struct CancelReason: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.CancelReason.Is?
        public var isNot: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.CancelReason.IsNot?
        public var `in`: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.CancelReason.In?
        public var notIn: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.CancelReason.NotIn?
        public var isPresent: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.CancelReason.IsPresent?

        public init(
            is: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.CancelReason.Is? = nil,
            isNot: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.CancelReason.IsNot? = nil,
            in: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.CancelReason.In? = nil,
            notIn: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.CancelReason.NotIn? = nil,
            isPresent: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.CancelReason.IsPresent? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
            self.isPresent = isPresent
        }
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription {
    @Form(keys: .snake)
    public struct RemainingBillingCycles: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var lt: String?
        public var lte: String?
        public var gt: String?
        public var gte: String?
        public var between: String?
        public var isPresent: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.RemainingBillingCycles.IsPresent?

        public init(
            is: String? = nil,
            isNot: String? = nil,
            lt: String? = nil,
            lte: String? = nil,
            gt: String? = nil,
            gte: String? = nil,
            between: String? = nil,
            isPresent: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.RemainingBillingCycles.IsPresent? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.lt = lt
            self.lte = lte
            self.gt = gt
            self.gte = gte
            self.between = between
            self.isPresent = isPresent
        }
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription {
    @Form(keys: .snake)
    public struct CreatedAt: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription {
    @Form(keys: .snake)
    public struct ActivatedAt: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var before: String?
        public var on: String?
        public var between: String?
        public var isPresent: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.ActivatedAt.IsPresent?

        public init(
            after: String? = nil,
            before: String? = nil,
            on: String? = nil,
            between: String? = nil,
            isPresent: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.ActivatedAt.IsPresent? = nil
        ) {
            self.after = after
            self.before = before
            self.on = on
            self.between = between
            self.isPresent = isPresent
        }
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription {
    @Form(keys: .snake)
    public struct NextBillingAt: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription {
    @Form(keys: .snake)
    public struct CancelledAt: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription {
    @Form(keys: .snake)
    public struct HasScheduledChanges: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.HasScheduledChanges.Is?

        public init(is: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.HasScheduledChanges.Is? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription {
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

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription {
    @Form(keys: .snake)
    public struct OfflinePaymentMethod: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.OfflinePaymentMethod.Is?
        public var isNot: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.OfflinePaymentMethod.IsNot?
        public var `in`: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.OfflinePaymentMethod.In?
        public var notIn: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.OfflinePaymentMethod.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.OfflinePaymentMethod.Is? = nil,
            isNot: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.OfflinePaymentMethod.IsNot? = nil,
            in: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.OfflinePaymentMethod.In? = nil,
            notIn: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.OfflinePaymentMethod.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription {
    @Form(keys: .snake)
    public struct AutoCloseInvoices: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.AutoCloseInvoices.Is?

        public init(is: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.AutoCloseInvoices.Is? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription {
    @Form(keys: .snake)
    public struct Channel: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.Channel.Is?
        public var isNot: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.Channel.IsNot?
        public var `in`: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.Channel.In?
        public var notIn: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.Channel.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.Channel.Is? = nil,
            isNot: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.Channel.IsNot? = nil,
            in: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.Channel.In? = nil,
            notIn: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.Channel.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.FirstName.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.FirstName {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.LastName.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.LastName {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Email.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Email {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Company.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Company {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Phone.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Phone {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.AutoCollection.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.AutoCollection.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.AutoCollection.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.AutoCollection.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.AutoCollection {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case on
        case off
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.AutoCollection {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case on
        case off
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.AutoCollection {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case on
        case off
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.AutoCollection {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case on
        case off
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Taxability.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Taxability.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Taxability.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Taxability.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Taxability {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case taxable
        case exempt
        case zeroRated = "zero_rated"
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Taxability {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case taxable
        case exempt
        case zeroRated = "zero_rated"
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Taxability {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case taxable
        case exempt
        case zeroRated = "zero_rated"
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Taxability {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case taxable
        case exempt
        case zeroRated = "zero_rated"
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.OfflinePaymentMethod.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.OfflinePaymentMethod.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.OfflinePaymentMethod.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.OfflinePaymentMethod.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.OfflinePaymentMethod {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case noPreference = "no_preference"
        case cash
        case check
        case bankTransfer = "bank_transfer"
        case achCredit = "ach_credit"
        case sepaCredit = "sepa_credit"
        case boleto
        case usAutomatedBankTransfer = "us_automated_bank_transfer"
        case euAutomatedBankTransfer = "eu_automated_bank_transfer"
        case ukAutomatedBankTransfer = "uk_automated_bank_transfer"
        case jpAutomatedBankTransfer = "jp_automated_bank_transfer"
        case mxAutomatedBankTransfer = "mx_automated_bank_transfer"
        case custom
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.OfflinePaymentMethod {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case noPreference = "no_preference"
        case cash
        case check
        case bankTransfer = "bank_transfer"
        case achCredit = "ach_credit"
        case sepaCredit = "sepa_credit"
        case boleto
        case usAutomatedBankTransfer = "us_automated_bank_transfer"
        case euAutomatedBankTransfer = "eu_automated_bank_transfer"
        case ukAutomatedBankTransfer = "uk_automated_bank_transfer"
        case jpAutomatedBankTransfer = "jp_automated_bank_transfer"
        case mxAutomatedBankTransfer = "mx_automated_bank_transfer"
        case custom
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.OfflinePaymentMethod {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case noPreference = "no_preference"
        case cash
        case check
        case bankTransfer = "bank_transfer"
        case achCredit = "ach_credit"
        case sepaCredit = "sepa_credit"
        case boleto
        case usAutomatedBankTransfer = "us_automated_bank_transfer"
        case euAutomatedBankTransfer = "eu_automated_bank_transfer"
        case ukAutomatedBankTransfer = "uk_automated_bank_transfer"
        case jpAutomatedBankTransfer = "jp_automated_bank_transfer"
        case mxAutomatedBankTransfer = "mx_automated_bank_transfer"
        case custom
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.OfflinePaymentMethod {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case noPreference = "no_preference"
        case cash
        case check
        case bankTransfer = "bank_transfer"
        case achCredit = "ach_credit"
        case sepaCredit = "sepa_credit"
        case boleto
        case usAutomatedBankTransfer = "us_automated_bank_transfer"
        case euAutomatedBankTransfer = "eu_automated_bank_transfer"
        case ukAutomatedBankTransfer = "uk_automated_bank_transfer"
        case jpAutomatedBankTransfer = "jp_automated_bank_transfer"
        case mxAutomatedBankTransfer = "mx_automated_bank_transfer"
        case custom
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.AutoCloseInvoices.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.AutoCloseInvoices {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Channel.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Channel.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Channel.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Channel.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Channel {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Channel {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Channel {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Channel {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer {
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

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer {
    @Form(keys: .snake)
    public struct FirstName: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var isPresent: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.FirstName.IsPresent?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil, isPresent: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.FirstName.IsPresent? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
            self.isPresent = isPresent
        }
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer {
    @Form(keys: .snake)
    public struct LastName: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var isPresent: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.LastName.IsPresent?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil, isPresent: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.LastName.IsPresent? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
            self.isPresent = isPresent
        }
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer {
    @Form(keys: .snake)
    public struct Email: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var isPresent: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Email.IsPresent?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil, isPresent: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Email.IsPresent? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
            self.isPresent = isPresent
        }
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer {
    @Form(keys: .snake)
    public struct Company: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var isPresent: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Company.IsPresent?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil, isPresent: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Company.IsPresent? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
            self.isPresent = isPresent
        }
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer {
    @Form(keys: .snake)
    public struct Phone: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var isPresent: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Phone.IsPresent?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil, isPresent: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Phone.IsPresent? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
            self.isPresent = isPresent
        }
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer {
    @Form(keys: .snake)
    public struct AutoCollection: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.AutoCollection.Is?
        public var isNot: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.AutoCollection.IsNot?
        public var `in`: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.AutoCollection.In?
        public var notIn: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.AutoCollection.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.AutoCollection.Is? = nil,
            isNot: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.AutoCollection.IsNot? = nil,
            in: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.AutoCollection.In? = nil,
            notIn: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.AutoCollection.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer {
    @Form(keys: .snake)
    public struct Taxability: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Taxability.Is?
        public var isNot: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Taxability.IsNot?
        public var `in`: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Taxability.In?
        public var notIn: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Taxability.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Taxability.Is? = nil,
            isNot: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Taxability.IsNot? = nil,
            in: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Taxability.In? = nil,
            notIn: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Taxability.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer {
    @Form(keys: .snake)
    public struct CreatedAt: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer {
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

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer {
    @Form(keys: .snake)
    public struct OfflinePaymentMethod: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.OfflinePaymentMethod.Is?
        public var isNot: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.OfflinePaymentMethod.IsNot?
        public var `in`: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.OfflinePaymentMethod.In?
        public var notIn: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.OfflinePaymentMethod.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.OfflinePaymentMethod.Is? = nil,
            isNot: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.OfflinePaymentMethod.IsNot? = nil,
            in: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.OfflinePaymentMethod.In? = nil,
            notIn: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.OfflinePaymentMethod.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer {
    @Form(keys: .snake)
    public struct AutoCloseInvoices: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.AutoCloseInvoices.Is?

        public init(is: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.AutoCloseInvoices.Is? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer {
    @Form(keys: .snake)
    public struct Channel: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Channel.Is?
        public var isNot: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Channel.IsNot?
        public var `in`: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Channel.In?
        public var notIn: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Channel.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Channel.Is? = nil,
            isNot: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Channel.IsNot? = nil,
            in: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Channel.In? = nil,
            notIn: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Channel.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Relationship {
    @Form(keys: .snake)
    public struct ParentId: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
        }
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Relationship {
    @Form(keys: .snake)
    public struct PaymentOwnerId: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
        }
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Relationship {
    @Form(keys: .snake)
    public struct InvoiceOwnerId: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
        }
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create {
    public enum ReportBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case customer
        case invoice
        case product
        case subscription
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create {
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

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create {
    @Form(keys: .snake)
    public struct ItemId: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create {
    @Form(keys: .snake)
    public struct ItemPriceId: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create {
    @Form(keys: .snake)
    public struct CancelReasonCode: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create {
    @Form(keys: .snake)
    public struct BusinessEntityId: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
        }
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create {
    @Form(keys: .snake)
    public struct Invoice: Hashable, Sendable, Form.Coded {
        public var id: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Id?
        public var recurring: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Recurring?
        public var status: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Status?
        public var priceType: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.PriceType?
        public var date: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Date?
        public var paidAt: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.PaidAt?
        public var total: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Total?
        public var amountPaid: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.AmountPaid?
        public var amountAdjusted: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.AmountAdjusted?
        public var creditsApplied: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.CreditsApplied?
        public var amountDue: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.AmountDue?
        public var dunningStatus: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.DunningStatus?
        public var updatedAt: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.UpdatedAt?
        public var channel: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Channel?

        @inline(never)
        public init(
            id: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Id? = nil,
            recurring: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Recurring? = nil,
            status: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Status? = nil,
            priceType: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.PriceType? = nil,
            date: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Date? = nil,
            paidAt: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.PaidAt? = nil,
            total: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Total? = nil,
            amountPaid: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.AmountPaid? = nil,
            amountAdjusted: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.AmountAdjusted? = nil,
            creditsApplied: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.CreditsApplied? = nil,
            amountDue: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.AmountDue? = nil,
            dunningStatus: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.DunningStatus? = nil,
            updatedAt: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.UpdatedAt? = nil,
            channel: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Invoice.Channel? = nil
        ) {
            self.id = id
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

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create {
    @Form(keys: .snake)
    public struct Subscription: Hashable, Sendable, Form.Coded {
        public var id: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.Id?
        public var customerId: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.CustomerId?
        public var status: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.Status?
        public var cancelReason: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.CancelReason?
        public var remainingBillingCycles: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.RemainingBillingCycles?
        public var createdAt: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.CreatedAt?
        public var activatedAt: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.ActivatedAt?
        public var nextBillingAt: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.NextBillingAt?
        public var cancelledAt: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.CancelledAt?
        public var hasScheduledChanges: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.HasScheduledChanges?
        public var updatedAt: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.UpdatedAt?
        public var offlinePaymentMethod: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.OfflinePaymentMethod?
        public var autoCloseInvoices: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.AutoCloseInvoices?
        public var channel: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.Channel?

        @inline(never)
        public init(
            id: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.Id? = nil,
            customerId: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.CustomerId? = nil,
            status: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.Status? = nil,
            cancelReason: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.CancelReason? = nil,
            remainingBillingCycles: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.RemainingBillingCycles? = nil,
            createdAt: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.CreatedAt? = nil,
            activatedAt: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.ActivatedAt? = nil,
            nextBillingAt: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.NextBillingAt? = nil,
            cancelledAt: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.CancelledAt? = nil,
            hasScheduledChanges: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.HasScheduledChanges? = nil,
            updatedAt: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.UpdatedAt? = nil,
            offlinePaymentMethod: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.OfflinePaymentMethod? = nil,
            autoCloseInvoices: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.AutoCloseInvoices? = nil,
            channel: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Subscription.Channel? = nil
        ) {
            self.id = id
            self.customerId = customerId
            self.status = status
            self.cancelReason = cancelReason
            self.remainingBillingCycles = remainingBillingCycles
            self.createdAt = createdAt
            self.activatedAt = activatedAt
            self.nextBillingAt = nextBillingAt
            self.cancelledAt = cancelledAt
            self.hasScheduledChanges = hasScheduledChanges
            self.updatedAt = updatedAt
            self.offlinePaymentMethod = offlinePaymentMethod
            self.autoCloseInvoices = autoCloseInvoices
            self.channel = channel
        }
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create {
    @Form(keys: .snake)
    public struct Customer: Hashable, Sendable, Form.Coded {
        public var id: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Id?
        public var firstName: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.FirstName?
        public var lastName: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.LastName?
        public var email: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Email?
        public var company: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Company?
        public var phone: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Phone?
        public var autoCollection: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.AutoCollection?
        public var taxability: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Taxability?
        public var createdAt: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.CreatedAt?
        public var updatedAt: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.UpdatedAt?
        public var offlinePaymentMethod: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.OfflinePaymentMethod?
        public var autoCloseInvoices: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.AutoCloseInvoices?
        public var channel: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Channel?

        @inline(never)
        public init(
            id: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Id? = nil,
            firstName: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.FirstName? = nil,
            lastName: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.LastName? = nil,
            email: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Email? = nil,
            company: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Company? = nil,
            phone: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Phone? = nil,
            autoCollection: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.AutoCollection? = nil,
            taxability: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Taxability? = nil,
            createdAt: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.CreatedAt? = nil,
            updatedAt: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.UpdatedAt? = nil,
            offlinePaymentMethod: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.OfflinePaymentMethod? = nil,
            autoCloseInvoices: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.AutoCloseInvoices? = nil,
            channel: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Customer.Channel? = nil
        ) {
            self.id = id
            self.firstName = firstName
            self.lastName = lastName
            self.email = email
            self.company = company
            self.phone = phone
            self.autoCollection = autoCollection
            self.taxability = taxability
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.offlinePaymentMethod = offlinePaymentMethod
            self.autoCloseInvoices = autoCloseInvoices
            self.channel = channel
        }
    }
}

extension ChargebeeContracts5.Exports.RevenueRecognition.Request.Create {
    @Form(keys: .snake)
    public struct Relationship: Hashable, Sendable, Form.Coded {
        public var parentId: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Relationship.ParentId?
        public var paymentOwnerId: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Relationship.PaymentOwnerId?
        public var invoiceOwnerId: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Relationship.InvoiceOwnerId?

        public init(
            parentId: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Relationship.ParentId? = nil,
            paymentOwnerId: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Relationship.PaymentOwnerId? = nil,
            invoiceOwnerId: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create.Relationship.InvoiceOwnerId? = nil
        ) {
            self.parentId = parentId
            self.paymentOwnerId = paymentOwnerId
            self.invoiceOwnerId = invoiceOwnerId
        }
    }
}
