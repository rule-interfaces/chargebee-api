public import Chargebee_Types_1
public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VirtualBankAccount: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var customerId: String
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var accountNumber: String
        public var gateway: Chargebee.VirtualBankAccount.Gateway
        public var gatewayAccountId: String
        public var createdAt: Int64
        public var referenceId: String
        public var deleted: Bool
        public var scheme: Chargebee.VirtualBankAccount.Scheme?
        public var bankName: String?
        public var routingNumber: String?
        public var swiftCode: String?
        public var resourceVersion: Int64?
        public var updatedAt: Int64?

        public init(
            id: String,
            customerId: String,
            email: Coder::Coder.Text<Email::Email.Address>,
            accountNumber: String,
            gateway: Chargebee.VirtualBankAccount.Gateway,
            gatewayAccountId: String,
            createdAt: Int64,
            referenceId: String,
            deleted: Bool,
            scheme: Chargebee.VirtualBankAccount.Scheme? = nil,
            bankName: String? = nil,
            routingNumber: String? = nil,
            swiftCode: String? = nil,
            resourceVersion: Int64? = nil,
            updatedAt: Int64? = nil
        ) {
            self.id = id
            self.customerId = customerId
            self.email = email
            self.accountNumber = accountNumber
            self.gateway = gateway
            self.gatewayAccountId = gatewayAccountId
            self.createdAt = createdAt
            self.referenceId = referenceId
            self.deleted = deleted
            self.scheme = scheme
            self.bankName = bankName
            self.routingNumber = routingNumber
            self.swiftCode = swiftCode
            self.resourceVersion = resourceVersion
            self.updatedAt = updatedAt
        }
    }
}

extension Chargebee.VirtualBankAccount.Scheme {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ach_credit": .achCredit
            case "sepa_credit": .sepaCredit
            case "us_automated_bank_transfer": .usAutomatedBankTransfer
            case "gb_automated_bank_transfer": .gbAutomatedBankTransfer
            case "eu_automated_bank_transfer": .euAutomatedBankTransfer
            case "jp_automated_bank_transfer": .jpAutomatedBankTransfer
            case "mx_automated_bank_transfer": .mxAutomatedBankTransfer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .achCredit: "ach_credit"
        case .sepaCredit: "sepa_credit"
        case .usAutomatedBankTransfer: "us_automated_bank_transfer"
        case .gbAutomatedBankTransfer: "gb_automated_bank_transfer"
        case .euAutomatedBankTransfer: "eu_automated_bank_transfer"
        case .jpAutomatedBankTransfer: "jp_automated_bank_transfer"
        case .mxAutomatedBankTransfer: "mx_automated_bank_transfer"
        case .other(let value): value
        }
    }
}

extension Chargebee.VirtualBankAccount.Gateway {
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

extension Chargebee.VirtualBankAccount {
    public enum Scheme: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case achCredit
        case sepaCredit
        case usAutomatedBankTransfer
        case gbAutomatedBankTransfer
        case euAutomatedBankTransfer
        case jpAutomatedBankTransfer
        case mxAutomatedBankTransfer
        case other(String)
    }
}

extension Chargebee.VirtualBankAccount {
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
