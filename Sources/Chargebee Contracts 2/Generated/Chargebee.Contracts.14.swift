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
    public struct CreateUsingPermanentToken: CreateUsingPermanentToken.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.CreateHeaders,
                _ request: ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Reply.Create
        }
    }
}

extension ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken: HTTP.Interface {}

extension ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/payment_sources/create_using_permanent_token"
        HTTP.Header.record(ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create.self)
    }
}

extension ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken {
    public enum Request {}
}

extension ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request {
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

extension ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var customerId: String
        public var type: ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create.TypeValue
        public var gatewayAccountId: String?
        public var referenceId: String?
        public var issuingCountry: String?
        public var replacePrimaryPaymentSource: Bool?
        public var paymentMethodToken: String?
        public var customerProfileToken: String?
        public var networkTransactionId: String?
        public var mandateId: String?
        public var skipRetrieval: Bool?
        public var additionalInformation: Chargebee.Encoded<JSON>?
        public var card: ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create.Card?
        public var bankAccount: ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create.BankAccount?
        public var billingAddress: ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create.BillingAddress?

        @inline(never)
        public init(
            customerId: String,
            type: ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create.TypeValue,
            gatewayAccountId: String? = nil,
            referenceId: String? = nil,
            issuingCountry: String? = nil,
            replacePrimaryPaymentSource: Bool? = nil,
            paymentMethodToken: String? = nil,
            customerProfileToken: String? = nil,
            networkTransactionId: String? = nil,
            mandateId: String? = nil,
            skipRetrieval: Bool? = nil,
            additionalInformation: Chargebee.Encoded<JSON>? = nil,
            card: ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create.Card? = nil,
            bankAccount: ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create.BankAccount? = nil,
            billingAddress: ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create.BillingAddress? = nil
        ) {
            self.customerId = customerId
            self.type = type
            self.gatewayAccountId = gatewayAccountId
            self.referenceId = referenceId
            self.issuingCountry = issuingCountry
            self.replacePrimaryPaymentSource = replacePrimaryPaymentSource
            self.paymentMethodToken = paymentMethodToken
            self.customerProfileToken = customerProfileToken
            self.networkTransactionId = networkTransactionId
            self.mandateId = mandateId
            self.skipRetrieval = skipRetrieval
            self.additionalInformation = additionalInformation
            self.card = card
            self.bankAccount = bankAccount
            self.billingAddress = billingAddress
        }
    }
}

extension ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken {
    public enum Reply {}
}

