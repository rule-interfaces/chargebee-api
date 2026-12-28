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
    public struct Coupons: Coupons.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ChargebeeContracts5.Exports.Coupons.Request.CreateHeaders,
                _ request: ChargebeeContracts5.Exports.Coupons.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.Coupons.Reply.Create
        }
    }
}

extension ChargebeeContracts5.Exports.Coupons: HTTP.Interface {}

extension ChargebeeContracts5.Exports.Coupons.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/exports/coupons"
        HTTP.Header.record(ChargebeeContracts5.Exports.Coupons.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts5.Exports.Coupons.Request.Create.self)
    }
}

extension ChargebeeContracts5.Exports.Coupons {
    public enum Request {}
}

extension ChargebeeContracts5.Exports.Coupons.Request {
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

extension ChargebeeContracts5.Exports.Coupons.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var currencyCode: ChargebeeContracts5.Exports.Coupons.Request.Create.CurrencyCode?
        public var applicableItemPriceIds: ChargebeeContracts5.Exports.Coupons.Request.Create.ApplicableItemPriceIds?
        public var coupon: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon?

        @inline(never)
        public init(
            currencyCode: ChargebeeContracts5.Exports.Coupons.Request.Create.CurrencyCode? = nil,
            applicableItemPriceIds: ChargebeeContracts5.Exports.Coupons.Request.Create.ApplicableItemPriceIds? = nil,
            coupon: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon? = nil
        ) {
            self.currencyCode = currencyCode
            self.applicableItemPriceIds = applicableItemPriceIds
            self.coupon = coupon
        }
    }
}

extension ChargebeeContracts5.Exports.Coupons {
    public enum Reply {}
}

extension ChargebeeContracts5.Exports.Coupons.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var export: Chargebee.Export

        public init(export: Chargebee.Export) {
            self.export = export
        }
    }
}

extension ChargebeeContracts5.Exports.Coupons.Request.CreateHeaders {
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

extension ChargebeeContracts5.Exports.Coupons.Request.CreateHeaders {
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

extension ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.DiscountType.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.DiscountType.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.DiscountType.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.DiscountType.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.DiscountType {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixedAmount = "fixed_amount"
        case percentage
        case offerQuantity = "offer_quantity"
    }
}

extension ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.DiscountType {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixedAmount = "fixed_amount"
        case percentage
        case offerQuantity = "offer_quantity"
    }
}

extension ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.DiscountType {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixedAmount = "fixed_amount"
        case percentage
        case offerQuantity = "offer_quantity"
    }
}

extension ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.DiscountType {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixedAmount = "fixed_amount"
        case percentage
        case offerQuantity = "offer_quantity"
    }
}

extension ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.DurationType.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.DurationType.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.DurationType.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.DurationType.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.DurationType {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case oneTime = "one_time"
        case forever
        case limitedPeriod = "limited_period"
    }
}

extension ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.DurationType {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case oneTime = "one_time"
        case forever
        case limitedPeriod = "limited_period"
    }
}

extension ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.DurationType {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case oneTime = "one_time"
        case forever
        case limitedPeriod = "limited_period"
    }
}

extension ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.DurationType {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case oneTime = "one_time"
        case forever
        case limitedPeriod = "limited_period"
    }
}

extension ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.Status.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.Status.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.Status.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.Status.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.Status {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case expired
        case archived
        case deleted
        case future
    }
}

extension ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.Status {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case expired
        case archived
        case deleted
        case future
    }
}

extension ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.Status {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case expired
        case archived
        case deleted
        case future
    }
}

extension ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.Status {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case expired
        case archived
        case deleted
        case future
    }
}

extension ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.ApplyOn.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.ApplyOn.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.ApplyOn.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.ApplyOn.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.ApplyOn {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoiceAmount = "invoice_amount"
        case eachSpecifiedItem = "each_specified_item"
    }
}

extension ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.ApplyOn {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoiceAmount = "invoice_amount"
        case eachSpecifiedItem = "each_specified_item"
    }
}

extension ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.ApplyOn {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoiceAmount = "invoice_amount"
        case eachSpecifiedItem = "each_specified_item"
    }
}

extension ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.ApplyOn {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoiceAmount = "invoice_amount"
        case eachSpecifiedItem = "each_specified_item"
    }
}

extension ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon {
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

extension ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon {
    @Form(keys: .snake)
    public struct Name: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon {
    @Form(keys: .snake)
    public struct DiscountType: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.DiscountType.Is?
        public var isNot: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.DiscountType.IsNot?
        public var `in`: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.DiscountType.In?
        public var notIn: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.DiscountType.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.DiscountType.Is? = nil,
            isNot: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.DiscountType.IsNot? = nil,
            in: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.DiscountType.In? = nil,
            notIn: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.DiscountType.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon {
    @Form(keys: .snake)
    public struct DurationType: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.DurationType.Is?
        public var isNot: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.DurationType.IsNot?
        public var `in`: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.DurationType.In?
        public var notIn: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.DurationType.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.DurationType.Is? = nil,
            isNot: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.DurationType.IsNot? = nil,
            in: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.DurationType.In? = nil,
            notIn: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.DurationType.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon {
    @Form(keys: .snake)
    public struct Status: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.Status.Is?
        public var isNot: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.Status.IsNot?
        public var `in`: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.Status.In?
        public var notIn: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.Status.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.Status.Is? = nil,
            isNot: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.Status.IsNot? = nil,
            in: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.Status.In? = nil,
            notIn: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.Status.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon {
    @Form(keys: .snake)
    public struct ApplyOn: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.ApplyOn.Is?
        public var isNot: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.ApplyOn.IsNot?
        public var `in`: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.ApplyOn.In?
        public var notIn: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.ApplyOn.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.ApplyOn.Is? = nil,
            isNot: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.ApplyOn.IsNot? = nil,
            in: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.ApplyOn.In? = nil,
            notIn: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.ApplyOn.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon {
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

extension ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon {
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

extension ChargebeeContracts5.Exports.Coupons.Request.Create {
    @Form(keys: .snake)
    public struct CurrencyCode: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.Exports.Coupons.Request.Create {
    @Form(keys: .snake)
    public struct ApplicableItemPriceIds: Hashable, Sendable, Form.Coded {
        public var `in`: String?
        public var `is`: String?

        public init(in: String? = nil, is: String? = nil) {
            self.`in` = `in`
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts5.Exports.Coupons.Request.Create {
    @Form(keys: .snake)
    public struct Coupon: Hashable, Sendable, Form.Coded {
        public var id: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.Id?
        public var name: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.Name?
        public var discountType: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.DiscountType?
        public var durationType: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.DurationType?
        public var status: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.Status?
        public var applyOn: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.ApplyOn?
        public var createdAt: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.CreatedAt?
        public var updatedAt: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.UpdatedAt?

        @inline(never)
        public init(
            id: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.Id? = nil,
            name: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.Name? = nil,
            discountType: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.DiscountType? = nil,
            durationType: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.DurationType? = nil,
            status: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.Status? = nil,
            applyOn: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.ApplyOn? = nil,
            createdAt: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.CreatedAt? = nil,
            updatedAt: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon.UpdatedAt? = nil
        ) {
            self.id = id
            self.name = name
            self.discountType = discountType
            self.durationType = durationType
            self.status = status
            self.applyOn = applyOn
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
