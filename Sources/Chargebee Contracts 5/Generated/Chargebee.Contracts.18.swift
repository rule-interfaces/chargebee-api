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
    public struct Transactions: Transactions.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ChargebeeContracts5.Exports.Transactions.Request.CreateHeaders,
                _ request: ChargebeeContracts5.Exports.Transactions.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.Transactions.Reply.Create
        }
    }
}

extension ChargebeeContracts5.Exports.Transactions: HTTP.Interface {}

extension ChargebeeContracts5.Exports.Transactions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/exports/transactions"
        HTTP.Header.record(ChargebeeContracts5.Exports.Transactions.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts5.Exports.Transactions.Request.Create.self)
    }
}

extension ChargebeeContracts5.Exports.Transactions {
    public enum Request {}
}

extension ChargebeeContracts5.Exports.Transactions.Request {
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

extension ChargebeeContracts5.Exports.Transactions.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var transaction: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction?

        @inline(never)
        public init(transaction: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction? = nil) {
            self.transaction = transaction
        }
    }
}

extension ChargebeeContracts5.Exports.Transactions {
    public enum Reply {}
}

extension ChargebeeContracts5.Exports.Transactions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var export: Chargebee.Export

        public init(export: Chargebee.Export) {
            self.export = export
        }
    }
}

