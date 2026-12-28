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
    public struct Orders: Orders.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ChargebeeContracts5.Exports.Orders.Request.CreateHeaders,
                _ request: ChargebeeContracts5.Exports.Orders.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.Orders.Reply.Create
        }
    }
}

extension ChargebeeContracts5.Exports.Orders: HTTP.Interface {}

extension ChargebeeContracts5.Exports.Orders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/exports/orders"
        HTTP.Header.record(ChargebeeContracts5.Exports.Orders.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts5.Exports.Orders.Request.Create.self)
    }
}

extension ChargebeeContracts5.Exports.Orders {
    public enum Request {}
}

extension ChargebeeContracts5.Exports.Orders.Request {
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

extension ChargebeeContracts5.Exports.Orders.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var total: ChargebeeContracts5.Exports.Orders.Request.Create.Total?
        public var order: ChargebeeContracts5.Exports.Orders.Request.Create.Order?

        @inline(never)
        public init(total: ChargebeeContracts5.Exports.Orders.Request.Create.Total? = nil, order: ChargebeeContracts5.Exports.Orders.Request.Create.Order? = nil) {
            self.total = total
            self.order = order
        }
    }
}

extension ChargebeeContracts5.Exports.Orders {
    public enum Reply {}
}

extension ChargebeeContracts5.Exports.Orders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var export: Chargebee.Export

        public init(export: Chargebee.Export) {
            self.export = export
        }
    }
}

