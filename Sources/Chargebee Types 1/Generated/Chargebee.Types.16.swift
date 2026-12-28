public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GatewayPaymentMethodToken: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var gatewayAccountId: String
        public var gateway: Chargebee.GatewayPaymentMethodToken.Gateway
        public var gatewayToken: String
        public var status: Chargebee.GatewayPaymentMethodToken.Status
        public var createdAt: Int64
        public var gatewayCustomerId: String?
        public var updatedAt: Int64?

        public init(
            id: String,
            gatewayAccountId: String,
            gateway: Chargebee.GatewayPaymentMethodToken.Gateway,
            gatewayToken: String,
            status: Chargebee.GatewayPaymentMethodToken.Status,
            createdAt: Int64,
            gatewayCustomerId: String? = nil,
            updatedAt: Int64? = nil
        ) {
            self.id = id
            self.gatewayAccountId = gatewayAccountId
            self.gateway = gateway
            self.gatewayToken = gatewayToken
            self.status = status
            self.createdAt = createdAt
            self.gatewayCustomerId = gatewayCustomerId
            self.updatedAt = updatedAt
        }
    }
}

extension Chargebee.GatewayPaymentMethodToken.Gateway {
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

extension Chargebee.GatewayPaymentMethodToken.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "valid": .valid
            case "invalid": .invalid
            case "pending_verification": .pendingVerification
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .valid: "valid"
        case .invalid: "invalid"
        case .pendingVerification: "pending_verification"
        case .other(let value): value
        }
    }
}

extension Chargebee.GatewayPaymentMethodToken {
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

extension Chargebee.GatewayPaymentMethodToken {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case valid
        case invalid
        case pendingVerification
        case other(String)
    }
}
