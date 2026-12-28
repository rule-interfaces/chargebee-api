public import Chargebee_Types_1
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transaction: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var paymentMethod: Chargebee.Transaction.PaymentMethod
        public var gateway: Chargebee.Transaction.Gateway
        public var type: Chargebee.Transaction.TypeValue
        public var currencyCode: String
        public var deleted: Bool
        public var customerId: String?
        public var subscriptionId: String?
        public var gatewayAccountId: String?
        public var paymentSourceId: String?
        public var referenceNumber: String?
        public var date: Int64?
        public var settledAt: Int64?
        public var exchangeRate: JSON.Decimal?
        public var amount: Int64?
        public var idAtGateway: String?
        public var status: Chargebee.Transaction.Status?
        public var fraudFlag: Chargebee.Transaction.FraudFlag?
        public var initiatorType: Chargebee.Transaction.InitiatorType?
        public var threeDSecure: Bool?
        public var authorizationReason: Chargebee.Transaction.AuthorizationReason?
        public var errorCode: String?
        public var errorText: String?
        public var voidedAt: Int64?
        public var resourceVersion: Int64?
        public var updatedAt: Int64?
        public var fraudReason: String?
        public var customPaymentMethodId: String?
        public var amountUnused: Int64?
        public var maskedCardNumber: String?
        public var referenceTransactionId: String?
        public var refundedTxnId: String?
        public var referenceAuthorizationId: String?
        public var amountCapturable: Int64?
        public var reversalTransactionId: String?
        public var iin: String?
        public var last4: String?
        public var merchantReferenceId: String?
        public var businessEntityId: String?
        public var paymentMethodDetails: String?
        public var customPaymentMethodName: String?
        public var linkedInvoices: [Chargebee.Transaction.LinkedInvoices]?
        public var linkedCreditNotes: [Chargebee.Transaction.LinkedCreditNotes]?
        public var linkedRefunds: [Chargebee.Transaction.LinkedRefunds]?
        public var linkedPayments: [Chargebee.Transaction.LinkedPayments]?
        public var gatewayMetadata: Chargebee.Transaction.GatewayMetadata?
        public var errorDetail: Chargebee.Transaction.ErrorDetail?
        public var networkTransactionDetails: Chargebee.Transaction.NetworkTransactionDetails?

        @inline(never)
        public init(
            id: String,
            paymentMethod: Chargebee.Transaction.PaymentMethod,
            gateway: Chargebee.Transaction.Gateway,
            type: Chargebee.Transaction.TypeValue,
            currencyCode: String,
            deleted: Bool,
            customerId: String? = nil,
            subscriptionId: String? = nil,
            gatewayAccountId: String? = nil,
            paymentSourceId: String? = nil,
            referenceNumber: String? = nil,
            date: Int64? = nil,
            settledAt: Int64? = nil,
            exchangeRate: JSON.Decimal? = nil,
            amount: Int64? = nil,
            idAtGateway: String? = nil,
            status: Chargebee.Transaction.Status? = nil,
            fraudFlag: Chargebee.Transaction.FraudFlag? = nil,
            initiatorType: Chargebee.Transaction.InitiatorType? = nil,
            threeDSecure: Bool? = nil,
            authorizationReason: Chargebee.Transaction.AuthorizationReason? = nil,
            errorCode: String? = nil,
            errorText: String? = nil,
            voidedAt: Int64? = nil,
            resourceVersion: Int64? = nil,
            updatedAt: Int64? = nil,
            fraudReason: String? = nil,
            customPaymentMethodId: String? = nil,
            amountUnused: Int64? = nil,
            maskedCardNumber: String? = nil,
            referenceTransactionId: String? = nil,
            refundedTxnId: String? = nil,
            referenceAuthorizationId: String? = nil,
            amountCapturable: Int64? = nil,
            reversalTransactionId: String? = nil,
            iin: String? = nil,
            last4: String? = nil,
            merchantReferenceId: String? = nil,
            businessEntityId: String? = nil,
            paymentMethodDetails: String? = nil,
            customPaymentMethodName: String? = nil,
            linkedInvoices: [Chargebee.Transaction.LinkedInvoices]? = nil,
            linkedCreditNotes: [Chargebee.Transaction.LinkedCreditNotes]? = nil,
            linkedRefunds: [Chargebee.Transaction.LinkedRefunds]? = nil,
            linkedPayments: [Chargebee.Transaction.LinkedPayments]? = nil,
            gatewayMetadata: Chargebee.Transaction.GatewayMetadata? = nil,
            errorDetail: Chargebee.Transaction.ErrorDetail? = nil,
            networkTransactionDetails: Chargebee.Transaction.NetworkTransactionDetails? = nil
        ) {
            self.id = id
            self.paymentMethod = paymentMethod
            self.gateway = gateway
            self.type = type
            self.currencyCode = currencyCode
            self.deleted = deleted
            self.customerId = customerId
            self.subscriptionId = subscriptionId
            self.gatewayAccountId = gatewayAccountId
            self.paymentSourceId = paymentSourceId
            self.referenceNumber = referenceNumber
            self.date = date
            self.settledAt = settledAt
            self.exchangeRate = exchangeRate
            self.amount = amount
            self.idAtGateway = idAtGateway
            self.status = status
            self.fraudFlag = fraudFlag
            self.initiatorType = initiatorType
            self.threeDSecure = threeDSecure
            self.authorizationReason = authorizationReason
            self.errorCode = errorCode
            self.errorText = errorText
            self.voidedAt = voidedAt
            self.resourceVersion = resourceVersion
            self.updatedAt = updatedAt
            self.fraudReason = fraudReason
            self.customPaymentMethodId = customPaymentMethodId
            self.amountUnused = amountUnused
            self.maskedCardNumber = maskedCardNumber
            self.referenceTransactionId = referenceTransactionId
            self.refundedTxnId = refundedTxnId
            self.referenceAuthorizationId = referenceAuthorizationId
            self.amountCapturable = amountCapturable
            self.reversalTransactionId = reversalTransactionId
            self.iin = iin
            self.last4 = last4
            self.merchantReferenceId = merchantReferenceId
            self.businessEntityId = businessEntityId
            self.paymentMethodDetails = paymentMethodDetails
            self.customPaymentMethodName = customPaymentMethodName
            self.linkedInvoices = linkedInvoices
            self.linkedCreditNotes = linkedCreditNotes
            self.linkedRefunds = linkedRefunds
            self.linkedPayments = linkedPayments
            self.gatewayMetadata = gatewayMetadata
            self.errorDetail = errorDetail
            self.networkTransactionDetails = networkTransactionDetails
        }
    }
}

