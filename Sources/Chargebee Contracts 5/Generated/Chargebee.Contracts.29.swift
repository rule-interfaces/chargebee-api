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
    public struct CreditNotes: CreditNotes.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ChargebeeContracts5.Exports.CreditNotes.Request.CreateHeaders,
                _ request: ChargebeeContracts5.Exports.CreditNotes.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.CreditNotes.Reply.Create
        }
    }
}

extension ChargebeeContracts5.Exports.CreditNotes: HTTP.Interface {}

extension ChargebeeContracts5.Exports.CreditNotes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/exports/credit_notes"
        HTTP.Header.record(ChargebeeContracts5.Exports.CreditNotes.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts5.Exports.CreditNotes.Request.Create.self)
    }
}

extension ChargebeeContracts5.Exports.CreditNotes {
    public enum Request {}
}

extension ChargebeeContracts5.Exports.CreditNotes.Request {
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

extension ChargebeeContracts5.Exports.CreditNotes.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var creditNote: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote?

        @inline(never)
        public init(creditNote: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote? = nil) {
            self.creditNote = creditNote
        }
    }
}

extension ChargebeeContracts5.Exports.CreditNotes {
    public enum Reply {}
}

extension ChargebeeContracts5.Exports.CreditNotes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var export: Chargebee.Export

        public init(export: Chargebee.Export) {
            self.export = export
        }
    }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.CreateHeaders {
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

extension ChargebeeContracts5.Exports.CreditNotes.Request.CreateHeaders {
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

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.SubscriptionId.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.SubscriptionId {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.ReferenceInvoiceId.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.ReferenceInvoiceId {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.TypeValue.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.TypeValue.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.TypeValue.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.TypeValue.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.TypeValue {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adjustment
        case refundable
        case store
    }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.TypeValue {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adjustment
        case refundable
        case store
    }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.TypeValue {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adjustment
        case refundable
        case store
    }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.TypeValue {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adjustment
        case refundable
        case store
    }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.ReasonCode.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.ReasonCode.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.ReasonCode.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.ReasonCode.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.ReasonCode {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case writeOff = "write_off"
        case subscriptionChange = "subscription_change"
        case subscriptionCancellation = "subscription_cancellation"
        case subscriptionPause = "subscription_pause"
        case chargeback
        case productUnsatisfactory = "product_unsatisfactory"
        case serviceUnsatisfactory = "service_unsatisfactory"
        case orderChange = "order_change"
        case orderCancellation = "order_cancellation"
        case waiver
        case other
        case fraudulent
    }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.ReasonCode {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case writeOff = "write_off"
        case subscriptionChange = "subscription_change"
        case subscriptionCancellation = "subscription_cancellation"
        case subscriptionPause = "subscription_pause"
        case chargeback
        case productUnsatisfactory = "product_unsatisfactory"
        case serviceUnsatisfactory = "service_unsatisfactory"
        case orderChange = "order_change"
        case orderCancellation = "order_cancellation"
        case waiver
        case other
        case fraudulent
    }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.ReasonCode {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case writeOff = "write_off"
        case subscriptionChange = "subscription_change"
        case subscriptionCancellation = "subscription_cancellation"
        case subscriptionPause = "subscription_pause"
        case chargeback
        case productUnsatisfactory = "product_unsatisfactory"
        case serviceUnsatisfactory = "service_unsatisfactory"
        case orderChange = "order_change"
        case orderCancellation = "order_cancellation"
        case waiver
        case other
        case fraudulent
    }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.ReasonCode {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case writeOff = "write_off"
        case subscriptionChange = "subscription_change"
        case subscriptionCancellation = "subscription_cancellation"
        case subscriptionPause = "subscription_pause"
        case chargeback
        case productUnsatisfactory = "product_unsatisfactory"
        case serviceUnsatisfactory = "service_unsatisfactory"
        case orderChange = "order_change"
        case orderCancellation = "order_cancellation"
        case waiver
        case other
        case fraudulent
    }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.Status.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.Status.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.Status.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.Status.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.Status {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adjusted
        case refunded
        case refundDue = "refund_due"
        case voided
    }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.Status {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adjusted
        case refunded
        case refundDue = "refund_due"
        case voided
    }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.Status {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adjusted
        case refunded
        case refundDue = "refund_due"
        case voided
    }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.Status {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adjusted
        case refunded
        case refundDue = "refund_due"
        case voided
    }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.PriceType.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.PriceType.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.PriceType.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.PriceType.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.PriceType {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case taxExclusive = "tax_exclusive"
        case taxInclusive = "tax_inclusive"
    }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.PriceType {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case taxExclusive = "tax_exclusive"
        case taxInclusive = "tax_inclusive"
    }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.PriceType {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case taxExclusive = "tax_exclusive"
        case taxInclusive = "tax_inclusive"
    }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.PriceType {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case taxExclusive = "tax_exclusive"
        case taxInclusive = "tax_inclusive"
    }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.Channel.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.Channel.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.Channel.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.Channel.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.Channel {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.Channel {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.Channel {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.Channel {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote {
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

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote {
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

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote {
    @Form(keys: .snake)
    public struct SubscriptionId: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var isPresent: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.SubscriptionId.IsPresent?
        public var `in`: String?
        public var notIn: String?

        public init(
            is: String? = nil,
            isNot: String? = nil,
            startsWith: String? = nil,
            isPresent: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.SubscriptionId.IsPresent? = nil,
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

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote {
    @Form(keys: .snake)
    public struct ReferenceInvoiceId: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var isPresent: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.ReferenceInvoiceId.IsPresent?
        public var `in`: String?
        public var notIn: String?

        public init(
            is: String? = nil,
            isNot: String? = nil,
            startsWith: String? = nil,
            isPresent: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.ReferenceInvoiceId.IsPresent? = nil,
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

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote {
    @Form(keys: .snake)
    public struct TypeValue: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.TypeValue.Is?
        public var isNot: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.TypeValue.IsNot?
        public var `in`: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.TypeValue.In?
        public var notIn: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.TypeValue.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.TypeValue.Is? = nil,
            isNot: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.TypeValue.IsNot? = nil,
            in: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.TypeValue.In? = nil,
            notIn: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.TypeValue.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote {
    @Form(keys: .snake)
    public struct ReasonCode: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.ReasonCode.Is?
        public var isNot: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.ReasonCode.IsNot?
        public var `in`: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.ReasonCode.In?
        public var notIn: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.ReasonCode.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.ReasonCode.Is? = nil,
            isNot: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.ReasonCode.IsNot? = nil,
            in: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.ReasonCode.In? = nil,
            notIn: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.ReasonCode.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote {
    @Form(keys: .snake)
    public struct CreateReasonCode: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote {
    @Form(keys: .snake)
    public struct Status: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.Status.Is?
        public var isNot: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.Status.IsNot?
        public var `in`: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.Status.In?
        public var notIn: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.Status.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.Status.Is? = nil,
            isNot: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.Status.IsNot? = nil,
            in: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.Status.In? = nil,
            notIn: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.Status.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote {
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

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote {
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

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote {
    @Form(keys: .snake)
    public struct PriceType: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.PriceType.Is?
        public var isNot: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.PriceType.IsNot?
        public var `in`: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.PriceType.In?
        public var notIn: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.PriceType.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.PriceType.Is? = nil,
            isNot: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.PriceType.IsNot? = nil,
            in: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.PriceType.In? = nil,
            notIn: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.PriceType.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote {
    @Form(keys: .snake)
    public struct AmountAllocated: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote {
    @Form(keys: .snake)
    public struct AmountRefunded: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote {
    @Form(keys: .snake)
    public struct AmountAvailable: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote {
    @Form(keys: .snake)
    public struct VoidedAt: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote {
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

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote {
    @Form(keys: .snake)
    public struct Channel: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.Channel.Is?
        public var isNot: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.Channel.IsNot?
        public var `in`: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.Channel.In?
        public var notIn: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.Channel.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.Channel.Is? = nil,
            isNot: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.Channel.IsNot? = nil,
            in: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.Channel.In? = nil,
            notIn: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.Channel.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.CreditNotes.Request.Create {
    @Form(keys: .snake)
    public struct CreditNote: Hashable, Sendable, Form.Coded {
        public var id: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.Id?
        public var customerId: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.CustomerId?
        public var subscriptionId: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.SubscriptionId?
        public var referenceInvoiceId: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.ReferenceInvoiceId?
        public var type: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.TypeValue?
        public var reasonCode: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.ReasonCode?
        public var createReasonCode: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.CreateReasonCode?
        public var status: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.Status?
        public var date: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.Date?
        public var total: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.Total?
        public var priceType: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.PriceType?
        public var amountAllocated: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.AmountAllocated?
        public var amountRefunded: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.AmountRefunded?
        public var amountAvailable: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.AmountAvailable?
        public var voidedAt: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.VoidedAt?
        public var updatedAt: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.UpdatedAt?
        public var channel: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.Channel?

        @inline(never)
        public init(
            id: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.Id? = nil,
            customerId: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.CustomerId? = nil,
            subscriptionId: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.SubscriptionId? = nil,
            referenceInvoiceId: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.ReferenceInvoiceId? = nil,
            type: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.TypeValue? = nil,
            reasonCode: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.ReasonCode? = nil,
            createReasonCode: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.CreateReasonCode? = nil,
            status: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.Status? = nil,
            date: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.Date? = nil,
            total: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.Total? = nil,
            priceType: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.PriceType? = nil,
            amountAllocated: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.AmountAllocated? = nil,
            amountRefunded: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.AmountRefunded? = nil,
            amountAvailable: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.AmountAvailable? = nil,
            voidedAt: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.VoidedAt? = nil,
            updatedAt: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.UpdatedAt? = nil,
            channel: ChargebeeContracts5.Exports.CreditNotes.Request.Create.CreditNote.Channel? = nil
        ) {
            self.id = id
            self.customerId = customerId
            self.subscriptionId = subscriptionId
            self.referenceInvoiceId = referenceInvoiceId
            self.type = type
            self.reasonCode = reasonCode
            self.createReasonCode = createReasonCode
            self.status = status
            self.date = date
            self.total = total
            self.priceType = priceType
            self.amountAllocated = amountAllocated
            self.amountRefunded = amountRefunded
            self.amountAvailable = amountAvailable
            self.voidedAt = voidedAt
            self.updatedAt = updatedAt
            self.channel = channel
        }
    }
}
