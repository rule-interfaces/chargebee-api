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
    public struct ItemPrices: ItemPrices.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ChargebeeContracts5.Exports.ItemPrices.Request.CreateHeaders,
                _ request: ChargebeeContracts5.Exports.ItemPrices.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.ItemPrices.Reply.Create
        }
    }
}

extension ChargebeeContracts5.Exports.ItemPrices: HTTP.Interface {}

extension ChargebeeContracts5.Exports.ItemPrices.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/exports/item_prices"
        HTTP.Header.record(ChargebeeContracts5.Exports.ItemPrices.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts5.Exports.ItemPrices.Request.Create.self)
    }
}

extension ChargebeeContracts5.Exports.ItemPrices {
    public enum Request {}
}

extension ChargebeeContracts5.Exports.ItemPrices.Request {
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

extension ChargebeeContracts5.Exports.ItemPrices.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var itemFamilyId: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemFamilyId?
        public var itemType: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemType?
        public var currencyCode: ChargebeeContracts5.Exports.ItemPrices.Request.Create.CurrencyCode?
        public var businessEntityId: ChargebeeContracts5.Exports.ItemPrices.Request.Create.BusinessEntityId?
        public var includeSiteLevelResources: ChargebeeContracts5.Exports.ItemPrices.Request.Create.IncludeSiteLevelResources?
        public var itemPrice: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice?

        @inline(never)
        public init(
            itemFamilyId: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemFamilyId? = nil,
            itemType: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemType? = nil,
            currencyCode: ChargebeeContracts5.Exports.ItemPrices.Request.Create.CurrencyCode? = nil,
            businessEntityId: ChargebeeContracts5.Exports.ItemPrices.Request.Create.BusinessEntityId? = nil,
            includeSiteLevelResources: ChargebeeContracts5.Exports.ItemPrices.Request.Create.IncludeSiteLevelResources? = nil,
            itemPrice: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice? = nil
        ) {
            self.itemFamilyId = itemFamilyId
            self.itemType = itemType
            self.currencyCode = currencyCode
            self.businessEntityId = businessEntityId
            self.includeSiteLevelResources = includeSiteLevelResources
            self.itemPrice = itemPrice
        }
    }
}

extension ChargebeeContracts5.Exports.ItemPrices {
    public enum Reply {}
}