extension Chargebee.Transaction.PaymentMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "card": .card
            case "cash": .cash
            case "check": .check
            case "chargeback": .chargeback
            case "bank_transfer": .bankTransfer
            case "amazon_payments": .amazonPayments
            case "paypal_express_checkout": .paypalExpressCheckout
            case "direct_debit": .directDebit
            case "alipay": .alipay
            case "unionpay": .unionpay
            case "apple_pay": .applePay
            case "wechat_pay": .wechatPay
            case "ach_credit": .achCredit
            case "sepa_credit": .sepaCredit
            case "ideal": .ideal
            case "google_pay": .googlePay
            case "sofort": .sofort
            case "bancontact": .bancontact
            case "giropay": .giropay
            case "dotpay": .dotpay
            case "other": .other
            case "upi": .upi
            case "netbanking_emandates": .netbankingEmandates
            case "custom": .custom
            case "boleto": .boleto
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
            case "pix": .pix
            case "twint": .twint
            case "go_pay": .goPay
            case "grab_pay": .grabPay
            case "pay_co": .payCo
            case "after_pay": .afterPay
            case "swish": .swish
            case "payme": .payme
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
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .card: "card"
        case .cash: "cash"
        case .check: "check"
        case .chargeback: "chargeback"
        case .bankTransfer: "bank_transfer"
        case .amazonPayments: "amazon_payments"
        case .paypalExpressCheckout: "paypal_express_checkout"
        case .directDebit: "direct_debit"
        case .alipay: "alipay"
        case .unionpay: "unionpay"
        case .applePay: "apple_pay"
        case .wechatPay: "wechat_pay"
        case .achCredit: "ach_credit"
        case .sepaCredit: "sepa_credit"
        case .ideal: "ideal"
        case .googlePay: "google_pay"
        case .sofort: "sofort"
        case .bancontact: "bancontact"
        case .giropay: "giropay"
        case .dotpay: "dotpay"
        case .other: "other"
        case .upi: "upi"
        case .netbankingEmandates: "netbanking_emandates"
        case .custom: "custom"
        case .boleto: "boleto"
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
        case .pix: "pix"
        case .twint: "twint"
        case .goPay: "go_pay"
        case .grabPay: "grab_pay"
        case .payCo: "pay_co"
        case .afterPay: "after_pay"
        case .swish: "swish"
        case .payme: "payme"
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
        case .otherValue(let value): value
        }
    }
}

