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

extension ChargebeeContracts2.VirtualBankAccounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CreateUsingPermanentToken: CreateUsingPermanentToken.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ChargebeeContracts2.VirtualBankAccounts.CreateUsingPermanentToken.Request.CreateHeaders,
                _ request: ChargebeeContracts2.VirtualBankAccounts.CreateUsingPermanentToken.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts2.VirtualBankAccounts.CreateUsingPermanentToken.Reply.Create
        }
    }
}

extension ChargebeeContracts2.VirtualBankAccounts.CreateUsingPermanentToken: HTTP.Interface {}

extension ChargebeeContracts2.VirtualBankAccounts.CreateUsingPermanentToken.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/virtual_bank_accounts/create_using_permanent_token"
        HTTP.Header.record(ChargebeeContracts2.VirtualBankAccounts.CreateUsingPermanentToken.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts2.VirtualBankAccounts.CreateUsingPermanentToken.Request.Create.self)
    }
}

extension ChargebeeContracts2.VirtualBankAccounts.CreateUsingPermanentToken {
    public enum Request {}
}

extension ChargebeeContracts2.VirtualBankAccounts.CreateUsingPermanentToken.Request {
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

extension ChargebeeContracts2.VirtualBankAccounts.CreateUsingPermanentToken.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var customerId: String
        public var referenceId: String
        public var gatewayAccountId: String?
        public var scheme: ChargebeeContracts2.VirtualBankAccounts.CreateUsingPermanentToken.Request.Create.Scheme?

        public init(customerId: String, referenceId: String, gatewayAccountId: String? = nil, scheme: ChargebeeContracts2.VirtualBankAccounts.CreateUsingPermanentToken.Request.Create.Scheme? = nil) {
            self.customerId = customerId
            self.referenceId = referenceId
            self.gatewayAccountId = gatewayAccountId
            self.scheme = scheme
        }
    }
}

extension ChargebeeContracts2.VirtualBankAccounts.CreateUsingPermanentToken {
    public enum Reply {}
}

extension ChargebeeContracts2.VirtualBankAccounts.CreateUsingPermanentToken.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var virtualBankAccount: Chargebee.VirtualBankAccount
        public var customer: Chargebee.Customer?

        @inline(never)
        public init(virtualBankAccount: Chargebee.VirtualBankAccount, customer: Chargebee.Customer? = nil) {
            self.virtualBankAccount = virtualBankAccount
            self.customer = customer
        }
    }
}

extension ChargebeeContracts2.VirtualBankAccounts.CreateUsingPermanentToken.Request.CreateHeaders {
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

extension ChargebeeContracts2.VirtualBankAccounts.CreateUsingPermanentToken.Request.CreateHeaders {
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

extension ChargebeeContracts2.VirtualBankAccounts.CreateUsingPermanentToken.Request.Create.Scheme {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.VirtualBankAccounts.CreateUsingPermanentToken.Request.Create {
    public enum Scheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case achCredit = "ach_credit"
        case sepaCredit = "sepa_credit"
        case usAutomatedBankTransfer = "us_automated_bank_transfer"
        case gbAutomatedBankTransfer = "gb_automated_bank_transfer"
        case euAutomatedBankTransfer = "eu_automated_bank_transfer"
        case jpAutomatedBankTransfer = "jp_automated_bank_transfer"
        case mxAutomatedBankTransfer = "mx_automated_bank_transfer"
    }
}
