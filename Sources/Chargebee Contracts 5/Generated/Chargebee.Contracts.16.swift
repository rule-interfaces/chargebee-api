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
    public struct Customers: Customers.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ChargebeeContracts5.Exports.Customers.Request.CreateHeaders,
                _ request: ChargebeeContracts5.Exports.Customers.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.Customers.Reply.Create
        }
    }
}

extension ChargebeeContracts5.Exports.Customers: HTTP.Interface {}

extension ChargebeeContracts5.Exports.Customers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/exports/customers"
        HTTP.Header.record(ChargebeeContracts5.Exports.Customers.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts5.Exports.Customers.Request.Create.self)
    }
}

extension ChargebeeContracts5.Exports.Customers {
    public enum Request {}
}

extension ChargebeeContracts5.Exports.Customers.Request {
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

extension ChargebeeContracts5.Exports.Customers.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var exportType: ChargebeeContracts5.Exports.Customers.Request.Create.ExportType?
        public var businessEntityId: ChargebeeContracts5.Exports.Customers.Request.Create.BusinessEntityId?
        public var customer: ChargebeeContracts5.Exports.Customers.Request.Create.Customer?
        public var relationship: ChargebeeContracts5.Exports.Customers.Request.Create.Relationship?

        @inline(never)
        public init(
            exportType: ChargebeeContracts5.Exports.Customers.Request.Create.ExportType? = nil,
            businessEntityId: ChargebeeContracts5.Exports.Customers.Request.Create.BusinessEntityId? = nil,
            customer: ChargebeeContracts5.Exports.Customers.Request.Create.Customer? = nil,
            relationship: ChargebeeContracts5.Exports.Customers.Request.Create.Relationship? = nil
        ) {
            self.exportType = exportType
            self.businessEntityId = businessEntityId
            self.customer = customer
            self.relationship = relationship
        }
    }
}

extension ChargebeeContracts5.Exports.Customers {
    public enum Reply {}
}

extension ChargebeeContracts5.Exports.Customers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var export: Chargebee.Export

        public init(export: Chargebee.Export) {
            self.export = export
        }
    }
}