extension Chargebee.Transaction.Gateway {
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

extension Chargebee.Transaction.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "authorization": .authorization
            case "payment": .payment
            case "refund": .refund
            case "payment_reversal": .paymentReversal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authorization: "authorization"
        case .payment: "payment"
        case .refund: "refund"
        case .paymentReversal: "payment_reversal"
        case .other(let value): value
        }
    }
}

extension Chargebee.Transaction.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "success": .success
            case "voided": .voided
            case "failure": .failure
            case "timeout": .timeout
            case "needs_attention": .needsAttention
            case "late_failure": .lateFailure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .success: "success"
        case .voided: "voided"
        case .failure: "failure"
        case .timeout: "timeout"
        case .needsAttention: "needs_attention"
        case .lateFailure: "late_failure"
        case .other(let value): value
        }
    }
}

extension Chargebee.Transaction.FraudFlag {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "safe": .safe
            case "suspicious": .suspicious
            case "fraudulent": .fraudulent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .safe: "safe"
        case .suspicious: "suspicious"
        case .fraudulent: "fraudulent"
        case .other(let value): value
        }
    }
}

extension Chargebee.Transaction.InitiatorType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "customer": .customer
            case "merchant": .merchant
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customer: "customer"
        case .merchant: "merchant"
        case .other(let value): value
        }
    }
}

extension Chargebee.Transaction.AuthorizationReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "blocking_funds": .blockingFunds
            case "verification": .verification
            case "scheduled_capture": .scheduledCapture
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blockingFunds: "blocking_funds"
        case .verification: "verification"
        case .scheduledCapture: "scheduled_capture"
        case .other(let value): value
        }
    }
}

extension Chargebee.Transaction.LinkedInvoices.InvoiceStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "paid": .paid
            case "posted": .posted
            case "payment_due": .paymentDue
            case "not_paid": .notPaid
            case "voided": .voided
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .paid: "paid"
        case .posted: "posted"
        case .paymentDue: "payment_due"
        case .notPaid: "not_paid"
        case .voided: "voided"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Chargebee.Transaction.LinkedInvoices {
    public enum InvoiceStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case paid
        case posted
        case paymentDue
        case notPaid
        case voided
        case pending
        case other(String)
    }
}

extension Chargebee.Transaction.LinkedCreditNotes.CnReasonCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "write_off": .writeOff
            case "subscription_change": .subscriptionChange
            case "subscription_cancellation": .subscriptionCancellation
            case "subscription_pause": .subscriptionPause
            case "chargeback": .chargeback
            case "product_unsatisfactory": .productUnsatisfactory
            case "service_unsatisfactory": .serviceUnsatisfactory
            case "order_change": .orderChange
            case "order_cancellation": .orderCancellation
            case "waiver": .waiver
            case "other": .other
            case "fraudulent": .fraudulent
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .writeOff: "write_off"
        case .subscriptionChange: "subscription_change"
        case .subscriptionCancellation: "subscription_cancellation"
        case .subscriptionPause: "subscription_pause"
        case .chargeback: "chargeback"
        case .productUnsatisfactory: "product_unsatisfactory"
        case .serviceUnsatisfactory: "service_unsatisfactory"
        case .orderChange: "order_change"
        case .orderCancellation: "order_cancellation"
        case .waiver: "waiver"
        case .other: "other"
        case .fraudulent: "fraudulent"
        case .otherValue(let value): value
        }
    }
}

extension Chargebee.Transaction.LinkedCreditNotes.CnStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "adjusted": .adjusted
            case "refunded": .refunded
            case "refund_due": .refundDue
            case "voided": .voided
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adjusted: "adjusted"
        case .refunded: "refunded"
        case .refundDue: "refund_due"
        case .voided: "voided"
        case .other(let value): value
        }
    }
}

extension Chargebee.Transaction.LinkedCreditNotes {
    public enum CnReasonCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case writeOff
        case subscriptionChange
        case subscriptionCancellation
        case subscriptionPause
        case chargeback
        case productUnsatisfactory
        case serviceUnsatisfactory
        case orderChange
        case orderCancellation
        case waiver
        case other
        case fraudulent
        case otherValue(String)
    }
}

