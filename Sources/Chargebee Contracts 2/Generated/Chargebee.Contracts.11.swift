public import Chargebee_Types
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

extension ChargebeeContracts2.Tokens {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CreateUsingTempToken: CreateUsingTempToken.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ChargebeeContracts2.Tokens.CreateUsingTempToken.Request.CreateHeaders,
                _ request: ChargebeeContracts2.Tokens.CreateUsingTempToken.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Tokens.CreateUsingTempToken.Reply.Create
        }
    }
}

extension ChargebeeContracts2.Tokens.CreateUsingTempToken: HTTP.Interface {}

extension ChargebeeContracts2.Tokens.CreateUsingTempToken.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/tokens/create_using_temp_token"
        HTTP.Header.record(ChargebeeContracts2.Tokens.CreateUsingTempToken.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts2.Tokens.CreateUsingTempToken.Request.Create.self)
    }
}

extension ChargebeeContracts2.Tokens.CreateUsingTempToken {
    public enum Request {}
}

extension ChargebeeContracts2.Tokens.CreateUsingTempToken.Request {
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

extension ChargebeeContracts2.Tokens.CreateUsingTempToken.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var paymentMethodType: ChargebeeContracts2.Tokens.CreateUsingTempToken.Request.Create.PaymentMethodType
        public var idAtVault: String
        public var gatewayAccountId: String?
        public var gwObjType: String?
        public var currencyCode: String?
        public var additionalInformation: Chargebee.Encoded<JSON>?
        public var browserDetails: Chargebee.Encoded<JSON>?
        public var tokenAdditionalDetail: ChargebeeContracts2.Tokens.CreateUsingTempToken.Request.Create.TokenAdditionalDetail?
        public var tokenBillingAddress: ChargebeeContracts2.Tokens.CreateUsingTempToken.Request.Create.TokenBillingAddress?

        public init(
            paymentMethodType: ChargebeeContracts2.Tokens.CreateUsingTempToken.Request.Create.PaymentMethodType,
            idAtVault: String,
            gatewayAccountId: String? = nil,
            gwObjType: String? = nil,
            currencyCode: String? = nil,
            additionalInformation: Chargebee.Encoded<JSON>? = nil,
            browserDetails: Chargebee.Encoded<JSON>? = nil,
            tokenAdditionalDetail: ChargebeeContracts2.Tokens.CreateUsingTempToken.Request.Create.TokenAdditionalDetail? = nil,
            tokenBillingAddress: ChargebeeContracts2.Tokens.CreateUsingTempToken.Request.Create.TokenBillingAddress? = nil
        ) {
            self.paymentMethodType = paymentMethodType
            self.idAtVault = idAtVault
            self.gatewayAccountId = gatewayAccountId
            self.gwObjType = gwObjType
            self.currencyCode = currencyCode
            self.additionalInformation = additionalInformation
            self.browserDetails = browserDetails
            self.tokenAdditionalDetail = tokenAdditionalDetail
            self.tokenBillingAddress = tokenBillingAddress
        }
    }
}

extension ChargebeeContracts2.Tokens.CreateUsingTempToken {
    public enum Reply {}
}

extension ChargebeeContracts2.Tokens.CreateUsingTempToken.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var token: Chargebee.Token

        public init(token: Chargebee.Token) {
            self.token = token
        }
    }
}

extension ChargebeeContracts2.Tokens.CreateUsingTempToken.Request.CreateHeaders {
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

extension ChargebeeContracts2.Tokens.CreateUsingTempToken.Request.CreateHeaders {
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

extension ChargebeeContracts2.Tokens.CreateUsingTempToken.Request.Create.PaymentMethodType {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Tokens.CreateUsingTempToken.Request.Create {
    public enum PaymentMethodType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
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

extension ChargebeeContracts2.Tokens.CreateUsingTempToken.Request.Create {
    @Form(keys: .snake)
    public struct TokenAdditionalDetail: Hashable, Sendable, Form.Coded {
        public var firstName: String?
        public var lastName: String?
        public var expiryMonth: Int32?
        public var expiryYear: Int32?

        public init(firstName: String? = nil, lastName: String? = nil, expiryMonth: Int32? = nil, expiryYear: Int32? = nil) {
            self.firstName = firstName
            self.lastName = lastName
            self.expiryMonth = expiryMonth
            self.expiryYear = expiryYear
        }
    }
}

extension ChargebeeContracts2.Tokens.CreateUsingTempToken.Request.Create {
    @Form(keys: .snake)
    public struct TokenBillingAddress: Hashable, Sendable, Form.Coded {
        public var line1: String?
        public var line2: String?
        public var city: String?
        public var state: String?
        public var stateCode: String?
        public var countryCode: String?
        public var zip: String?

        public init(line1: String? = nil, line2: String? = nil, city: String? = nil, state: String? = nil, stateCode: String? = nil, countryCode: String? = nil, zip: String? = nil) {
            self.line1 = line1
            self.line2 = line2
            self.city = city
            self.state = state
            self.stateCode = stateCode
            self.countryCode = countryCode
            self.zip = zip
        }
    }
}
