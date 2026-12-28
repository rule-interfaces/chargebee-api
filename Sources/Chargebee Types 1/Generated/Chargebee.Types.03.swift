public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Card: Hashable, Sendable, JSON.Coded {
        public var paymentSourceId: String
        public var status: Chargebee.Card.Status
        public var gateway: Chargebee.Card.Gateway
        public var iin: String
        public var last4: String
        public var fundingType: Chargebee.Card.FundingType
        public var expiryMonth: Int32
        public var expiryYear: Int32
        public var createdAt: Int64
        public var customerId: String
        public var gatewayAccountId: String?
        public var refTxId: String?
        public var firstName: String?
        public var lastName: String?
        public var cardType: Chargebee.Card.CardType?
        public var issuingCountry: String?
        public var billingAddr1: String?
        public var billingAddr2: String?
        public var billingCity: String?
        public var billingStateCode: String?
        public var billingState: String?
        public var billingCountry: String?
        public var billingZip: String?
        public var resourceVersion: Int64?
        public var updatedAt: Int64?
        public var ipAddress: String?
        public var poweredBy: Chargebee.Card.PoweredBy?
        public var maskedNumber: String?

        public init(
            paymentSourceId: String,
            status: Chargebee.Card.Status,
            gateway: Chargebee.Card.Gateway,
            iin: String,
            last4: String,
            fundingType: Chargebee.Card.FundingType,
            expiryMonth: Int32,
            expiryYear: Int32,
            createdAt: Int64,
            customerId: String,
            gatewayAccountId: String? = nil,
            refTxId: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            cardType: Chargebee.Card.CardType? = nil,
            issuingCountry: String? = nil,
            billingAddr1: String? = nil,
            billingAddr2: String? = nil,
            billingCity: String? = nil,
            billingStateCode: String? = nil,
            billingState: String? = nil,
            billingCountry: String? = nil,
            billingZip: String? = nil,
            resourceVersion: Int64? = nil,
            updatedAt: Int64? = nil,
            ipAddress: String? = nil,
            poweredBy: Chargebee.Card.PoweredBy? = nil,
            maskedNumber: String? = nil
        ) {
            self.paymentSourceId = paymentSourceId
            self.status = status
            self.gateway = gateway
            self.iin = iin
            self.last4 = last4
            self.fundingType = fundingType
            self.expiryMonth = expiryMonth
            self.expiryYear = expiryYear
            self.createdAt = createdAt
            self.customerId = customerId
            self.gatewayAccountId = gatewayAccountId
            self.refTxId = refTxId
            self.firstName = firstName
            self.lastName = lastName
            self.cardType = cardType
            self.issuingCountry = issuingCountry
            self.billingAddr1 = billingAddr1
            self.billingAddr2 = billingAddr2
            self.billingCity = billingCity
            self.billingStateCode = billingStateCode
            self.billingState = billingState
            self.billingCountry = billingCountry
            self.billingZip = billingZip
            self.resourceVersion = resourceVersion
            self.updatedAt = updatedAt
            self.ipAddress = ipAddress
            self.poweredBy = poweredBy
            self.maskedNumber = maskedNumber
        }
    }
}

extension Chargebee.Card.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "valid": .valid
            case "expiring": .expiring
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .valid: "valid"
        case .expiring: "expiring"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension Chargebee.Card.Gateway {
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

extension Chargebee.Card.CardType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "visa": .visa
            case "mastercard": .mastercard
            case "american_express": .americanExpress
            case "discover": .discover
            case "jcb": .jcb
            case "diners_club": .dinersClub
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
            case "other": .other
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
        case .other: "other"
        case .notApplicable: "not_applicable"
        case .otherValue(let value): value
        }
    }
}

extension Chargebee.Card.FundingType {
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

extension Chargebee.Card.PoweredBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ideal": .ideal
            case "sofort": .sofort
            case "bancontact": .bancontact
            case "giropay": .giropay
            case "card": .card
            case "latam_local_card": .latamLocalCard
            case "payconiq": .payconiq
            case "not_applicable": .notApplicable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ideal: "ideal"
        case .sofort: "sofort"
        case .bancontact: "bancontact"
        case .giropay: "giropay"
        case .card: "card"
        case .latamLocalCard: "latam_local_card"
        case .payconiq: "payconiq"
        case .notApplicable: "not_applicable"
        case .other(let value): value
        }
    }
}

extension Chargebee.Card {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case valid
        case expiring
        case expired
        case other(String)
    }
}

extension Chargebee.Card {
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

extension Chargebee.Card {
    public enum CardType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case visa
        case mastercard
        case americanExpress
        case discover
        case jcb
        case dinersClub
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
        case other
        case notApplicable
        case otherValue(String)
    }
}

extension Chargebee.Card {
    public enum FundingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case debit
        case prepaid
        case notKnown
        case notApplicable
        case other(String)
    }
}

extension Chargebee.Card {
    public enum PoweredBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ideal
        case sofort
        case bancontact
        case giropay
        case card
        case latamLocalCard
        case payconiq
        case notApplicable
        case other(String)
    }
}
