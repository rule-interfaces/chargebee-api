public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Token: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var gateway: Chargebee.Token.Gateway
        public var gatewayAccountId: String
        public var paymentMethodType: Chargebee.Token.PaymentMethodType
        public var status: Chargebee.Token.Status
        public var idAtVault: String
        public var vault: Chargebee.Token.Vault
        public var createdAt: Int64
        public var ipAddress: String?
        public var resourceVersion: Int64?
        public var updatedAt: Int64?
        public var expiredAt: Int64?

        public init(
            id: String,
            gateway: Chargebee.Token.Gateway,
            gatewayAccountId: String,
            paymentMethodType: Chargebee.Token.PaymentMethodType,
            status: Chargebee.Token.Status,
            idAtVault: String,
            vault: Chargebee.Token.Vault,
            createdAt: Int64,
            ipAddress: String? = nil,
            resourceVersion: Int64? = nil,
            updatedAt: Int64? = nil,
            expiredAt: Int64? = nil
        ) {
            self.id = id
            self.gateway = gateway
            self.gatewayAccountId = gatewayAccountId
            self.paymentMethodType = paymentMethodType
            self.status = status
            self.idAtVault = idAtVault
            self.vault = vault
            self.createdAt = createdAt
            self.ipAddress = ipAddress
            self.resourceVersion = resourceVersion
            self.updatedAt = updatedAt
            self.expiredAt = expiredAt
        }
    }
}

extension Chargebee.Token.Gateway {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "chargebee": .chargebee
            case "chargebee_payments": .chargebeePayments
            case "adyen": .adyen
            case "stripe": .stripe
            case "wepay": .wepay
            case "braintree": .braintree
            case "authorize_net": .authorizeNet
            case "paypal_pro": .paypalPro
            case "pin": .pin
            case "eway": .eway
            case "eway_rapid": .ewayRapid
            case "worldpay": .worldpay
            case "balanced_payments": .balancedPayments
            case "beanstream": .beanstream
            case "bluepay": .bluepay
            case "elavon": .elavon
            case "first_data_global": .firstDataGlobal
            case "hdfc": .hdfc
            case "migs": .migs
            case "nmi": .nmi
            case "ogone": .ogone
            case "paymill": .paymill
            case "paypal_payflow_pro": .paypalPayflowPro
            case "sage_pay": .sagePay
            case "tco": .tco
            case "wirecard": .wirecard
            case "amazon_payments": .amazonPayments
            case "paypal_express_checkout": .paypalExpressCheckout
            case "gocardless": .gocardless
            case "orbital": .orbital
            case "moneris_us": .monerisUs
            case "moneris": .moneris
            case "bluesnap": .bluesnap
            case "cybersource": .cybersource
            case "vantiv": .vantiv
            case "checkout_com": .checkoutCom
            case "paypal": .paypal
            case "ingenico_direct": .ingenicoDirect
            case "exact": .exact
            case "mollie": .mollie
            case "quickbooks": .quickbooks
            case "razorpay": .razorpay
            case "global_payments": .globalPayments
            case "bank_of_america": .bankOfAmerica
            case "ecentric": .ecentric
            case "metrics_global": .metricsGlobal
            case "windcave": .windcave
            case "pay_com": .payCom
            case "ebanx": .ebanx
            case "dlocal": .dlocal
            case "nuvei": .nuvei
            case "solidgate": .solidgate
            case "paystack": .paystack
            case "jp_morgan": .jpMorgan
            case "deutsche_bank": .deutscheBank
            case "ezidebit": .ezidebit
            case "twikey": .twikey
            case "tempus": .tempus
            case "moyasar": .moyasar
            case "payway": .payway
            case "payu": .payu
            case "not_applicable": .notApplicable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .chargebee: "chargebee"
        case .chargebeePayments: "chargebee_payments"
        case .adyen: "adyen"
        case .stripe: "stripe"
        case .wepay: "wepay"
        case .braintree: "braintree"
        case .authorizeNet: "authorize_net"
        case .paypalPro: "paypal_pro"
        case .pin: "pin"
        case .eway: "eway"
        case .ewayRapid: "eway_rapid"
        case .worldpay: "worldpay"
        case .balancedPayments: "balanced_payments"
        case .beanstream: "beanstream"
        case .bluepay: "bluepay"
        case .elavon: "elavon"
        case .firstDataGlobal: "first_data_global"
        case .hdfc: "hdfc"
        case .migs: "migs"
        case .nmi: "nmi"
        case .ogone: "ogone"
        case .paymill: "paymill"
        case .paypalPayflowPro: "paypal_payflow_pro"
        case .sagePay: "sage_pay"
        case .tco: "tco"
        case .wirecard: "wirecard"
        case .amazonPayments: "amazon_payments"
        case .paypalExpressCheckout: "paypal_express_checkout"
        case .gocardless: "gocardless"
        case .orbital: "orbital"
        case .monerisUs: "moneris_us"
        case .moneris: "moneris"
        case .bluesnap: "bluesnap"
        case .cybersource: "cybersource"
        case .vantiv: "vantiv"
        case .checkoutCom: "checkout_com"
        case .paypal: "paypal"
        case .ingenicoDirect: "ingenico_direct"
        case .exact: "exact"
        case .mollie: "mollie"
        case .quickbooks: "quickbooks"
        case .razorpay: "razorpay"
        case .globalPayments: "global_payments"
        case .bankOfAmerica: "bank_of_america"
        case .ecentric: "ecentric"
        case .metricsGlobal: "metrics_global"
        case .windcave: "windcave"
        case .payCom: "pay_com"
        case .ebanx: "ebanx"
        case .dlocal: "dlocal"
        case .nuvei: "nuvei"
        case .solidgate: "solidgate"
        case .paystack: "paystack"
        case .jpMorgan: "jp_morgan"
        case .deutscheBank: "deutsche_bank"
        case .ezidebit: "ezidebit"
        case .twikey: "twikey"
        case .tempus: "tempus"
        case .moyasar: "moyasar"
        case .payway: "payway"
        case .payu: "payu"
        case .notApplicable: "not_applicable"
        case .other(let value): value
        }
    }
}