extension ChargebeeContracts5.Exports.Transactions.Request.CreateHeaders {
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

extension ChargebeeContracts5.Exports.Transactions.Request.CreateHeaders {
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

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.CustomerId.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.CustomerId {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.SubscriptionId.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.SubscriptionId {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.PaymentSourceId.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.PaymentSourceId {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.PaymentMethod.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.PaymentMethod.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.PaymentMethod.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.PaymentMethod.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.PaymentMethod {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case card
        case cash
        case check
        case chargeback
        case bankTransfer = "bank_transfer"
        case amazonPayments = "amazon_payments"
        case paypalExpressCheckout = "paypal_express_checkout"
        case directDebit = "direct_debit"
        case alipay
        case unionpay
        case applePay = "apple_pay"
        case wechatPay = "wechat_pay"
        case achCredit = "ach_credit"
        case sepaCredit = "sepa_credit"
        case ideal
        case googlePay = "google_pay"
        case sofort
        case bancontact
        case giropay
        case dotpay
        case other
        case upi
        case netbankingEmandates = "netbanking_emandates"
        case custom
        case boleto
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
        case pix
        case twint
        case goPay = "go_pay"
        case grabPay = "grab_pay"
        case payCo = "pay_co"
        case afterPay = "after_pay"
        case swish
        case payme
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

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.PaymentMethod {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case card
        case cash
        case check
        case chargeback
        case bankTransfer = "bank_transfer"
        case amazonPayments = "amazon_payments"
        case paypalExpressCheckout = "paypal_express_checkout"
        case directDebit = "direct_debit"
        case alipay
        case unionpay
        case applePay = "apple_pay"
        case wechatPay = "wechat_pay"
        case achCredit = "ach_credit"
        case sepaCredit = "sepa_credit"
        case ideal
        case googlePay = "google_pay"
        case sofort
        case bancontact
        case giropay
        case dotpay
        case other
        case upi
        case netbankingEmandates = "netbanking_emandates"
        case custom
        case boleto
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
        case pix
        case twint
        case goPay = "go_pay"
        case grabPay = "grab_pay"
        case payCo = "pay_co"
        case afterPay = "after_pay"
        case swish
        case payme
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

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.PaymentMethod {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case card
        case cash
        case check
        case chargeback
        case bankTransfer = "bank_transfer"
        case amazonPayments = "amazon_payments"
        case paypalExpressCheckout = "paypal_express_checkout"
        case directDebit = "direct_debit"
        case alipay
        case unionpay
        case applePay = "apple_pay"
        case wechatPay = "wechat_pay"
        case achCredit = "ach_credit"
        case sepaCredit = "sepa_credit"
        case ideal
        case googlePay = "google_pay"
        case sofort
        case bancontact
        case giropay
        case dotpay
        case other
        case upi
        case netbankingEmandates = "netbanking_emandates"
        case custom
        case boleto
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
        case pix
        case twint
        case goPay = "go_pay"
        case grabPay = "grab_pay"
        case payCo = "pay_co"
        case afterPay = "after_pay"
        case swish
        case payme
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

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.PaymentMethod {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case card
        case cash
        case check
        case chargeback
        case bankTransfer = "bank_transfer"
        case amazonPayments = "amazon_payments"
        case paypalExpressCheckout = "paypal_express_checkout"
        case directDebit = "direct_debit"
        case alipay
        case unionpay
        case applePay = "apple_pay"
        case wechatPay = "wechat_pay"
        case achCredit = "ach_credit"
        case sepaCredit = "sepa_credit"
        case ideal
        case googlePay = "google_pay"
        case sofort
        case bancontact
        case giropay
        case dotpay
        case other
        case upi
        case netbankingEmandates = "netbanking_emandates"
        case custom
        case boleto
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
        case pix
        case twint
        case goPay = "go_pay"
        case grabPay = "grab_pay"
        case payCo = "pay_co"
        case afterPay = "after_pay"
        case swish
        case payme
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

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.Gateway.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.Gateway.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.Gateway.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.Gateway.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.Gateway {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chargebee
        case chargebeePayments = "chargebee_payments"
        case adyen
        case stripe
        case wepay
        case braintree
        case authorizeNet = "authorize_net"
        case paypalPro = "paypal_pro"
        case pin
        case eway
        case ewayRapid = "eway_rapid"
        case worldpay
        case balancedPayments = "balanced_payments"
        case beanstream
        case bluepay
        case elavon
        case firstDataGlobal = "first_data_global"
        case hdfc
        case migs
        case nmi
        case ogone
        case paymill
        case paypalPayflowPro = "paypal_payflow_pro"
        case sagePay = "sage_pay"
        case tco
        case wirecard
        case amazonPayments = "amazon_payments"
        case paypalExpressCheckout = "paypal_express_checkout"
        case gocardless
        case orbital
        case monerisUs = "moneris_us"
        case moneris
        case bluesnap
        case cybersource
        case vantiv
        case checkoutCom = "checkout_com"
        case paypal
        case ingenicoDirect = "ingenico_direct"
        case exact
        case mollie
        case quickbooks
        case razorpay
        case globalPayments = "global_payments"
        case bankOfAmerica = "bank_of_america"
        case ecentric
        case metricsGlobal = "metrics_global"
        case windcave
        case payCom = "pay_com"
        case ebanx
        case dlocal
        case nuvei
        case solidgate
        case paystack
        case jpMorgan = "jp_morgan"
        case deutscheBank = "deutsche_bank"
        case ezidebit
        case twikey
        case tempus
        case moyasar
        case payway
        case payu
        case notApplicable = "not_applicable"
    }
}

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.Gateway {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chargebee
        case chargebeePayments = "chargebee_payments"
        case adyen
        case stripe
        case wepay
        case braintree
        case authorizeNet = "authorize_net"
        case paypalPro = "paypal_pro"
        case pin
        case eway
        case ewayRapid = "eway_rapid"
        case worldpay
        case balancedPayments = "balanced_payments"
        case beanstream
        case bluepay
        case elavon
        case firstDataGlobal = "first_data_global"
        case hdfc
        case migs
        case nmi
        case ogone
        case paymill
        case paypalPayflowPro = "paypal_payflow_pro"
        case sagePay = "sage_pay"
        case tco
        case wirecard
        case amazonPayments = "amazon_payments"
        case paypalExpressCheckout = "paypal_express_checkout"
        case gocardless
        case orbital
        case monerisUs = "moneris_us"
        case moneris
        case bluesnap
        case cybersource
        case vantiv
        case checkoutCom = "checkout_com"
        case paypal
        case ingenicoDirect = "ingenico_direct"
        case exact
        case mollie
        case quickbooks
        case razorpay
        case globalPayments = "global_payments"
        case bankOfAmerica = "bank_of_america"
        case ecentric
        case metricsGlobal = "metrics_global"
        case windcave
        case payCom = "pay_com"
        case ebanx
        case dlocal
        case nuvei
        case solidgate
        case paystack
        case jpMorgan = "jp_morgan"
        case deutscheBank = "deutsche_bank"
        case ezidebit
        case twikey
        case tempus
        case moyasar
        case payway
        case payu
        case notApplicable = "not_applicable"
    }
}

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.Gateway {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chargebee
        case chargebeePayments = "chargebee_payments"
        case adyen
        case stripe
        case wepay
        case braintree
        case authorizeNet = "authorize_net"
        case paypalPro = "paypal_pro"
        case pin
        case eway
        case ewayRapid = "eway_rapid"
        case worldpay
        case balancedPayments = "balanced_payments"
        case beanstream
        case bluepay
        case elavon
        case firstDataGlobal = "first_data_global"
        case hdfc
        case migs
        case nmi
        case ogone
        case paymill
        case paypalPayflowPro = "paypal_payflow_pro"
        case sagePay = "sage_pay"
        case tco
        case wirecard
        case amazonPayments = "amazon_payments"
        case paypalExpressCheckout = "paypal_express_checkout"
        case gocardless
        case orbital
        case monerisUs = "moneris_us"
        case moneris
        case bluesnap
        case cybersource
        case vantiv
        case checkoutCom = "checkout_com"
        case paypal
        case ingenicoDirect = "ingenico_direct"
        case exact
        case mollie
        case quickbooks
        case razorpay
        case globalPayments = "global_payments"
        case bankOfAmerica = "bank_of_america"
        case ecentric
        case metricsGlobal = "metrics_global"
        case windcave
        case payCom = "pay_com"
        case ebanx
        case dlocal
        case nuvei
        case solidgate
        case paystack
        case jpMorgan = "jp_morgan"
        case deutscheBank = "deutsche_bank"
        case ezidebit
        case twikey
        case tempus
        case moyasar
        case payway
        case payu
        case notApplicable = "not_applicable"
    }
}

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.Gateway {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chargebee
        case chargebeePayments = "chargebee_payments"
        case adyen
        case stripe
        case wepay
        case braintree
        case authorizeNet = "authorize_net"
        case paypalPro = "paypal_pro"
        case pin
        case eway
        case ewayRapid = "eway_rapid"
        case worldpay
        case balancedPayments = "balanced_payments"
        case beanstream
        case bluepay
        case elavon
        case firstDataGlobal = "first_data_global"
        case hdfc
        case migs
        case nmi
        case ogone
        case paymill
        case paypalPayflowPro = "paypal_payflow_pro"
        case sagePay = "sage_pay"
        case tco
        case wirecard
        case amazonPayments = "amazon_payments"
        case paypalExpressCheckout = "paypal_express_checkout"
        case gocardless
        case orbital
        case monerisUs = "moneris_us"
        case moneris
        case bluesnap
        case cybersource
        case vantiv
        case checkoutCom = "checkout_com"
        case paypal
        case ingenicoDirect = "ingenico_direct"
        case exact
        case mollie
        case quickbooks
        case razorpay
        case globalPayments = "global_payments"
        case bankOfAmerica = "bank_of_america"
        case ecentric
        case metricsGlobal = "metrics_global"
        case windcave
        case payCom = "pay_com"
        case ebanx
        case dlocal
        case nuvei
        case solidgate
        case paystack
        case jpMorgan = "jp_morgan"
        case deutscheBank = "deutsche_bank"
        case ezidebit
        case twikey
        case tempus
        case moyasar
        case payway
        case payu
        case notApplicable = "not_applicable"
    }
}

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.ReferenceNumber.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.ReferenceNumber {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.TypeValue.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.TypeValue.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.TypeValue.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.TypeValue.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.TypeValue {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case authorization
        case payment
        case refund
        case paymentReversal = "payment_reversal"
    }
}

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.TypeValue {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case authorization
        case payment
        case refund
        case paymentReversal = "payment_reversal"
    }
}

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.TypeValue {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case authorization
        case payment
        case refund
        case paymentReversal = "payment_reversal"
    }
}

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.TypeValue {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case authorization
        case payment
        case refund
        case paymentReversal = "payment_reversal"
    }
}

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.Status.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.Status.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.Status.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.Status.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.Status {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inProgress = "in_progress"
        case success
        case voided
        case failure
        case timeout
        case needsAttention = "needs_attention"
        case lateFailure = "late_failure"
    }
}

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.Status {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inProgress = "in_progress"
        case success
        case voided
        case failure
        case timeout
        case needsAttention = "needs_attention"
        case lateFailure = "late_failure"
    }
}

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.Status {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inProgress = "in_progress"
        case success
        case voided
        case failure
        case timeout
        case needsAttention = "needs_attention"
        case lateFailure = "late_failure"
    }
}

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.Status {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inProgress = "in_progress"
        case success
        case voided
        case failure
        case timeout
        case needsAttention = "needs_attention"
        case lateFailure = "late_failure"
    }
}

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction {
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

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction {
    @Form(keys: .snake)
    public struct CustomerId: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var isPresent: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.CustomerId.IsPresent?
        public var `in`: String?
        public var notIn: String?

        public init(
            is: String? = nil,
            isNot: String? = nil,
            startsWith: String? = nil,
            isPresent: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.CustomerId.IsPresent? = nil,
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

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction {
    @Form(keys: .snake)
    public struct SubscriptionId: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var isPresent: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.SubscriptionId.IsPresent?
        public var `in`: String?
        public var notIn: String?

        public init(
            is: String? = nil,
            isNot: String? = nil,
            startsWith: String? = nil,
            isPresent: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.SubscriptionId.IsPresent? = nil,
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

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction {
    @Form(keys: .snake)
    public struct PaymentSourceId: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var isPresent: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.PaymentSourceId.IsPresent?
        public var `in`: String?
        public var notIn: String?

        public init(
            is: String? = nil,
            isNot: String? = nil,
            startsWith: String? = nil,
            isPresent: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.PaymentSourceId.IsPresent? = nil,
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

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction {
    @Form(keys: .snake)
    public struct PaymentMethod: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.PaymentMethod.Is?
        public var isNot: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.PaymentMethod.IsNot?
        public var `in`: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.PaymentMethod.In?
        public var notIn: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.PaymentMethod.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.PaymentMethod.Is? = nil,
            isNot: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.PaymentMethod.IsNot? = nil,
            in: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.PaymentMethod.In? = nil,
            notIn: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.PaymentMethod.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction {
    @Form(keys: .snake)
    public struct Gateway: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.Gateway.Is?
        public var isNot: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.Gateway.IsNot?
        public var `in`: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.Gateway.In?
        public var notIn: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.Gateway.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.Gateway.Is? = nil,
            isNot: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.Gateway.IsNot? = nil,
            in: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.Gateway.In? = nil,
            notIn: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.Gateway.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction {
    @Form(keys: .snake)
    public struct GatewayAccountId: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction {
    @Form(keys: .snake)
    public struct IdAtGateway: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction {
    @Form(keys: .snake)
    public struct ReferenceNumber: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var isPresent: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.ReferenceNumber.IsPresent?

        public init(
            is: String? = nil,
            isNot: String? = nil,
            startsWith: String? = nil,
            isPresent: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.ReferenceNumber.IsPresent? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
            self.isPresent = isPresent
        }
    }
}

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction {
    @Form(keys: .snake)
    public struct TypeValue: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.TypeValue.Is?
        public var isNot: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.TypeValue.IsNot?
        public var `in`: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.TypeValue.In?
        public var notIn: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.TypeValue.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.TypeValue.Is? = nil,
            isNot: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.TypeValue.IsNot? = nil,
            in: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.TypeValue.In? = nil,
            notIn: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.TypeValue.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction {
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

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction {
    @Form(keys: .snake)
    public struct Amount: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction {
    @Form(keys: .snake)
    public struct AmountCapturable: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction {
    @Form(keys: .snake)
    public struct Status: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.Status.Is?
        public var isNot: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.Status.IsNot?
        public var `in`: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.Status.In?
        public var notIn: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.Status.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.Status.Is? = nil,
            isNot: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.Status.IsNot? = nil,
            in: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.Status.In? = nil,
            notIn: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.Status.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction {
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

extension ChargebeeContracts5.Exports.Transactions.Request.Create {
    @Form(keys: .snake)
    public struct Transaction: Hashable, Sendable, Form.Coded {
        public var id: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.Id?
        public var customerId: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.CustomerId?
        public var subscriptionId: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.SubscriptionId?
        public var paymentSourceId: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.PaymentSourceId?
        public var paymentMethod: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.PaymentMethod?
        public var gateway: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.Gateway?
        public var gatewayAccountId: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.GatewayAccountId?
        public var idAtGateway: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.IdAtGateway?
        public var referenceNumber: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.ReferenceNumber?
        public var type: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.TypeValue?
        public var date: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.Date?
        public var amount: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.Amount?
        public var amountCapturable: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.AmountCapturable?
        public var status: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.Status?
        public var updatedAt: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.UpdatedAt?

        @inline(never)
        public init(
            id: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.Id? = nil,
            customerId: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.CustomerId? = nil,
            subscriptionId: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.SubscriptionId? = nil,
            paymentSourceId: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.PaymentSourceId? = nil,
            paymentMethod: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.PaymentMethod? = nil,
            gateway: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.Gateway? = nil,
            gatewayAccountId: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.GatewayAccountId? = nil,
            idAtGateway: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.IdAtGateway? = nil,
            referenceNumber: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.ReferenceNumber? = nil,
            type: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.TypeValue? = nil,
            date: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.Date? = nil,
            amount: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.Amount? = nil,
            amountCapturable: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.AmountCapturable? = nil,
            status: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.Status? = nil,
            updatedAt: ChargebeeContracts5.Exports.Transactions.Request.Create.Transaction.UpdatedAt? = nil
        ) {
            self.id = id
            self.customerId = customerId
            self.subscriptionId = subscriptionId
            self.paymentSourceId = paymentSourceId
            self.paymentMethod = paymentMethod
            self.gateway = gateway
            self.gatewayAccountId = gatewayAccountId
            self.idAtGateway = idAtGateway
            self.referenceNumber = referenceNumber
            self.type = type
            self.date = date
            self.amount = amount
            self.amountCapturable = amountCapturable
            self.status = status
            self.updatedAt = updatedAt
        }
    }
}