extension ChargebeeContracts5.Exports.ItemPrices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var export: Chargebee.Export

        public init(export: Chargebee.Export) {
            self.export = export
        }
    }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.CreateHeaders {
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

extension ChargebeeContracts5.Exports.ItemPrices.Request.CreateHeaders {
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

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemType.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemType.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemType.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemType.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemType {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
        case charge
    }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemType {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
        case charge
    }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemType {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
        case charge
    }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemType {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
        case charge
    }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.BusinessEntityId.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.BusinessEntityId {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.IncludeSiteLevelResources.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.IncludeSiteLevelResources {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.PricingModel.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.PricingModel.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.PricingModel.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.PricingModel.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.PricingModel {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case flatFee = "flat_fee"
        case perUnit = "per_unit"
        case tiered
        case volume
        case stairstep
    }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.PricingModel {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case flatFee = "flat_fee"
        case perUnit = "per_unit"
        case tiered
        case volume
        case stairstep
    }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.PricingModel {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case flatFee = "flat_fee"
        case perUnit = "per_unit"
        case tiered
        case volume
        case stairstep
    }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.PricingModel {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case flatFee = "flat_fee"
        case perUnit = "per_unit"
        case tiered
        case volume
        case stairstep
    }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.TrialPeriodUnit.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.TrialPeriodUnit.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.TrialPeriodUnit.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.TrialPeriodUnit.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.TrialPeriodUnit {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
    }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.TrialPeriodUnit {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
    }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.TrialPeriodUnit {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
    }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.TrialPeriodUnit {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
    }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.Status.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.Status.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.Status.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.Status.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.Status {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
        case deleted
    }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.Status {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
        case deleted
    }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.Status {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
        case deleted
    }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.Status {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
        case deleted
    }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.PeriodUnit.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.PeriodUnit.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.PeriodUnit.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.PeriodUnit.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.PeriodUnit {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
        case year
    }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.PeriodUnit {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
        case year
    }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.PeriodUnit {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
        case year
    }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.PeriodUnit {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
        case year
    }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.Channel.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.Channel.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.Channel.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.Channel.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.Channel {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.Channel {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.Channel {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.Channel {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice {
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

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice {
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

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice {
    @Form(keys: .snake)
    public struct PricingModel: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.PricingModel.Is?
        public var isNot: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.PricingModel.IsNot?
        public var `in`: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.PricingModel.In?
        public var notIn: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.PricingModel.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.PricingModel.Is? = nil,
            isNot: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.PricingModel.IsNot? = nil,
            in: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.PricingModel.In? = nil,
            notIn: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.PricingModel.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice {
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

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice {
    @Form(keys: .snake)
    public struct PriceVariantId: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice {
    @Form(keys: .snake)
    public struct TrialPeriod: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice {
    @Form(keys: .snake)
    public struct TrialPeriodUnit: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.TrialPeriodUnit.Is?
        public var isNot: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.TrialPeriodUnit.IsNot?
        public var `in`: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.TrialPeriodUnit.In?
        public var notIn: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.TrialPeriodUnit.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.TrialPeriodUnit.Is? = nil,
            isNot: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.TrialPeriodUnit.IsNot? = nil,
            in: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.TrialPeriodUnit.In? = nil,
            notIn: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.TrialPeriodUnit.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice {
    @Form(keys: .snake)
    public struct Status: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.Status.Is?
        public var isNot: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.Status.IsNot?
        public var `in`: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.Status.In?
        public var notIn: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.Status.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.Status.Is? = nil,
            isNot: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.Status.IsNot? = nil,
            in: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.Status.In? = nil,
            notIn: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.Status.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice {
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

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice {
    @Form(keys: .snake)
    public struct PeriodUnit: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.PeriodUnit.Is?
        public var isNot: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.PeriodUnit.IsNot?
        public var `in`: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.PeriodUnit.In?
        public var notIn: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.PeriodUnit.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.PeriodUnit.Is? = nil,
            isNot: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.PeriodUnit.IsNot? = nil,
            in: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.PeriodUnit.In? = nil,
            notIn: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.PeriodUnit.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice {
    @Form(keys: .snake)
    public struct Period: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice {
    @Form(keys: .snake)
    public struct Channel: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.Channel.Is?
        public var isNot: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.Channel.IsNot?
        public var `in`: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.Channel.In?
        public var notIn: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.Channel.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.Channel.Is? = nil,
            isNot: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.Channel.IsNot? = nil,
            in: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.Channel.In? = nil,
            notIn: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.Channel.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create {
    @Form(keys: .snake)
    public struct ItemFamilyId: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create {
    @Form(keys: .snake)
    public struct ItemType: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemType.Is?
        public var isNot: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemType.IsNot?
        public var `in`: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemType.In?
        public var notIn: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemType.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemType.Is? = nil,
            isNot: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemType.IsNot? = nil,
            in: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemType.In? = nil,
            notIn: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemType.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create {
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

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create {
    @Form(keys: .snake)
    public struct BusinessEntityId: Hashable, Sendable, Form.Coded {
        public var isPresent: ChargebeeContracts5.Exports.ItemPrices.Request.Create.BusinessEntityId.IsPresent?
        public var `is`: String?

        public init(isPresent: ChargebeeContracts5.Exports.ItemPrices.Request.Create.BusinessEntityId.IsPresent? = nil, is: String? = nil) {
            self.isPresent = isPresent
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create {
    @Form(keys: .snake)
    public struct IncludeSiteLevelResources: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.ItemPrices.Request.Create.IncludeSiteLevelResources.Is?

        public init(is: ChargebeeContracts5.Exports.ItemPrices.Request.Create.IncludeSiteLevelResources.Is? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts5.Exports.ItemPrices.Request.Create {
    @Form(keys: .snake)
    public struct ItemPrice: Hashable, Sendable, Form.Coded {
        public var id: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.Id?
        public var name: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.Name?
        public var pricingModel: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.PricingModel?
        public var itemId: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.ItemId?
        public var priceVariantId: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.PriceVariantId?
        public var trialPeriod: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.TrialPeriod?
        public var trialPeriodUnit: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.TrialPeriodUnit?
        public var status: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.Status?
        public var updatedAt: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.UpdatedAt?
        public var periodUnit: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.PeriodUnit?
        public var period: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.Period?
        public var channel: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.Channel?

        @inline(never)
        public init(
            id: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.Id? = nil,
            name: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.Name? = nil,
            pricingModel: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.PricingModel? = nil,
            itemId: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.ItemId? = nil,
            priceVariantId: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.PriceVariantId? = nil,
            trialPeriod: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.TrialPeriod? = nil,
            trialPeriodUnit: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.TrialPeriodUnit? = nil,
            status: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.Status? = nil,
            updatedAt: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.UpdatedAt? = nil,
            periodUnit: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.PeriodUnit? = nil,
            period: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.Period? = nil,
            channel: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice.Channel? = nil
        ) {
            self.id = id
            self.name = name
            self.pricingModel = pricingModel
            self.itemId = itemId
            self.priceVariantId = priceVariantId
            self.trialPeriod = trialPeriod
            self.trialPeriodUnit = trialPeriodUnit
            self.status = status
            self.updatedAt = updatedAt
            self.periodUnit = periodUnit
            self.period = period
            self.channel = channel
        }
    }
}
