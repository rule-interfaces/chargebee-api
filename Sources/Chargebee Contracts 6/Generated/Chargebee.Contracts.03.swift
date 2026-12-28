public import Chargebee_Types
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

extension ChargebeeContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PaymentIntents: PaymentIntents.Interface, Sendable {
        public protocol Interface {
            func get(paymentIntentId: String, _ headers: ChargebeeContracts6.PaymentIntents.Request.GetHeaders) async throws(Chargebee.Failure) -> ChargebeeContracts6.PaymentIntents.Reply.Get
            func update(
                paymentIntentId: String,
                _ headers: ChargebeeContracts6.PaymentIntents.Request.UpdateHeaders,
                _ request: ChargebeeContracts6.PaymentIntents.Request.Update
            ) async throws(Chargebee.Failure) -> ChargebeeContracts6.PaymentIntents.Reply.Update
            func create(
                _ headers: ChargebeeContracts6.PaymentIntents.Request.CreateHeaders,
                _ request: ChargebeeContracts6.PaymentIntents.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts6.PaymentIntents.Reply.Create
        }
    }
}

extension ChargebeeContracts6.PaymentIntents: HTTP.Interface {}

extension ChargebeeContracts6.PaymentIntents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/payment_intents"
        \.paymentIntentId
        HTTP.Header.record(ChargebeeContracts6.PaymentIntents.Request.GetHeaders.self)
    }
}

extension ChargebeeContracts6.PaymentIntents.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/payment_intents"
        \.paymentIntentId
        HTTP.Header.record(ChargebeeContracts6.PaymentIntents.Request.UpdateHeaders.self)
        HTTP.Body.form(ChargebeeContracts6.PaymentIntents.Request.Update.self)
    }
}

extension ChargebeeContracts6.PaymentIntents.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/payment_intents"
        HTTP.Header.record(ChargebeeContracts6.PaymentIntents.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts6.PaymentIntents.Request.Create.self)
    }
}

extension ChargebeeContracts6.PaymentIntents {
    public enum Request {}
}

extension ChargebeeContracts6.PaymentIntents.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var chargebeeRequestOriginDevice: String?
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginIp: String?
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts6.PaymentIntents.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts6.PaymentIntents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var currencyCode: String?
        public var gatewayAccountId: String?
        public var paymentMethodType: ChargebeeContracts6.PaymentIntents.Request.Update.PaymentMethodType?
        public var successUrl: String?
        public var failureUrl: String?
        public var paymentMethodOptions: Chargebee.Encoded<JSON>?

        public init(
            amount: Int64? = nil,
            currencyCode: String? = nil,
            gatewayAccountId: String? = nil,
            paymentMethodType: ChargebeeContracts6.PaymentIntents.Request.Update.PaymentMethodType? = nil,
            successUrl: String? = nil,
            failureUrl: String? = nil,
            paymentMethodOptions: Chargebee.Encoded<JSON>? = nil
        ) {
            self.amount = amount
            self.currencyCode = currencyCode
            self.gatewayAccountId = gatewayAccountId
            self.paymentMethodType = paymentMethodType
            self.successUrl = successUrl
            self.failureUrl = failureUrl
            self.paymentMethodOptions = paymentMethodOptions
        }
    }
}

extension ChargebeeContracts6.PaymentIntents.Request {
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

extension ChargebeeContracts6.PaymentIntents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var currencyCode: String
        public var businessEntityId: String?
        public var brandId: String?
        public var customerId: String?
        public var gatewayAccountId: String?
        public var referenceId: String?
        public var deferPaymentMethodType: Bool?
        public var paymentMethodType: ChargebeeContracts6.PaymentIntents.Request.Create.PaymentMethodType?
        public var successUrl: String?
        public var failureUrl: String?
        public var paymentMethodOptions: Chargebee.Encoded<JSON>?