extension ChargebeeContracts5.Exports.Orders.Request.CreateHeaders {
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

extension ChargebeeContracts5.Exports.Orders.Request.CreateHeaders {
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

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order.SubscriptionId.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order.SubscriptionId {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order.Status.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order.Status.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order.Status.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order.Status.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order.Status {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case new
        case processing
        case complete
        case cancelled
        case voided
        case queued
        case awaitingShipment = "awaiting_shipment"
        case onHold = "on_hold"
        case delivered
        case shipped
        case partiallyDelivered = "partially_delivered"
        case returned
    }
}

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order.Status {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case new
        case processing
        case complete
        case cancelled
        case voided
        case queued
        case awaitingShipment = "awaiting_shipment"
        case onHold = "on_hold"
        case delivered
        case shipped
        case partiallyDelivered = "partially_delivered"
        case returned
    }
}

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order.Status {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case new
        case processing
        case complete
        case cancelled
        case voided
        case queued
        case awaitingShipment = "awaiting_shipment"
        case onHold = "on_hold"
        case delivered
        case shipped
        case partiallyDelivered = "partially_delivered"
        case returned
    }
}

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order.Status {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case new
        case processing
        case complete
        case cancelled
        case voided
        case queued
        case awaitingShipment = "awaiting_shipment"
        case onHold = "on_hold"
        case delivered
        case shipped
        case partiallyDelivered = "partially_delivered"
        case returned
    }
}

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order.PriceType.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order.PriceType.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order.PriceType.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order.PriceType.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order.PriceType {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case taxExclusive = "tax_exclusive"
        case taxInclusive = "tax_inclusive"
    }
}

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order.PriceType {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case taxExclusive = "tax_exclusive"
        case taxInclusive = "tax_inclusive"
    }
}

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order.PriceType {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case taxExclusive = "tax_exclusive"
        case taxInclusive = "tax_inclusive"
    }
}

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order.PriceType {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case taxExclusive = "tax_exclusive"
        case taxInclusive = "tax_inclusive"
    }
}

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order.ResentStatus.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order.ResentStatus.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order.ResentStatus.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order.ResentStatus.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order.ResentStatus {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fullyResent = "fully_resent"
        case partiallyResent = "partially_resent"
    }
}

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order.ResentStatus {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fullyResent = "fully_resent"
        case partiallyResent = "partially_resent"
    }
}

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order.ResentStatus {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fullyResent = "fully_resent"
        case partiallyResent = "partially_resent"
    }
}

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order.ResentStatus {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fullyResent = "fully_resent"
        case partiallyResent = "partially_resent"
    }
}

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order.IsResent.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order.IsResent {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order {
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

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order {
    @Form(keys: .snake)
    public struct SubscriptionId: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var isPresent: ChargebeeContracts5.Exports.Orders.Request.Create.Order.SubscriptionId.IsPresent?
        public var `in`: String?
        public var notIn: String?

        public init(
            is: String? = nil,
            isNot: String? = nil,
            startsWith: String? = nil,
            isPresent: ChargebeeContracts5.Exports.Orders.Request.Create.Order.SubscriptionId.IsPresent? = nil,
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

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order {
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

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order {
    @Form(keys: .snake)
    public struct Status: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.Orders.Request.Create.Order.Status.Is?
        public var isNot: ChargebeeContracts5.Exports.Orders.Request.Create.Order.Status.IsNot?
        public var `in`: ChargebeeContracts5.Exports.Orders.Request.Create.Order.Status.In?
        public var notIn: ChargebeeContracts5.Exports.Orders.Request.Create.Order.Status.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.Orders.Request.Create.Order.Status.Is? = nil,
            isNot: ChargebeeContracts5.Exports.Orders.Request.Create.Order.Status.IsNot? = nil,
            in: ChargebeeContracts5.Exports.Orders.Request.Create.Order.Status.In? = nil,
            notIn: ChargebeeContracts5.Exports.Orders.Request.Create.Order.Status.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order {
    @Form(keys: .snake)
    public struct PriceType: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.Orders.Request.Create.Order.PriceType.Is?
        public var isNot: ChargebeeContracts5.Exports.Orders.Request.Create.Order.PriceType.IsNot?
        public var `in`: ChargebeeContracts5.Exports.Orders.Request.Create.Order.PriceType.In?
        public var notIn: ChargebeeContracts5.Exports.Orders.Request.Create.Order.PriceType.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.Orders.Request.Create.Order.PriceType.Is? = nil,
            isNot: ChargebeeContracts5.Exports.Orders.Request.Create.Order.PriceType.IsNot? = nil,
            in: ChargebeeContracts5.Exports.Orders.Request.Create.Order.PriceType.In? = nil,
            notIn: ChargebeeContracts5.Exports.Orders.Request.Create.Order.PriceType.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order {
    @Form(keys: .snake)
    public struct OrderDate: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order {
    @Form(keys: .snake)
    public struct ShippingDate: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order {
    @Form(keys: .snake)
    public struct ShippedAt: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order {
    @Form(keys: .snake)
    public struct DeliveredAt: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order {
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

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order {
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

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order {
    @Form(keys: .snake)
    public struct RefundableCredits: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order {
    @Form(keys: .snake)
    public struct RefundableCreditsIssued: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order {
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

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order {
    @Form(keys: .snake)
    public struct ResentStatus: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.Orders.Request.Create.Order.ResentStatus.Is?
        public var isNot: ChargebeeContracts5.Exports.Orders.Request.Create.Order.ResentStatus.IsNot?
        public var `in`: ChargebeeContracts5.Exports.Orders.Request.Create.Order.ResentStatus.In?
        public var notIn: ChargebeeContracts5.Exports.Orders.Request.Create.Order.ResentStatus.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.Orders.Request.Create.Order.ResentStatus.Is? = nil,
            isNot: ChargebeeContracts5.Exports.Orders.Request.Create.Order.ResentStatus.IsNot? = nil,
            in: ChargebeeContracts5.Exports.Orders.Request.Create.Order.ResentStatus.In? = nil,
            notIn: ChargebeeContracts5.Exports.Orders.Request.Create.Order.ResentStatus.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order {
    @Form(keys: .snake)
    public struct IsResent: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.Orders.Request.Create.Order.IsResent.Is?

        public init(is: ChargebeeContracts5.Exports.Orders.Request.Create.Order.IsResent.Is? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts5.Exports.Orders.Request.Create.Order {
    @Form(keys: .snake)
    public struct OriginalOrderId: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.Exports.Orders.Request.Create {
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

extension ChargebeeContracts5.Exports.Orders.Request.Create {
    @Form(keys: .snake)
    public struct Order: Hashable, Sendable, Form.Coded {
        public var id: ChargebeeContracts5.Exports.Orders.Request.Create.Order.Id?
        public var subscriptionId: ChargebeeContracts5.Exports.Orders.Request.Create.Order.SubscriptionId?
        public var customerId: ChargebeeContracts5.Exports.Orders.Request.Create.Order.CustomerId?
        public var status: ChargebeeContracts5.Exports.Orders.Request.Create.Order.Status?
        public var priceType: ChargebeeContracts5.Exports.Orders.Request.Create.Order.PriceType?
        public var orderDate: ChargebeeContracts5.Exports.Orders.Request.Create.Order.OrderDate?
        public var shippingDate: ChargebeeContracts5.Exports.Orders.Request.Create.Order.ShippingDate?
        public var shippedAt: ChargebeeContracts5.Exports.Orders.Request.Create.Order.ShippedAt?
        public var deliveredAt: ChargebeeContracts5.Exports.Orders.Request.Create.Order.DeliveredAt?
        public var cancelledAt: ChargebeeContracts5.Exports.Orders.Request.Create.Order.CancelledAt?
        public var amountPaid: ChargebeeContracts5.Exports.Orders.Request.Create.Order.AmountPaid?
        public var refundableCredits: ChargebeeContracts5.Exports.Orders.Request.Create.Order.RefundableCredits?
        public var refundableCreditsIssued: ChargebeeContracts5.Exports.Orders.Request.Create.Order.RefundableCreditsIssued?
        public var updatedAt: ChargebeeContracts5.Exports.Orders.Request.Create.Order.UpdatedAt?
        public var resentStatus: ChargebeeContracts5.Exports.Orders.Request.Create.Order.ResentStatus?
        public var isResent: ChargebeeContracts5.Exports.Orders.Request.Create.Order.IsResent?
        public var originalOrderId: ChargebeeContracts5.Exports.Orders.Request.Create.Order.OriginalOrderId?

        @inline(never)
        public init(
            id: ChargebeeContracts5.Exports.Orders.Request.Create.Order.Id? = nil,
            subscriptionId: ChargebeeContracts5.Exports.Orders.Request.Create.Order.SubscriptionId? = nil,
            customerId: ChargebeeContracts5.Exports.Orders.Request.Create.Order.CustomerId? = nil,
            status: ChargebeeContracts5.Exports.Orders.Request.Create.Order.Status? = nil,
            priceType: ChargebeeContracts5.Exports.Orders.Request.Create.Order.PriceType? = nil,
            orderDate: ChargebeeContracts5.Exports.Orders.Request.Create.Order.OrderDate? = nil,
            shippingDate: ChargebeeContracts5.Exports.Orders.Request.Create.Order.ShippingDate? = nil,
            shippedAt: ChargebeeContracts5.Exports.Orders.Request.Create.Order.ShippedAt? = nil,
            deliveredAt: ChargebeeContracts5.Exports.Orders.Request.Create.Order.DeliveredAt? = nil,
            cancelledAt: ChargebeeContracts5.Exports.Orders.Request.Create.Order.CancelledAt? = nil,
            amountPaid: ChargebeeContracts5.Exports.Orders.Request.Create.Order.AmountPaid? = nil,
            refundableCredits: ChargebeeContracts5.Exports.Orders.Request.Create.Order.RefundableCredits? = nil,
            refundableCreditsIssued: ChargebeeContracts5.Exports.Orders.Request.Create.Order.RefundableCreditsIssued? = nil,
            updatedAt: ChargebeeContracts5.Exports.Orders.Request.Create.Order.UpdatedAt? = nil,
            resentStatus: ChargebeeContracts5.Exports.Orders.Request.Create.Order.ResentStatus? = nil,
            isResent: ChargebeeContracts5.Exports.Orders.Request.Create.Order.IsResent? = nil,
            originalOrderId: ChargebeeContracts5.Exports.Orders.Request.Create.Order.OriginalOrderId? = nil
        ) {
            self.id = id
            self.subscriptionId = subscriptionId
            self.customerId = customerId
            self.status = status
            self.priceType = priceType
            self.orderDate = orderDate
            self.shippingDate = shippingDate
            self.shippedAt = shippedAt
            self.deliveredAt = deliveredAt
            self.cancelledAt = cancelledAt
            self.amountPaid = amountPaid
            self.refundableCredits = refundableCredits
            self.refundableCreditsIssued = refundableCreditsIssued
            self.updatedAt = updatedAt
            self.resentStatus = resentStatus
            self.isResent = isResent
            self.originalOrderId = originalOrderId
        }
    }
}
