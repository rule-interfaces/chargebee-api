public import Chargebee_Types_1
public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentSource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var createdAt: Int64
        public var customerId: String
        public var type: Chargebee.PaymentSource.TypeValue
        public var referenceId: String
        public var status: Chargebee.PaymentSource.Status
        public var gateway: Chargebee.PaymentSource.Gateway
        public var deleted: Bool
        public var resourceVersion: Int64?
        public var updatedAt: Int64?
        public var gatewayAccountId: String?
        public var ipAddress: String?
        public var issuingCountry: String?
        public var vaultToken: JSON?
        public var businessEntityId: String?
        public var card: Chargebee.PaymentSource.Card?
        public var bankAccount: Chargebee.PaymentSource.BankAccount?
        public var boleto: Chargebee.PaymentSource.Boleto?
        public var billingAddress: Chargebee.PaymentSource.BillingAddress?
        public var amazonPayment: Chargebee.PaymentSource.AmazonPayment?
        public var upi: Chargebee.PaymentSource.Upi?
        public var paypal: Chargebee.PaymentSource.Paypal?
        public var venmo: Chargebee.PaymentSource.Venmo?
        public var klarnaPayNow: Chargebee.PaymentSource.KlarnaPayNow?
        public var mandates: [Chargebee.PaymentSource.Mandates]?
        public var networkTransactionReference: Chargebee.PaymentSource.NetworkTransactionReference?

        @inline(never)
        public init(
            id: String,
            createdAt: Int64,
            customerId: String,
            type: Chargebee.PaymentSource.TypeValue,
            referenceId: String,
            status: Chargebee.PaymentSource.Status,
            gateway: Chargebee.PaymentSource.Gateway,
            deleted: Bool,
            resourceVersion: Int64? = nil,
            updatedAt: Int64? = nil,
            gatewayAccountId: String? = nil,
            ipAddress: String? = nil,
            issuingCountry: String? = nil,
            vaultToken: JSON? = nil,
            businessEntityId: String? = nil,
            card: Chargebee.PaymentSource.Card? = nil,
            bankAccount: Chargebee.PaymentSource.BankAccount? = nil,
            boleto: Chargebee.PaymentSource.Boleto? = nil,
            billingAddress: Chargebee.PaymentSource.BillingAddress? = nil,
            amazonPayment: Chargebee.PaymentSource.AmazonPayment? = nil,
            upi: Chargebee.PaymentSource.Upi? = nil,
            paypal: Chargebee.PaymentSource.Paypal? = nil,
            venmo: Chargebee.PaymentSource.Venmo? = nil,
            klarnaPayNow: Chargebee.PaymentSource.KlarnaPayNow? = nil,
            mandates: [Chargebee.PaymentSource.Mandates]? = nil,
            networkTransactionReference: Chargebee.PaymentSource.NetworkTransactionReference? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.customerId = customerId
            self.type = type
            self.referenceId = referenceId
            self.status = status
            self.gateway = gateway
            self.deleted = deleted
            self.resourceVersion = resourceVersion
            self.updatedAt = updatedAt
            self.gatewayAccountId = gatewayAccountId
            self.ipAddress = ipAddress
            self.issuingCountry = issuingCountry
            self.vaultToken = vaultToken
            self.businessEntityId = businessEntityId
            self.card = card
            self.bankAccount = bankAccount
            self.boleto = boleto
            self.billingAddress = billingAddress
            self.amazonPayment = amazonPayment
            self.upi = upi
            self.paypal = paypal
            self.venmo = venmo
            self.klarnaPayNow = klarnaPayNow
            self.mandates = mandates
            self.networkTransactionReference = networkTransactionReference
        }
    }
}

extension Chargebee.PaymentSource.TypeValue {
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

extension Chargebee.PaymentSource.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "valid": .valid
            case "expiring": .expiring
            case "expired": .expired
            case "invalid": .invalid
            case "pending_verification": .pendingVerification
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .valid: "valid"
        case .expiring: "expiring"
        case .expired: "expired"
        case .invalid: "invalid"
        case .pendingVerification: "pending_verification"
        case .other(let value): value
        }
    }
}