        public init(
            amount: Int64,
            currencyCode: String,
            businessEntityId: String? = nil,
            brandId: String? = nil,
            customerId: String? = nil,
            gatewayAccountId: String? = nil,
            referenceId: String? = nil,
            deferPaymentMethodType: Bool? = nil,
            paymentMethodType: ChargebeeContracts6.PaymentIntents.Request.Create.PaymentMethodType? = nil,
            successUrl: String? = nil,
            failureUrl: String? = nil,
            paymentMethodOptions: Chargebee.Encoded<JSON>? = nil
        ) {
            self.amount = amount
            self.currencyCode = currencyCode
            self.businessEntityId = businessEntityId
            self.brandId = brandId
            self.customerId = customerId
            self.gatewayAccountId = gatewayAccountId
            self.referenceId = referenceId
            self.deferPaymentMethodType = deferPaymentMethodType
            self.paymentMethodType = paymentMethodType
            self.successUrl = successUrl
            self.failureUrl = failureUrl
            self.paymentMethodOptions = paymentMethodOptions
        }
    }
}

extension ChargebeeContracts6.PaymentIntents {
    public enum Reply {}
}

extension ChargebeeContracts6.PaymentIntents.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var paymentIntent: Chargebee.PaymentIntent

        @inline(never)
        public init(paymentIntent: Chargebee.PaymentIntent) {
            self.paymentIntent = paymentIntent
        }
    }
}

extension ChargebeeContracts6.PaymentIntents.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var paymentIntent: Chargebee.PaymentIntent

        @inline(never)
        public init(paymentIntent: Chargebee.PaymentIntent) {
            self.paymentIntent = paymentIntent
        }
    }
}

extension ChargebeeContracts6.PaymentIntents.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var paymentIntent: Chargebee.PaymentIntent

        @inline(never)
        public init(paymentIntent: Chargebee.PaymentIntent) {
            self.paymentIntent = paymentIntent
        }
    }
}

extension ChargebeeContracts6.PaymentIntents.Request.GetHeaders {
    public static var names: [String] {
        ["chargebee-request-origin-device", "chargebee-request-origin-user", "chargebee-request-origin-user-encoded", "chargebee-request-origin-ip", "chargebee-business-entity-id"]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            chargebeeRequestOriginDevice: values.chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: values.chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: values.chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: values.chargebeeRequestOriginIp,
            chargebeeBusinessEntityId: values.chargebeeBusinessEntityId
        )
    }

    public var values: Values {
        .init(
            chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: chargebeeRequestOriginIp,
            chargebeeBusinessEntityId: chargebeeBusinessEntityId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ChargebeeContracts6.PaymentIntents.Request.GetHeaders {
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
        @Named("chargebee-business-entity-id")
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts6.PaymentIntents.Request.UpdateHeaders {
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

extension ChargebeeContracts6.PaymentIntents.Request.UpdateHeaders {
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

extension ChargebeeContracts6.PaymentIntents.Request.Update.PaymentMethodType {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.PaymentIntents.Request.Update {
    public enum PaymentMethodType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case card
        case ideal
        case sofort
        case bancontact
        case googlePay = "google_pay"
        case dotpay
        case giropay
        case applePay = "apple_pay"
        case upi
        case netbankingEmandates = "netbanking_emandates"
        case paypalExpressCheckout = "paypal_express_checkout"
        case directDebit = "direct_debit"
        case boleto
        case venmo
        case amazonPayments = "amazon_payments"
        case payTo = "pay_to"
        case fasterPayments = "faster_payments"
        case sepaInstantTransfer = "sepa_instant_transfer"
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
        case wechatPay = "wechat_pay"
        case alipay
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

extension ChargebeeContracts6.PaymentIntents.Request.CreateHeaders {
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

extension ChargebeeContracts6.PaymentIntents.Request.CreateHeaders {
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

extension ChargebeeContracts6.PaymentIntents.Request.Create.PaymentMethodType {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.PaymentIntents.Request.Create {
    public enum PaymentMethodType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case card
        case ideal
        case sofort
        case bancontact
        case googlePay = "google_pay"
        case dotpay
        case giropay
        case applePay = "apple_pay"
        case upi
        case netbankingEmandates = "netbanking_emandates"
        case paypalExpressCheckout = "paypal_express_checkout"
        case directDebit = "direct_debit"
        case boleto
        case venmo
        case amazonPayments = "amazon_payments"
        case payTo = "pay_to"
        case fasterPayments = "faster_payments"
        case sepaInstantTransfer = "sepa_instant_transfer"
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
        case wechatPay = "wechat_pay"
        case alipay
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
