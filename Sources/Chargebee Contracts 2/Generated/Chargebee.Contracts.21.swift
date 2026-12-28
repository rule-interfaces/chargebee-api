public import Chargebee_Types
public import Chargebee_Types_1
public import Chargebee_Types_2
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

extension ChargebeeContracts2.PaymentSources {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CreateBankAccount: CreateBankAccount.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ChargebeeContracts2.PaymentSources.CreateBankAccount.Request.CreateHeaders,
                _ request: ChargebeeContracts2.PaymentSources.CreateBankAccount.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts2.PaymentSources.CreateBankAccount.Reply.Create
        }
    }
}

extension ChargebeeContracts2.PaymentSources.CreateBankAccount: HTTP.Interface {}

extension ChargebeeContracts2.PaymentSources.CreateBankAccount.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/payment_sources/create_bank_account"
        HTTP.Header.record(ChargebeeContracts2.PaymentSources.CreateBankAccount.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts2.PaymentSources.CreateBankAccount.Request.Create.self)
    }
}

extension ChargebeeContracts2.PaymentSources.CreateBankAccount {
    public enum Request {}
}

extension ChargebeeContracts2.PaymentSources.CreateBankAccount.Request {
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

extension ChargebeeContracts2.PaymentSources.CreateBankAccount.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var customerId: String
        public var issuingCountry: String?
        public var replacePrimaryPaymentSource: Bool?
        public var bankAccount: ChargebeeContracts2.PaymentSources.CreateBankAccount.Request.Create.BankAccount?

        public init(
            customerId: String,
            issuingCountry: String? = nil,
            replacePrimaryPaymentSource: Bool? = nil,
            bankAccount: ChargebeeContracts2.PaymentSources.CreateBankAccount.Request.Create.BankAccount? = nil
        ) {
            self.customerId = customerId
            self.issuingCountry = issuingCountry
            self.replacePrimaryPaymentSource = replacePrimaryPaymentSource
            self.bankAccount = bankAccount
        }
    }
}

extension ChargebeeContracts2.PaymentSources.CreateBankAccount {
    public enum Reply {}
}

extension ChargebeeContracts2.PaymentSources.CreateBankAccount.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var customer: Chargebee.Customer
        public var paymentSource: Chargebee.PaymentSource

        @inline(never)
        public init(customer: Chargebee.Customer, paymentSource: Chargebee.PaymentSource) {
            self.customer = customer
            self.paymentSource = paymentSource
        }
    }
}

extension ChargebeeContracts2.PaymentSources.CreateBankAccount.Request.CreateHeaders {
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

extension ChargebeeContracts2.PaymentSources.CreateBankAccount.Request.CreateHeaders {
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

extension ChargebeeContracts2.PaymentSources.CreateBankAccount.Request.Create.BankAccount.AccountType {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.PaymentSources.CreateBankAccount.Request.Create.BankAccount.AccountHolderType {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.PaymentSources.CreateBankAccount.Request.Create.BankAccount.EcheckType {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.PaymentSources.CreateBankAccount.Request.Create.BankAccount {
    public enum AccountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case checking
        case savings
        case businessChecking = "business_checking"
        case current
    }
}

extension ChargebeeContracts2.PaymentSources.CreateBankAccount.Request.Create.BankAccount {
    public enum AccountHolderType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case individual
        case company
    }
}

extension ChargebeeContracts2.PaymentSources.CreateBankAccount.Request.Create.BankAccount {
    public enum EcheckType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case ppd
        case ccd
    }
}

extension ChargebeeContracts2.PaymentSources.CreateBankAccount.Request.Create {
    @Form(keys: .snake)
    public struct BankAccount: Hashable, Sendable, Form.Coded {
        public var gatewayAccountId: String?
        public var iban: String?
        public var firstName: String?
        public var lastName: String?
        public var company: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var phone: String?
        public var bankName: String?
        public var accountNumber: String?
        public var routingNumber: String?
        public var bankCode: String?
        public var accountType: ChargebeeContracts2.PaymentSources.CreateBankAccount.Request.Create.BankAccount.AccountType?
        public var accountHolderType: ChargebeeContracts2.PaymentSources.CreateBankAccount.Request.Create.BankAccount.AccountHolderType?
        public var echeckType: ChargebeeContracts2.PaymentSources.CreateBankAccount.Request.Create.BankAccount.EcheckType?
        public var swedishIdentityNumber: String?
        public var billingAddress: String?

        public init(
            gatewayAccountId: String? = nil,
            iban: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            company: String? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            phone: String? = nil,
            bankName: String? = nil,
            accountNumber: String? = nil,
            routingNumber: String? = nil,
            bankCode: String? = nil,
            accountType: ChargebeeContracts2.PaymentSources.CreateBankAccount.Request.Create.BankAccount.AccountType? = nil,
            accountHolderType: ChargebeeContracts2.PaymentSources.CreateBankAccount.Request.Create.BankAccount.AccountHolderType? = nil,
            echeckType: ChargebeeContracts2.PaymentSources.CreateBankAccount.Request.Create.BankAccount.EcheckType? = nil,
            swedishIdentityNumber: String? = nil,
            billingAddress: String? = nil
        ) {
            self.gatewayAccountId = gatewayAccountId
            self.iban = iban
            self.firstName = firstName
            self.lastName = lastName
            self.company = company
            self.email = email
            self.phone = phone
            self.bankName = bankName
            self.accountNumber = accountNumber
            self.routingNumber = routingNumber
            self.bankCode = bankCode
            self.accountType = accountType
            self.accountHolderType = accountHolderType
            self.echeckType = echeckType
            self.swedishIdentityNumber = swedishIdentityNumber
            self.billingAddress = billingAddress
        }
    }
}