extension Chargebee.PaymentSource.Gateway {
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

extension Chargebee.PaymentSource.Card.Brand {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "visa": .visa
            case "mastercard": .mastercard
            case "american_express": .americanExpress
            case "discover": .discover
            case "jcb": .jcb
            case "diners_club": .dinersClub
            case "other": .other
            case "bancontact": .bancontact
            case "cmr_falabella": .cmrFalabella
            case "tarjeta_naranja": .tarjetaNaranja
            case "nativa": .nativa
            case "cencosud": .cencosud
            case "cabal": .cabal
            case "argencard": .argencard
            case "elo": .elo
            case "hipercard": .hipercard
            case "carnet": .carnet
            case "rupay": .rupay
            case "maestro": .maestro
            case "dankort": .dankort
            case "cartes_bancaires": .cartesBancaires
            case "mada": .mada
            case "not_applicable": .notApplicable
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .visa: "visa"
        case .mastercard: "mastercard"
        case .americanExpress: "american_express"
        case .discover: "discover"
        case .jcb: "jcb"
        case .dinersClub: "diners_club"
        case .other: "other"
        case .bancontact: "bancontact"
        case .cmrFalabella: "cmr_falabella"
        case .tarjetaNaranja: "tarjeta_naranja"
        case .nativa: "nativa"
        case .cencosud: "cencosud"
        case .cabal: "cabal"
        case .argencard: "argencard"
        case .elo: "elo"
        case .hipercard: "hipercard"
        case .carnet: "carnet"
        case .rupay: "rupay"
        case .maestro: "maestro"
        case .dankort: "dankort"
        case .cartesBancaires: "cartes_bancaires"
        case .mada: "mada"
        case .notApplicable: "not_applicable"
        case .otherValue(let value): value
        }
    }
}

extension Chargebee.PaymentSource.Card.FundingType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "credit": .credit
            case "debit": .debit
            case "prepaid": .prepaid
            case "not_known": .notKnown
            case "not_applicable": .notApplicable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .credit: "credit"
        case .debit: "debit"
        case .prepaid: "prepaid"
        case .notKnown: "not_known"
        case .notApplicable: "not_applicable"
        case .other(let value): value
        }
    }
}

extension Chargebee.PaymentSource.Card {
    public enum Brand: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case visa
        case mastercard
        case americanExpress
        case discover
        case jcb
        case dinersClub
        case other
        case bancontact
        case cmrFalabella
        case tarjetaNaranja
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
        case cartesBancaires
        case mada
        case notApplicable
        case otherValue(String)
    }
}

extension Chargebee.PaymentSource.Card {
    public enum FundingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case debit
        case prepaid
        case notKnown
        case notApplicable
        case other(String)
    }
}

extension Chargebee.PaymentSource.BankAccount.DirectDebitScheme {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ach": .ach
            case "bacs": .bacs
            case "sepa_core": .sepaCore
            case "autogiro": .autogiro
            case "becs": .becs
            case "becs_nz": .becsNz
            case "pad": .pad
            case "not_applicable": .notApplicable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ach: "ach"
        case .bacs: "bacs"
        case .sepaCore: "sepa_core"
        case .autogiro: "autogiro"
        case .becs: "becs"
        case .becsNz: "becs_nz"
        case .pad: "pad"
        case .notApplicable: "not_applicable"
        case .other(let value): value
        }
    }
}

extension Chargebee.PaymentSource.BankAccount.AccountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "checking": .checking
            case "savings": .savings
            case "business_checking": .businessChecking
            case "current": .current
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .checking: "checking"
        case .savings: "savings"
        case .businessChecking: "business_checking"
        case .current: "current"
        case .other(let value): value
        }
    }
}

extension Chargebee.PaymentSource.BankAccount.EcheckType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "web": .web
            case "ppd": .ppd
            case "ccd": .ccd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .web: "web"
        case .ppd: "ppd"
        case .ccd: "ccd"
        case .other(let value): value
        }
    }
}

extension Chargebee.PaymentSource.BankAccount.AccountHolderType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "individual": .individual
            case "company": .company
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .individual: "individual"
        case .company: "company"
        case .other(let value): value
        }
    }
}