extension ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Reply {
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

extension ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.CreateHeaders {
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

extension ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.CreateHeaders {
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

extension ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create.Card.Brand {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create.Card.FundingType {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create.Card {
    public enum Brand: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case visa
        case mastercard
        case americanExpress = "american_express"
        case discover
        case jcb
        case dinersClub = "diners_club"
        case other
        case bancontact
        case cmrFalabella = "cmr_falabella"
        case tarjetaNaranja = "tarjeta_naranja"
        case nativa
        case cencosud
        case cabal
        case argencard
        case elo
        case hipercard
        case carnet
        case rupay
        case maestro
        case dankort
        case cartesBancaires = "cartes_bancaires"
        case mada
    }
}

extension ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create.Card {
    public enum FundingType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case credit
        case debit
        case prepaid
        case notKnown = "not_known"
    }
}

extension ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create.BankAccount.AccountType {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create.BankAccount.AccountHolderType {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create.BankAccount.Scheme {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create.BankAccount.EcheckType {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create.BankAccount {
    public enum AccountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case checking
        case savings
        case businessChecking = "business_checking"
        case current
    }
}

extension ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create.BankAccount {
    public enum AccountHolderType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case individual
        case company
    }
}

extension ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create.BankAccount {
    public enum Scheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ach
        case bacs
        case sepaCore = "sepa_core"
        case autogiro
        case becs
        case becsNz = "becs_nz"
        case pad
    }
}

extension ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create.BankAccount {
    public enum EcheckType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case ppd
        case ccd
    }
}

extension ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case card
        case paypalExpressCheckout = "paypal_express_checkout"
        case amazonPayments = "amazon_payments"
        case directDebit = "direct_debit"
        case generic
        case alipay
        case unionpay
        case applePay = "apple_pay"
        case wechatPay = "wechat_pay"
        case ideal
        case googlePay = "google_pay"
        case sofort
        case bancontact
        case giropay
        case dotpay
        case upi
        case netbankingEmandates = "netbanking_emandates"
        case venmo
        case payTo = "pay_to"
        case fasterPayments = "faster_payments"
        case sepaInstantTransfer = "sepa_instant_transfer"
        case automatedBankTransfer = "automated_bank_transfer"
        case klarnaPayNow = "klarna_pay_now"
        case onlineBankingPoland = "online_banking_poland"
        case payconiqByBancontact = "payconiq_by_bancontact"
        case electronicPaymentStandard = "electronic_payment_standard"
        case kbcPaymentButton = "kbc_payment_button"
        case payByBank = "pay_by_bank"
        case trustly
        case stablecoin
        case kakaoPay = "kakao_pay"
        case naverPay = "naver_pay"
        case revolutPay = "revolut_pay"
        case cashAppPay = "cash_app_pay"
        case twint
        case goPay = "go_pay"
        case grabPay = "grab_pay"
        case payCo = "pay_co"
        case afterPay = "after_pay"
        case swish
        case payme
        case pix
        case klarna
        case alipayHk = "alipay_hk"
        case paypay
        case gcash
        case southKoreanCards = "south_korean_cards"
        case paynow
        case bizum
        case promptpay
        case dana
        case touchNGo = "touch_n_go"
        case tamara
        case qpay
        case ovo
        case momo
        case mercadoPago = "mercado_pago"
        case nequi
        case nupay
        case picpay
        case thaiQr = "thai_qr"
        case blik
        case fpx
        case wero
        case p24
        case affirmPay = "affirm_pay"
        case rakutenPay = "rakuten_pay"
    }
}

extension ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create {
    @Form(keys: .snake)
    public struct Card: Hashable, Sendable, Form.Coded {
        public var last4: String?
        public var iin: String?
        public var expiryMonth: Int32?
        public var expiryYear: Int32?
        public var brand: ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create.Card.Brand?
        public var fundingType: ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create.Card.FundingType?

        public init(
            last4: String? = nil,
            iin: String? = nil,
            expiryMonth: Int32? = nil,
            expiryYear: Int32? = nil,
            brand: ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create.Card.Brand? = nil,
            fundingType: ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create.Card.FundingType? = nil
        ) {
            self.last4 = last4
            self.iin = iin
            self.expiryMonth = expiryMonth
            self.expiryYear = expiryYear
            self.brand = brand
            self.fundingType = fundingType
        }
    }
}

extension ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create {
    @Form(keys: .snake)
    public struct BankAccount: Hashable, Sendable, Form.Coded {
        public var accountType: ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create.BankAccount.AccountType?
        public var accountHolderType: ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create.BankAccount.AccountHolderType?
        public var firstName: String?
        public var lastName: String?
        public var company: String?
        public var scheme: ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create.BankAccount.Scheme?
        public var last4: String?
        public var echeckType: ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create.BankAccount.EcheckType?

        public init(
            accountType: ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create.BankAccount.AccountType? = nil,
            accountHolderType: ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create.BankAccount.AccountHolderType? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            company: String? = nil,
            scheme: ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create.BankAccount.Scheme? = nil,
            last4: String? = nil,
            echeckType: ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create.BankAccount.EcheckType? = nil
        ) {
            self.accountType = accountType
            self.accountHolderType = accountHolderType
            self.firstName = firstName
            self.lastName = lastName
            self.company = company
            self.scheme = scheme
            self.last4 = last4
            self.echeckType = echeckType
        }
    }
}

extension ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create {
    @Form(keys: .snake)
    public struct BillingAddress: Hashable, Sendable, Form.Coded {
        public var firstName: String?
        public var lastName: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var line1: String?
        public var line2: String?
        public var line3: String?
        public var city: String?
        public var stateCode: String?
        public var state: String?
        public var zip: String?
        public var country: String?

        public init(
            firstName: String? = nil,
            lastName: String? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            line1: String? = nil,
            line2: String? = nil,
            line3: String? = nil,
            city: String? = nil,
            stateCode: String? = nil,
            state: String? = nil,
            zip: String? = nil,
            country: String? = nil
        ) {
            self.firstName = firstName
            self.lastName = lastName
            self.email = email
            self.line1 = line1
            self.line2 = line2
            self.line3 = line3
            self.city = city
            self.stateCode = stateCode
            self.state = state
            self.zip = zip
            self.country = country
        }
    }
}