extension Chargebee.Token.PaymentMethodType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "card": .card
            case "paypal_express_checkout": .paypalExpressCheckout
            case "amazon_payments": .amazonPayments
            case "direct_debit": .directDebit
            case "generic": .generic
            case "alipay": .alipay
            case "unionpay": .unionpay
            case "apple_pay": .applePay
            case "wechat_pay": .wechatPay
            case "ideal": .ideal
            case "google_pay": .googlePay
            case "sofort": .sofort
            case "bancontact": .bancontact
            case "giropay": .giropay
            case "dotpay": .dotpay
            case "upi": .upi
            case "netbanking_emandates": .netbankingEmandates
            case "venmo": .venmo
            case "pay_to": .payTo
            case "faster_payments": .fasterPayments
            case "sepa_instant_transfer": .sepaInstantTransfer
            case "automated_bank_transfer": .automatedBankTransfer
            case "klarna_pay_now": .klarnaPayNow
            case "online_banking_poland": .onlineBankingPoland
            case "payconiq_by_bancontact": .payconiqByBancontact
            case "electronic_payment_standard": .electronicPaymentStandard
            case "kbc_payment_button": .kbcPaymentButton
            case "pay_by_bank": .payByBank
            case "trustly": .trustly
            case "stablecoin": .stablecoin
            case "kakao_pay": .kakaoPay
            case "naver_pay": .naverPay
            case "revolut_pay": .revolutPay
            case "cash_app_pay": .cashAppPay
            case "twint": .twint
            case "go_pay": .goPay
            case "grab_pay": .grabPay
            case "pay_co": .payCo
            case "after_pay": .afterPay
            case "swish": .swish
            case "payme": .payme
            case "pix": .pix
            case "klarna": .klarna
            case "alipay_hk": .alipayHk
            case "paypay": .paypay
            case "gcash": .gcash
            case "south_korean_cards": .southKoreanCards
            case "paynow": .paynow
            case "bizum": .bizum
            case "promptpay": .promptpay
            case "dana": .dana
            case "touch_n_go": .touchNGo
            case "tamara": .tamara
            case "qpay": .qpay
            case "ovo": .ovo
            case "momo": .momo
            case "mercado_pago": .mercadoPago
            case "nequi": .nequi
            case "nupay": .nupay
            case "picpay": .picpay
            case "thai_qr": .thaiQr
            case "blik": .blik
            case "fpx": .fpx
            case "wero": .wero
            case "p24": .p24
            case "affirm_pay": .affirmPay
            case "rakuten_pay": .rakutenPay
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .card: "card"
        case .paypalExpressCheckout: "paypal_express_checkout"
        case .amazonPayments: "amazon_payments"
        case .directDebit: "direct_debit"
        case .generic: "generic"
        case .alipay: "alipay"
        case .unionpay: "unionpay"
        case .applePay: "apple_pay"
        case .wechatPay: "wechat_pay"
        case .ideal: "ideal"
        case .googlePay: "google_pay"
        case .sofort: "sofort"
        case .bancontact: "bancontact"
        case .giropay: "giropay"
        case .dotpay: "dotpay"
        case .upi: "upi"
        case .netbankingEmandates: "netbanking_emandates"
        case .venmo: "venmo"
        case .payTo: "pay_to"
        case .fasterPayments: "faster_payments"
        case .sepaInstantTransfer: "sepa_instant_transfer"
        case .automatedBankTransfer: "automated_bank_transfer"
        case .klarnaPayNow: "klarna_pay_now"
        case .onlineBankingPoland: "online_banking_poland"
        case .payconiqByBancontact: "payconiq_by_bancontact"
        case .electronicPaymentStandard: "electronic_payment_standard"
        case .kbcPaymentButton: "kbc_payment_button"
        case .payByBank: "pay_by_bank"
        case .trustly: "trustly"
        case .stablecoin: "stablecoin"
        case .kakaoPay: "kakao_pay"
        case .naverPay: "naver_pay"
        case .revolutPay: "revolut_pay"
        case .cashAppPay: "cash_app_pay"
        case .twint: "twint"
        case .goPay: "go_pay"
        case .grabPay: "grab_pay"
        case .payCo: "pay_co"
        case .afterPay: "after_pay"
        case .swish: "swish"
        case .payme: "payme"
        case .pix: "pix"
        case .klarna: "klarna"
        case .alipayHk: "alipay_hk"
        case .paypay: "paypay"
        case .gcash: "gcash"
        case .southKoreanCards: "south_korean_cards"
        case .paynow: "paynow"
        case .bizum: "bizum"
        case .promptpay: "promptpay"
        case .dana: "dana"
        case .touchNGo: "touch_n_go"
        case .tamara: "tamara"
        case .qpay: "qpay"
        case .ovo: "ovo"
        case .momo: "momo"
        case .mercadoPago: "mercado_pago"
        case .nequi: "nequi"
        case .nupay: "nupay"
        case .picpay: "picpay"
        case .thaiQr: "thai_qr"
        case .blik: "blik"
        case .fpx: "fpx"
        case .wero: "wero"
        case .p24: "p24"
        case .affirmPay: "affirm_pay"
        case .rakutenPay: "rakuten_pay"
        case .other(let value): value
        }
    }
}