extension Chargebee.Transaction.LinkedCreditNotes {
    public enum CnStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adjusted
        case refunded
        case refundDue
        case voided
        case other(String)
    }
}

extension Chargebee.Transaction.LinkedRefunds.TxnStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "success": .success
            case "voided": .voided
            case "failure": .failure
            case "timeout": .timeout
            case "needs_attention": .needsAttention
            case "late_failure": .lateFailure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .success: "success"
        case .voided: "voided"
        case .failure: "failure"
        case .timeout: "timeout"
        case .needsAttention: "needs_attention"
        case .lateFailure: "late_failure"
        case .other(let value): value
        }
    }
}

extension Chargebee.Transaction.LinkedRefunds {
    public enum TxnStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case success
        case voided
        case failure
        case timeout
        case needsAttention
        case lateFailure
        case other(String)
    }
}

extension Chargebee.Transaction.LinkedPayments.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "success": .success
            case "voided": .voided
            case "failure": .failure
            case "timeout": .timeout
            case "needs_attention": .needsAttention
            case "late_failure": .lateFailure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .success: "success"
        case .voided: "voided"
        case .failure: "failure"
        case .timeout: "timeout"
        case .needsAttention: "needs_attention"
        case .lateFailure: "late_failure"
        case .other(let value): value
        }
    }
}

extension Chargebee.Transaction.LinkedPayments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case success
        case voided
        case failure
        case timeout
        case needsAttention
        case lateFailure
        case other(String)
    }
}

extension Chargebee.Transaction {
    public enum PaymentMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case card
        case cash
        case check
        case chargeback
        case bankTransfer
        case amazonPayments
        case paypalExpressCheckout
        case directDebit
        case alipay
        case unionpay
        case applePay
        case wechatPay
        case achCredit
        case sepaCredit
        case ideal
        case googlePay
        case sofort
        case bancontact
        case giropay
        case dotpay
        case other
        case upi
        case netbankingEmandates
        case custom
        case boleto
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
        case pix
        case twint
        case goPay
        case grabPay
        case payCo
        case afterPay
        case swish
        case payme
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
        case otherValue(String)
    }
}

extension Chargebee.Transaction {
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

extension Chargebee.Transaction {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorization
        case payment
        case refund
        case paymentReversal
        case other(String)
    }
}

extension Chargebee.Transaction {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case success
        case voided
        case failure
        case timeout
        case needsAttention
        case lateFailure
        case other(String)
    }
}

extension Chargebee.Transaction {
    public enum FraudFlag: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case safe
        case suspicious
        case fraudulent
        case other(String)
    }
}

extension Chargebee.Transaction {
    public enum InitiatorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customer
        case merchant
        case other(String)
    }
}

extension Chargebee.Transaction {
    public enum AuthorizationReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blockingFunds
        case verification
        case scheduledCapture
        case other(String)
    }
}

extension Chargebee.Transaction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkedInvoices: Hashable, Sendable, JSON.Coded {
        public var invoiceId: String
        public var appliedAmount: Int64
        public var appliedAt: Int64
        public var invoiceStatus: Chargebee.Transaction.LinkedInvoices.InvoiceStatus
        public var invoiceDate: Int64?
        public var invoiceTotal: Int64?

        public init(
            invoiceId: String,
            appliedAmount: Int64,
            appliedAt: Int64,
            invoiceStatus: Chargebee.Transaction.LinkedInvoices.InvoiceStatus,
            invoiceDate: Int64? = nil,
            invoiceTotal: Int64? = nil
        ) {
            self.invoiceId = invoiceId
            self.appliedAmount = appliedAmount
            self.appliedAt = appliedAt
            self.invoiceStatus = invoiceStatus
            self.invoiceDate = invoiceDate
            self.invoiceTotal = invoiceTotal
        }
    }
}

extension Chargebee.Transaction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkedCreditNotes: Hashable, Sendable, JSON.Coded {
        public var cnId: String
        public var appliedAmount: Int64
        public var appliedAt: Int64
        public var cnStatus: Chargebee.Transaction.LinkedCreditNotes.CnStatus
        public var cnReasonCode: Chargebee.Transaction.LinkedCreditNotes.CnReasonCode?
        public var cnCreateReasonCode: String?
        public var cnDate: Int64?
        public var cnTotal: Int64?
        public var cnReferenceInvoiceId: String?