extension ChargebeeContracts5.Exports.Customers.Request.CreateHeaders {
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

extension ChargebeeContracts5.Exports.Customers.Request.CreateHeaders {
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

extension ChargebeeContracts5.Exports.Customers.Request.Create.ExportType {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.FirstName.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.FirstName {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.LastName.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.LastName {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Email.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Email {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Company.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Company {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Phone.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Phone {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.AutoCollection.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.AutoCollection.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.AutoCollection.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.AutoCollection.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.AutoCollection {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case on
        case off
    }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.AutoCollection {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case on
        case off
    }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.AutoCollection {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case on
        case off
    }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.AutoCollection {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case on
        case off
    }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Taxability.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Taxability.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Taxability.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Taxability.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Taxability {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case taxable
        case exempt
        case zeroRated = "zero_rated"
    }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Taxability {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case taxable
        case exempt
        case zeroRated = "zero_rated"
    }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Taxability {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case taxable
        case exempt
        case zeroRated = "zero_rated"
    }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Taxability {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case taxable
        case exempt
        case zeroRated = "zero_rated"
    }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.OfflinePaymentMethod.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.OfflinePaymentMethod.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.OfflinePaymentMethod.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.OfflinePaymentMethod.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.OfflinePaymentMethod {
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

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.OfflinePaymentMethod {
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

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.OfflinePaymentMethod {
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

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.OfflinePaymentMethod {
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

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.AutoCloseInvoices.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.AutoCloseInvoices {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Channel.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Channel.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Channel.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Channel.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Channel {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Channel {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Channel {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Channel {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer {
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

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer {
    @Form(keys: .snake)
    public struct FirstName: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var isPresent: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.FirstName.IsPresent?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil, isPresent: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.FirstName.IsPresent? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
            self.isPresent = isPresent
        }
    }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer {
    @Form(keys: .snake)
    public struct LastName: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var isPresent: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.LastName.IsPresent?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil, isPresent: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.LastName.IsPresent? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
            self.isPresent = isPresent
        }
    }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer {
    @Form(keys: .snake)
    public struct Email: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var isPresent: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Email.IsPresent?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil, isPresent: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Email.IsPresent? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
            self.isPresent = isPresent
        }
    }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer {
    @Form(keys: .snake)
    public struct Company: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var isPresent: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Company.IsPresent?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil, isPresent: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Company.IsPresent? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
            self.isPresent = isPresent
        }
    }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer {
    @Form(keys: .snake)
    public struct Phone: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var isPresent: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Phone.IsPresent?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil, isPresent: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Phone.IsPresent? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
            self.isPresent = isPresent
        }
    }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer {
    @Form(keys: .snake)
    public struct AutoCollection: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.AutoCollection.Is?
        public var isNot: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.AutoCollection.IsNot?
        public var `in`: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.AutoCollection.In?
        public var notIn: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.AutoCollection.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.AutoCollection.Is? = nil,
            isNot: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.AutoCollection.IsNot? = nil,
            in: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.AutoCollection.In? = nil,
            notIn: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.AutoCollection.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer {
    @Form(keys: .snake)
    public struct Taxability: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Taxability.Is?
        public var isNot: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Taxability.IsNot?
        public var `in`: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Taxability.In?
        public var notIn: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Taxability.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Taxability.Is? = nil,
            isNot: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Taxability.IsNot? = nil,
            in: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Taxability.In? = nil,
            notIn: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Taxability.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer {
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

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer {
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

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer {
    @Form(keys: .snake)
    public struct OfflinePaymentMethod: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.OfflinePaymentMethod.Is?
        public var isNot: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.OfflinePaymentMethod.IsNot?
        public var `in`: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.OfflinePaymentMethod.In?
        public var notIn: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.OfflinePaymentMethod.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.OfflinePaymentMethod.Is? = nil,
            isNot: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.OfflinePaymentMethod.IsNot? = nil,
            in: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.OfflinePaymentMethod.In? = nil,
            notIn: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.OfflinePaymentMethod.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer {
    @Form(keys: .snake)
    public struct AutoCloseInvoices: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.AutoCloseInvoices.Is?

        public init(is: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.AutoCloseInvoices.Is? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Customer {
    @Form(keys: .snake)
    public struct Channel: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Channel.Is?
        public var isNot: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Channel.IsNot?
        public var `in`: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Channel.In?
        public var notIn: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Channel.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Channel.Is? = nil,
            isNot: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Channel.IsNot? = nil,
            in: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Channel.In? = nil,
            notIn: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Channel.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create.Relationship {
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

extension ChargebeeContracts5.Exports.Customers.Request.Create.Relationship {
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

extension ChargebeeContracts5.Exports.Customers.Request.Create.Relationship {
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

extension ChargebeeContracts5.Exports.Customers.Request.Create {
    public enum ExportType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case data
        case importFriendlyData = "import_friendly_data"
    }
}

extension ChargebeeContracts5.Exports.Customers.Request.Create {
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

extension ChargebeeContracts5.Exports.Customers.Request.Create {
    @Form(keys: .snake)
    public struct Customer: Hashable, Sendable, Form.Coded {
        public var id: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Id?
        public var firstName: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.FirstName?
        public var lastName: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.LastName?
        public var email: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Email?
        public var company: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Company?
        public var phone: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Phone?
        public var autoCollection: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.AutoCollection?
        public var taxability: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Taxability?
        public var createdAt: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.CreatedAt?
        public var updatedAt: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.UpdatedAt?
        public var offlinePaymentMethod: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.OfflinePaymentMethod?
        public var autoCloseInvoices: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.AutoCloseInvoices?
        public var channel: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Channel?

        @inline(never)
        public init(
            id: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Id? = nil,
            firstName: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.FirstName? = nil,
            lastName: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.LastName? = nil,
            email: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Email? = nil,
            company: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Company? = nil,
            phone: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Phone? = nil,
            autoCollection: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.AutoCollection? = nil,
            taxability: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Taxability? = nil,
            createdAt: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.CreatedAt? = nil,
            updatedAt: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.UpdatedAt? = nil,
            offlinePaymentMethod: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.OfflinePaymentMethod? = nil,
            autoCloseInvoices: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.AutoCloseInvoices? = nil,
            channel: ChargebeeContracts5.Exports.Customers.Request.Create.Customer.Channel? = nil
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

extension ChargebeeContracts5.Exports.Customers.Request.Create {
    @Form(keys: .snake)
    public struct Relationship: Hashable, Sendable, Form.Coded {
        public var parentId: ChargebeeContracts5.Exports.Customers.Request.Create.Relationship.ParentId?
        public var paymentOwnerId: ChargebeeContracts5.Exports.Customers.Request.Create.Relationship.PaymentOwnerId?
        public var invoiceOwnerId: ChargebeeContracts5.Exports.Customers.Request.Create.Relationship.InvoiceOwnerId?

        public init(
            parentId: ChargebeeContracts5.Exports.Customers.Request.Create.Relationship.ParentId? = nil,
            paymentOwnerId: ChargebeeContracts5.Exports.Customers.Request.Create.Relationship.PaymentOwnerId? = nil,
            invoiceOwnerId: ChargebeeContracts5.Exports.Customers.Request.Create.Relationship.InvoiceOwnerId? = nil
        ) {
            self.parentId = parentId
            self.paymentOwnerId = paymentOwnerId
            self.invoiceOwnerId = invoiceOwnerId
        }
    }
}