extension Chargebee.Token.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "new": .new
            case "expired": .expired
            case "consumed": .consumed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .new: "new"
        case .expired: "expired"
        case .consumed: "consumed"
        case .other(let value): value
        }
    }
}

extension Chargebee.Token.Vault {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "spreedly": .spreedly
            case "gateway": .gateway
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .spreedly: "spreedly"
        case .gateway: "gateway"
        case .other(let value): value
        }
    }
}

extension Chargebee.Token {
    public enum Gateway: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case chargebee
        case chargebeePayments
        case adyen
        case stripe
        case wepay
        case braintree
        case authorizeNet
        case paypalPro
        case pin
        case eway
        case ewayRapid
        case worldpay
        case balancedPayments
        case beanstream
        case bluepay
        case elavon
        case firstDataGlobal
        case hdfc
        case migs
        case nmi
        case ogone
        case paymill
        case paypalPayflowPro
        case sagePay
        case tco
        case wirecard
        case amazonPayments
        case paypalExpressCheckout
        case gocardless
        case orbital
        case monerisUs
        case moneris
        case bluesnap
        case cybersource
        case vantiv
        case checkoutCom
        case paypal
        case ingenicoDirect
        case exact
        case mollie
        case quickbooks
        case razorpay
        case globalPayments
        case bankOfAmerica
        case ecentric
        case metricsGlobal
        case windcave
        case payCom
        case ebanx
        case dlocal
        case nuvei
        case solidgate
        case paystack
        case jpMorgan
        case deutscheBank
        case ezidebit
        case twikey
        case tempus
        case moyasar
        case payway
        case payu
        case notApplicable
        case other(String)
    }
}

extension Chargebee.Token {
    public enum PaymentMethodType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case card
        case paypalExpressCheckout
        case amazonPayments
        case directDebit
        case generic
        case alipay
        case unionpay
        case applePay
        case wechatPay
        case ideal
        case googlePay
        case sofort
        case bancontact
        case giropay
        case dotpay
        case upi
        case netbankingEmandates
        case venmo
        case payTo
        case fasterPayments
        case sepaInstantTransfer
        case automatedBankTransfer
        case klarnaPayNow
        case onlineBankingPoland
        case payconiqByBancontact
        case electronicPaymentStandard
        case kbcPaymentButton
        case payByBank
        case trustly
        case stablecoin
        case kakaoPay
        case naverPay
        case revolutPay
        case cashAppPay
        case twint
        case goPay
        case grabPay
        case payCo
        case afterPay
        case swish
        case payme
        case pix
        case klarna
        case alipayHk
        case paypay
        case gcash
        case southKoreanCards
        case paynow
        case bizum
        case promptpay
        case dana
        case touchNGo
        case tamara
        case qpay
        case ovo
        case momo
        case mercadoPago
        case nequi
        case nupay
        case picpay
        case thaiQr
        case blik
        case fpx
        case wero
        case p24
        case affirmPay
        case rakutenPay
        case other(String)
    }
}

extension Chargebee.Token {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case new
        case expired
        case consumed
        case other(String)
    }
}

extension Chargebee.Token {
    public enum Vault: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case spreedly
        case gateway
        case other(String)
    }
}