        public init(
            cnId: String,
            appliedAmount: Int64,
            appliedAt: Int64,
            cnStatus: Chargebee.Transaction.LinkedCreditNotes.CnStatus,
            cnReasonCode: Chargebee.Transaction.LinkedCreditNotes.CnReasonCode? = nil,
            cnCreateReasonCode: String? = nil,
            cnDate: Int64? = nil,
            cnTotal: Int64? = nil,
            cnReferenceInvoiceId: String? = nil
        ) {
            self.cnId = cnId
            self.appliedAmount = appliedAmount
            self.appliedAt = appliedAt
            self.cnStatus = cnStatus
            self.cnReasonCode = cnReasonCode
            self.cnCreateReasonCode = cnCreateReasonCode
            self.cnDate = cnDate
            self.cnTotal = cnTotal
            self.cnReferenceInvoiceId = cnReferenceInvoiceId
        }
    }
}

extension Chargebee.Transaction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkedRefunds: Hashable, Sendable, JSON.Coded {
        public var txnId: String
        public var txnStatus: Chargebee.Transaction.LinkedRefunds.TxnStatus
        public var txnDate: Int64
        public var txnAmount: Int64

        public init(txnId: String, txnStatus: Chargebee.Transaction.LinkedRefunds.TxnStatus, txnDate: Int64, txnAmount: Int64) {
            self.txnId = txnId
            self.txnStatus = txnStatus
            self.txnDate = txnDate
            self.txnAmount = txnAmount
        }
    }
}

extension Chargebee.Transaction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkedPayments: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: Chargebee.Transaction.LinkedPayments.Status?
        public var amount: Int64?
        public var date: Int64?

        public init(id: String, status: Chargebee.Transaction.LinkedPayments.Status? = nil, amount: Int64? = nil, date: Int64? = nil) {
            self.id = id
            self.status = status
            self.amount = amount
            self.date = date
        }
    }
}

extension Chargebee.Transaction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GatewayMetadata: Hashable, Sendable, JSON.Coded {
        public var acquirerReferenceId: String?

        public init(acquirerReferenceId: String? = nil) {
            self.acquirerReferenceId = acquirerReferenceId
        }
    }
}

extension Chargebee.Transaction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorDetail: Hashable, Sendable, JSON.Coded {
        public var requestId: String?
        public var errorCategory: String?
        public var errorCode: String?
        public var errorMessage: String?
        public var declineCode: String?
        public var declineMessage: String?
        public var networkErrorCode: String?
        public var networkErrorMessage: String?
        public var errorField: String?
        public var recommendationCode: String?
        public var recommendationMessage: String?
        public var processorErrorCode: String?
        public var processorErrorMessage: String?
        public var errorCauseId: String?
        public var processorAdviceCode: String?

        public init(
            requestId: String? = nil,
            errorCategory: String? = nil,
            errorCode: String? = nil,
            errorMessage: String? = nil,
            declineCode: String? = nil,
            declineMessage: String? = nil,
            networkErrorCode: String? = nil,
            networkErrorMessage: String? = nil,
            errorField: String? = nil,
            recommendationCode: String? = nil,
            recommendationMessage: String? = nil,
            processorErrorCode: String? = nil,
            processorErrorMessage: String? = nil,
            errorCauseId: String? = nil,
            processorAdviceCode: String? = nil
        ) {
            self.requestId = requestId
            self.errorCategory = errorCategory
            self.errorCode = errorCode
            self.errorMessage = errorMessage
            self.declineCode = declineCode
            self.declineMessage = declineMessage
            self.networkErrorCode = networkErrorCode
            self.networkErrorMessage = networkErrorMessage
            self.errorField = errorField
            self.recommendationCode = recommendationCode
            self.recommendationMessage = recommendationMessage
            self.processorErrorCode = processorErrorCode
            self.processorErrorMessage = processorErrorMessage
            self.errorCauseId = errorCauseId
            self.processorAdviceCode = processorAdviceCode
        }
    }
}

extension Chargebee.Transaction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkTransactionDetails: Hashable, Sendable, JSON.Coded {
        public var networkTransactionId: String?
        public var mastercardTransactionLinkId: String?
        public var originalNetworkTransactionId: String?

        public init(networkTransactionId: String? = nil, mastercardTransactionLinkId: String? = nil, originalNetworkTransactionId: String? = nil) {
            self.networkTransactionId = networkTransactionId
            self.mastercardTransactionLinkId = mastercardTransactionLinkId
            self.originalNetworkTransactionId = originalNetworkTransactionId
        }
    }
}