extension Chargebee.PaymentSource.BankAccount {
    public enum DirectDebitScheme: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ach
        case bacs
        case sepaCore
        case autogiro
        case becs
        case becsNz
        case pad
        case notApplicable
        case other(String)
    }
}

extension Chargebee.PaymentSource.BankAccount {
    public enum AccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case checking
        case savings
        case businessChecking
        case current
        case other(String)
    }
}

extension Chargebee.PaymentSource.BankAccount {
    public enum EcheckType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case web
        case ppd
        case ccd
        case other(String)
    }
}

extension Chargebee.PaymentSource.BankAccount {
    public enum AccountHolderType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case individual
        case company
        case other(String)
    }
}

extension Chargebee.PaymentSource.BillingAddress.ValidationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "not_validated": .notValidated
            case "valid": .valid
            case "partially_valid": .partiallyValid
            case "invalid": .invalid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notValidated: "not_validated"
        case .valid: "valid"
        case .partiallyValid: "partially_valid"
        case .invalid: "invalid"
        case .other(let value): value
        }
    }
}

extension Chargebee.PaymentSource.BillingAddress {
    public enum ValidationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notValidated
        case valid
        case partiallyValid
        case invalid
        case other(String)
    }
}

extension Chargebee.PaymentSource {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Chargebee.PaymentSource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case valid
        case expiring
        case expired
        case invalid
        case pendingVerification
        case other(String)
    }
}

extension Chargebee.PaymentSource {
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

extension Chargebee.PaymentSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Card: Hashable, Sendable, JSON.Coded {
        public var iin: String
        public var last4: String
        public var brand: Chargebee.PaymentSource.Card.Brand
        public var fundingType: Chargebee.PaymentSource.Card.FundingType
        public var expiryMonth: Int32
        public var expiryYear: Int32
        public var firstName: String?
        public var lastName: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var billingAddr1: String?
        public var billingAddr2: String?
        public var billingCity: String?
        public var billingStateCode: String?
        public var billingState: String?
        public var billingCountry: String?
        public var billingZip: String?
        public var maskedNumber: String?

        public init(
            iin: String,
            last4: String,
            brand: Chargebee.PaymentSource.Card.Brand,
            fundingType: Chargebee.PaymentSource.Card.FundingType,
            expiryMonth: Int32,
            expiryYear: Int32,
            firstName: String? = nil,
            lastName: String? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            billingAddr1: String? = nil,
            billingAddr2: String? = nil,
            billingCity: String? = nil,
            billingStateCode: String? = nil,
            billingState: String? = nil,
            billingCountry: String? = nil,
            billingZip: String? = nil,
            maskedNumber: String? = nil
        ) {
            self.iin = iin
            self.last4 = last4
            self.brand = brand
            self.fundingType = fundingType
            self.expiryMonth = expiryMonth
            self.expiryYear = expiryYear
            self.firstName = firstName
            self.lastName = lastName
            self.email = email
            self.billingAddr1 = billingAddr1
            self.billingAddr2 = billingAddr2
            self.billingCity = billingCity
            self.billingStateCode = billingStateCode
            self.billingState = billingState
            self.billingCountry = billingCountry
            self.billingZip = billingZip
            self.maskedNumber = maskedNumber
        }
    }
}

extension Chargebee.PaymentSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankAccount: Hashable, Sendable, JSON.Coded {
        public var last4: String
        public var nameOnAccount: String?
        public var firstName: String?
        public var lastName: String?
        public var directDebitScheme: Chargebee.PaymentSource.BankAccount.DirectDebitScheme?
        public var bankName: String?
        public var mandateId: String?
        public var accountType: Chargebee.PaymentSource.BankAccount.AccountType?
        public var echeckType: Chargebee.PaymentSource.BankAccount.EcheckType?
        public var accountHolderType: Chargebee.PaymentSource.BankAccount.AccountHolderType?
        public var email: Coder::Coder.Text<Email::Email.Address>?

