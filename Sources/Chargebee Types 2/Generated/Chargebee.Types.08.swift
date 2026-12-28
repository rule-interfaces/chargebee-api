public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentVoucher: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let paymentVoucherType: Chargebee.PaymentVoucher.PaymentVoucherType
        public var currencyCode: String
        public var gateway: Chargebee.PaymentVoucher.Gateway
        public var customerId: String
        public var idAtGateway: String?
        public var expiresAt: Int64?
        public var status: Chargebee.PaymentVoucher.Status?
        public var subscriptionId: String?
        public var amount: Int64?
        public var gatewayAccountId: String?
        public var paymentSourceId: String?
        public var payload: String?
        public var errorCode: String?
        public var errorText: String?
        public var url: String?
        public var date: Int64?
        public var resourceVersion: Int64?
        public var updatedAt: Int64?
        public var linkedInvoices: [Chargebee.PaymentVoucher.LinkedInvoices]?

        public init(
            id: String,
            currencyCode: String,
            gateway: Chargebee.PaymentVoucher.Gateway,
            customerId: String,
            idAtGateway: String? = nil,
            expiresAt: Int64? = nil,
            status: Chargebee.PaymentVoucher.Status? = nil,
            subscriptionId: String? = nil,
            amount: Int64? = nil,
            gatewayAccountId: String? = nil,
            paymentSourceId: String? = nil,
            payload: String? = nil,
            errorCode: String? = nil,
            errorText: String? = nil,
            url: String? = nil,
            date: Int64? = nil,
            resourceVersion: Int64? = nil,
            updatedAt: Int64? = nil,
            linkedInvoices: [Chargebee.PaymentVoucher.LinkedInvoices]? = nil
        ) {
            self.id = id
            self.currencyCode = currencyCode
            self.gateway = gateway
            self.customerId = customerId
            self.idAtGateway = idAtGateway
            self.expiresAt = expiresAt
            self.status = status
            self.subscriptionId = subscriptionId
            self.amount = amount
            self.gatewayAccountId = gatewayAccountId
            self.paymentSourceId = paymentSourceId
            self.payload = payload
            self.errorCode = errorCode
            self.errorText = errorText
            self.url = url
            self.date = date
            self.resourceVersion = resourceVersion
            self.updatedAt = updatedAt
            self.linkedInvoices = linkedInvoices
            self.paymentVoucherType = .boleto
        }

        private init(
            id: String,
            paymentVoucherType: Chargebee.PaymentVoucher.PaymentVoucherType,
            currencyCode: String,
            gateway: Chargebee.PaymentVoucher.Gateway,
            customerId: String,
            idAtGateway: String?,
            expiresAt: Int64?,
            status: Chargebee.PaymentVoucher.Status?,
            subscriptionId: String?,
            amount: Int64?,
            gatewayAccountId: String?,
            paymentSourceId: String?,
            payload: String?,
            errorCode: String?,
            errorText: String?,
            url: String?,
            date: Int64?,
            resourceVersion: Int64?,
            updatedAt: Int64?,
            linkedInvoices: [Chargebee.PaymentVoucher.LinkedInvoices]?
        ) {
            self.id = id
            self.paymentVoucherType = paymentVoucherType
            self.currencyCode = currencyCode
            self.gateway = gateway
            self.customerId = customerId
            self.idAtGateway = idAtGateway
            self.expiresAt = expiresAt
            self.status = status
            self.subscriptionId = subscriptionId
            self.amount = amount
            self.gatewayAccountId = gatewayAccountId
            self.paymentSourceId = paymentSourceId
            self.payload = payload
            self.errorCode = errorCode
            self.errorText = errorText
            self.url = url
            self.date = date
            self.resourceVersion = resourceVersion
            self.updatedAt = updatedAt
            self.linkedInvoices = linkedInvoices
        }
    }
}

extension Chargebee.PaymentVoucher.PaymentVoucherType {
    public var description: String { rawValue }
}

extension Chargebee.PaymentVoucher.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "consumed": .consumed
            case "expired": .expired
            case "failure": .failure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .consumed: "consumed"
        case .expired: "expired"
        case .failure: "failure"
        case .other(let value): value
        }
    }
}

extension Chargebee.PaymentVoucher.Gateway {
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

extension Chargebee.PaymentVoucher {
    public enum PaymentVoucherType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case boleto
    }
}

extension Chargebee.PaymentVoucher {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case consumed
        case expired
        case failure
        case other(String)
    }
}

extension Chargebee.PaymentVoucher {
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

extension Chargebee.PaymentVoucher {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkedInvoices: Hashable, Sendable, JSON.Coded {
        public var invoiceId: String
        public var txnId: String
        public var appliedAt: Int64

        public init(invoiceId: String, txnId: String, appliedAt: Int64) {
            self.invoiceId = invoiceId
            self.txnId = txnId
            self.appliedAt = appliedAt
        }
    }
}