        public init(
            last4: String,
            nameOnAccount: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            directDebitScheme: Chargebee.PaymentSource.BankAccount.DirectDebitScheme? = nil,
            bankName: String? = nil,
            mandateId: String? = nil,
            accountType: Chargebee.PaymentSource.BankAccount.AccountType? = nil,
            echeckType: Chargebee.PaymentSource.BankAccount.EcheckType? = nil,
            accountHolderType: Chargebee.PaymentSource.BankAccount.AccountHolderType? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil
        ) {
            self.last4 = last4
            self.nameOnAccount = nameOnAccount
            self.firstName = firstName
            self.lastName = lastName
            self.directDebitScheme = directDebitScheme
            self.bankName = bankName
            self.mandateId = mandateId
            self.accountType = accountType
            self.echeckType = echeckType
            self.accountHolderType = accountHolderType
            self.email = email
        }
    }
}

extension Chargebee.PaymentSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Boleto: Hashable, Sendable, JSON.Coded {
        public var last4: String
        public var firstName: String?
        public var lastName: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?

        public init(last4: String, firstName: String? = nil, lastName: String? = nil, email: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.last4 = last4
            self.firstName = firstName
            self.lastName = lastName
            self.email = email
        }
    }
}

extension Chargebee.PaymentSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingAddress: Hashable, Sendable, JSON.Coded {
        public var firstName: String?
        public var lastName: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var company: String?
        public var phone: String?
        public var line1: String?
        public var line2: String?
        public var line3: String?
        public var city: String?
        public var stateCode: String?
        public var state: String?
        public var country: String?
        public var zip: String?
        public var validationStatus: Chargebee.PaymentSource.BillingAddress.ValidationStatus?

        public init(
            firstName: String? = nil,
            lastName: String? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            company: String? = nil,
            phone: String? = nil,
            line1: String? = nil,
            line2: String? = nil,
            line3: String? = nil,
            city: String? = nil,
            stateCode: String? = nil,
            state: String? = nil,
            country: String? = nil,
            zip: String? = nil,
            validationStatus: Chargebee.PaymentSource.BillingAddress.ValidationStatus? = nil
        ) {
            self.firstName = firstName
            self.lastName = lastName
            self.email = email
            self.company = company
            self.phone = phone
            self.line1 = line1
            self.line2 = line2
            self.line3 = line3
            self.city = city
            self.stateCode = stateCode
            self.state = state
            self.country = country
            self.zip = zip
            self.validationStatus = validationStatus
        }
    }
}

extension Chargebee.PaymentSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AmazonPayment: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var agreementId: String?

        public init(email: Coder::Coder.Text<Email::Email.Address>? = nil, agreementId: String? = nil) {
            self.email = email
            self.agreementId = agreementId
        }
    }
}

extension Chargebee.PaymentSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upi: Hashable, Sendable, JSON.Coded {
        public var vpa: String?

        public init(vpa: String? = nil) {
            self.vpa = vpa
        }
    }
}

extension Chargebee.PaymentSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Paypal: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var agreementId: String?

        public init(email: Coder::Coder.Text<Email::Email.Address>? = nil, agreementId: String? = nil) {
            self.email = email
            self.agreementId = agreementId
        }
    }
}

extension Chargebee.PaymentSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Venmo: Hashable, Sendable, JSON.Coded {
        public var userName: String?

        public init(userName: String? = nil) {
            self.userName = userName
        }
    }
}

extension Chargebee.PaymentSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KlarnaPayNow: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>?

        public init(email: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.email = email
        }
    }
}

extension Chargebee.PaymentSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mandates: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var subscriptionId: String
        public var createdAt: Int64

        public init(id: String, subscriptionId: String, createdAt: Int64) {
            self.id = id
            self.subscriptionId = subscriptionId
            self.createdAt = createdAt
        }
    }
}

extension Chargebee.PaymentSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkTransactionReference: Hashable, Sendable, JSON.Coded {
        public var originalNetworkTransactionId: String?
        public var originalMastercardTransactionLinkId: String?

        public init(originalNetworkTransactionId: String? = nil, originalMastercardTransactionLinkId: String? = nil) {
            self.originalNetworkTransactionId = originalNetworkTransactionId
            self.originalMastercardTransactionLinkId = originalMastercardTransactionLinkId
        }
    }
}
