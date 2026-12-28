public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentIntent: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: Chargebee.PaymentIntent.Status
        public var amount: Int64
        public var expiresAt: Int64
        public var createdAt: Int64
        public var modifiedAt: Int64
        public var brandId: String?
        public var currencyCode: String?
        public var gatewayAccountId: String?
        public var referenceId: String?
        public var paymentMethodType: Chargebee.PaymentIntent.PaymentMethodType?
        public var successUrl: String?
        public var failureUrl: String?
        public var resourceVersion: Int64?
        public var updatedAt: Int64?
        public var paymentMethodOptions: JSON?
        public var customerId: String?
        public var gateway: String?
        public var businessEntityId: String?
        public var activePaymentAttempt: Chargebee.PaymentIntent.ActivePaymentAttempt?
        public var paymentAttempts: [Chargebee.PaymentIntent.PaymentAttempts]?
        public var paymentIntentMetadata: Chargebee.PaymentIntent.PaymentIntentMetadata?

        @inline(never)
        public init(
            id: String,
            status: Chargebee.PaymentIntent.Status,
            amount: Int64,
            expiresAt: Int64,
            createdAt: Int64,
            modifiedAt: Int64,
            brandId: String? = nil,
            currencyCode: String? = nil,
            gatewayAccountId: String? = nil,
            referenceId: String? = nil,
            paymentMethodType: Chargebee.PaymentIntent.PaymentMethodType? = nil,
            successUrl: String? = nil,
            failureUrl: String? = nil,
            resourceVersion: Int64? = nil,
            updatedAt: Int64? = nil,
            paymentMethodOptions: JSON? = nil,
            customerId: String? = nil,
            gateway: String? = nil,
            businessEntityId: String? = nil,
            activePaymentAttempt: Chargebee.PaymentIntent.ActivePaymentAttempt? = nil,
            paymentAttempts: [Chargebee.PaymentIntent.PaymentAttempts]? = nil,
            paymentIntentMetadata: Chargebee.PaymentIntent.PaymentIntentMetadata? = nil
        ) {
            self.id = id
            self.status = status
            self.amount = amount
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.brandId = brandId
            self.currencyCode = currencyCode
            self.gatewayAccountId = gatewayAccountId
            self.referenceId = referenceId
            self.paymentMethodType = paymentMethodType
            self.successUrl = successUrl
            self.failureUrl = failureUrl
            self.resourceVersion = resourceVersion
            self.updatedAt = updatedAt
            self.paymentMethodOptions = paymentMethodOptions
            self.customerId = customerId
            self.gateway = gateway
            self.businessEntityId = businessEntityId
            self.activePaymentAttempt = activePaymentAttempt
            self.paymentAttempts = paymentAttempts
            self.paymentIntentMetadata = paymentIntentMetadata
        }
    }
}

extension Chargebee.PaymentIntent.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inited": .inited
            case "in_progress": .inProgress
            case "authorized": .authorized
            case "consumed": .consumed
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inited: "inited"
        case .inProgress: "in_progress"
        case .authorized: "authorized"
        case .consumed: "consumed"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension Chargebee.PaymentIntent.PaymentMethodType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "card": .card
            case "ideal": .ideal
            case "sofort": .sofort
            case "bancontact": .bancontact
            case "google_pay": .googlePay
            case "dotpay": .dotpay
            case "giropay": .giropay
            case "apple_pay": .applePay
            case "upi": .upi
            case "netbanking_emandates": .netbankingEmandates
            case "paypal_express_checkout": .paypalExpressCheckout
            case "direct_debit": .directDebit
            case "boleto": .boleto
            case "venmo": .venmo
            case "amazon_payments": .amazonPayments
            case "pay_to": .payTo
            case "faster_payments": .fasterPayments
            case "sepa_instant_transfer": .sepaInstantTransfer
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
            case "wechat_pay": .wechatPay
            case "alipay": .alipay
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
        case .ideal: "ideal"
        case .sofort: "sofort"
        case .bancontact: "bancontact"
        case .googlePay: "google_pay"
        case .dotpay: "dotpay"
        case .giropay: "giropay"
        case .applePay: "apple_pay"
        case .upi: "upi"
        case .netbankingEmandates: "netbanking_emandates"
        case .paypalExpressCheckout: "paypal_express_checkout"
        case .directDebit: "direct_debit"
        case .boleto: "boleto"
        case .venmo: "venmo"
        case .amazonPayments: "amazon_payments"
        case .payTo: "pay_to"
        case .fasterPayments: "faster_payments"
        case .sepaInstantTransfer: "sepa_instant_transfer"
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
        case .wechatPay: "wechat_pay"
        case .alipay: "alipay"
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

extension Chargebee.PaymentIntent.ActivePaymentAttempt.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inited": .inited
            case "requires_identification": .requiresIdentification
            case "requires_challenge": .requiresChallenge
            case "requires_redirection": .requiresRedirection
            case "authorized": .authorized
            case "refused": .refused
            case "pending_authorization": .pendingAuthorization
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inited: "inited"
        case .requiresIdentification: "requires_identification"
        case .requiresChallenge: "requires_challenge"
        case .requiresRedirection: "requires_redirection"
        case .authorized: "authorized"
        case .refused: "refused"
        case .pendingAuthorization: "pending_authorization"
        case .other(let value): value
        }
    }
}

extension Chargebee.PaymentIntent.ActivePaymentAttempt.PaymentMethodType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "card": .card
            case "ideal": .ideal
            case "sofort": .sofort
            case "bancontact": .bancontact
            case "google_pay": .googlePay
            case "dotpay": .dotpay
            case "giropay": .giropay
            case "apple_pay": .applePay
            case "upi": .upi
            case "netbanking_emandates": .netbankingEmandates
            case "paypal_express_checkout": .paypalExpressCheckout
            case "direct_debit": .directDebit
            case "boleto": .boleto
            case "venmo": .venmo
            case "amazon_payments": .amazonPayments
            case "pay_to": .payTo
            case "faster_payments": .fasterPayments
            case "sepa_instant_transfer": .sepaInstantTransfer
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
            case "wechat_pay": .wechatPay
            case "alipay": .alipay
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
        case .ideal: "ideal"
        case .sofort: "sofort"
        case .bancontact: "bancontact"
        case .googlePay: "google_pay"
        case .dotpay: "dotpay"
        case .giropay: "giropay"
        case .applePay: "apple_pay"
        case .upi: "upi"
        case .netbankingEmandates: "netbanking_emandates"
        case .paypalExpressCheckout: "paypal_express_checkout"
        case .directDebit: "direct_debit"
        case .boleto: "boleto"
        case .venmo: "venmo"
        case .amazonPayments: "amazon_payments"
        case .payTo: "pay_to"
        case .fasterPayments: "faster_payments"
        case .sepaInstantTransfer: "sepa_instant_transfer"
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
        case .wechatPay: "wechat_pay"
        case .alipay: "alipay"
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

extension Chargebee.PaymentIntent.ActivePaymentAttempt {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inited
        case requiresIdentification
        case requiresChallenge
        case requiresRedirection
        case authorized
        case refused
        case pendingAuthorization
        case other(String)
    }
}

extension Chargebee.PaymentIntent.ActivePaymentAttempt {
    public enum PaymentMethodType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case card
        case ideal
        case sofort
        case bancontact
        case googlePay
        case dotpay
        case giropay
        case applePay
        case upi
        case netbankingEmandates
        case paypalExpressCheckout
        case directDebit
        case boleto
        case venmo
        case amazonPayments
        case payTo
        case fasterPayments
        case sepaInstantTransfer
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
        case wechatPay
        case alipay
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

extension Chargebee.PaymentIntent.ActivePaymentAttempt {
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

extension Chargebee.PaymentIntent.PaymentAttempts.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inited": .inited
            case "requires_identification": .requiresIdentification
            case "requires_challenge": .requiresChallenge
            case "requires_redirection": .requiresRedirection
            case "authorized": .authorized
            case "refused": .refused
            case "pending_authorization": .pendingAuthorization
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inited: "inited"
        case .requiresIdentification: "requires_identification"
        case .requiresChallenge: "requires_challenge"
        case .requiresRedirection: "requires_redirection"
        case .authorized: "authorized"
        case .refused: "refused"
        case .pendingAuthorization: "pending_authorization"
        case .other(let value): value
        }
    }
}

extension Chargebee.PaymentIntent.PaymentAttempts.PaymentMethodType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "card": .card
            case "ideal": .ideal
            case "sofort": .sofort
            case "bancontact": .bancontact
            case "google_pay": .googlePay
            case "dotpay": .dotpay
            case "giropay": .giropay
            case "apple_pay": .applePay
            case "upi": .upi
            case "netbanking_emandates": .netbankingEmandates
            case "paypal_express_checkout": .paypalExpressCheckout
            case "direct_debit": .directDebit
            case "boleto": .boleto
            case "venmo": .venmo
            case "amazon_payments": .amazonPayments
            case "pay_to": .payTo
            case "faster_payments": .fasterPayments
            case "sepa_instant_transfer": .sepaInstantTransfer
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
            case "wechat_pay": .wechatPay
            case "alipay": .alipay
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
        case .ideal: "ideal"
        case .sofort: "sofort"
        case .bancontact: "bancontact"
        case .googlePay: "google_pay"
        case .dotpay: "dotpay"
        case .giropay: "giropay"
        case .applePay: "apple_pay"
        case .upi: "upi"
        case .netbankingEmandates: "netbanking_emandates"
        case .paypalExpressCheckout: "paypal_express_checkout"
        case .directDebit: "direct_debit"
        case .boleto: "boleto"
        case .venmo: "venmo"
        case .amazonPayments: "amazon_payments"
        case .payTo: "pay_to"
        case .fasterPayments: "faster_payments"
        case .sepaInstantTransfer: "sepa_instant_transfer"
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
        case .wechatPay: "wechat_pay"
        case .alipay: "alipay"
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

extension Chargebee.PaymentIntent.PaymentAttempts {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inited
        case requiresIdentification
        case requiresChallenge
        case requiresRedirection
        case authorized
        case refused
        case pendingAuthorization
        case other(String)
    }
}

extension Chargebee.PaymentIntent.PaymentAttempts {
    public enum PaymentMethodType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case card
        case ideal
        case sofort
        case bancontact
        case googlePay
        case dotpay
        case giropay
        case applePay
        case upi
        case netbankingEmandates
        case paypalExpressCheckout
        case directDebit
        case boleto
        case venmo
        case amazonPayments
        case payTo
        case fasterPayments
        case sepaInstantTransfer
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
        case wechatPay
        case alipay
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

extension Chargebee.PaymentIntent.PaymentAttempts {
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

extension Chargebee.PaymentIntent.PaymentIntentMetadata.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "payment_method_helper": .paymentMethodHelper
            case "card_components": .cardComponents
            case "checkout": .checkout
            case "collect_now": .collectNow
            case "portal": .portal
            case "payment_components": .paymentComponents
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .paymentMethodHelper: "payment_method_helper"
        case .cardComponents: "card_components"
        case .checkout: "checkout"
        case .collectNow: "collect_now"
        case .portal: "portal"
        case .paymentComponents: "payment_components"
        case .other(let value): value
        }
    }
}

extension Chargebee.PaymentIntent.PaymentIntentMetadata {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case paymentMethodHelper
        case cardComponents
        case checkout
        case collectNow
        case portal
        case paymentComponents
        case other(String)
    }
}

extension Chargebee.PaymentIntent {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inited
        case inProgress
        case authorized
        case consumed
        case expired
        case other(String)
    }
}

extension Chargebee.PaymentIntent {
    public enum PaymentMethodType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case card
        case ideal
        case sofort
        case bancontact
        case googlePay
        case dotpay
        case giropay
        case applePay
        case upi
        case netbankingEmandates
        case paypalExpressCheckout
        case directDebit
        case boleto
        case venmo
        case amazonPayments
        case payTo
        case fasterPayments
        case sepaInstantTransfer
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
        case wechatPay
        case alipay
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

extension Chargebee.PaymentIntent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivePaymentAttempt: Hashable, Sendable, JSON.Coded {
        public var status: Chargebee.PaymentIntent.ActivePaymentAttempt.Status
        public var createdAt: Int64
        public var modifiedAt: Int64
        public var id: String?
        public var paymentMethodType: Chargebee.PaymentIntent.ActivePaymentAttempt.PaymentMethodType?
        public var idAtGateway: String?
        public var errorCode: String?
        public var errorText: String?
        public var checkoutDetails: String?
        public var errorDetail: Chargebee.PaymentIntent.ActivePaymentAttempt.ErrorDetail?
        public var routingRuleId: String?
        public var paymentMethodDisplayRuleId: String?

        public init(
            status: Chargebee.PaymentIntent.ActivePaymentAttempt.Status,
            createdAt: Int64,
            modifiedAt: Int64,
            id: String? = nil,
            paymentMethodType: Chargebee.PaymentIntent.ActivePaymentAttempt.PaymentMethodType? = nil,
            idAtGateway: String? = nil,
            errorCode: String? = nil,
            errorText: String? = nil,
            checkoutDetails: String? = nil,
            errorDetail: Chargebee.PaymentIntent.ActivePaymentAttempt.ErrorDetail? = nil,
            routingRuleId: String? = nil,
            paymentMethodDisplayRuleId: String? = nil
        ) {
            self.status = status
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.id = id
            self.paymentMethodType = paymentMethodType
            self.idAtGateway = idAtGateway
            self.errorCode = errorCode
            self.errorText = errorText
            self.checkoutDetails = checkoutDetails
            self.errorDetail = errorDetail
            self.routingRuleId = routingRuleId
            self.paymentMethodDisplayRuleId = paymentMethodDisplayRuleId
        }
    }
}

extension Chargebee.PaymentIntent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentAttempts: Hashable, Sendable, JSON.Coded {
        public var status: Chargebee.PaymentIntent.PaymentAttempts.Status
        public var createdAt: Int64
        public var modifiedAt: Int64
        public var id: String?
        public var paymentMethodType: Chargebee.PaymentIntent.PaymentAttempts.PaymentMethodType?
        public var idAtGateway: String?
        public var errorCode: String?
        public var errorText: String?
        public var checkoutDetails: String?
        public var errorDetail: Chargebee.PaymentIntent.PaymentAttempts.ErrorDetail?
        public var routingRuleId: String?
        public var paymentMethodDisplayRuleId: String?

        public init(
            status: Chargebee.PaymentIntent.PaymentAttempts.Status,
            createdAt: Int64,
            modifiedAt: Int64,
            id: String? = nil,
            paymentMethodType: Chargebee.PaymentIntent.PaymentAttempts.PaymentMethodType? = nil,
            idAtGateway: String? = nil,
            errorCode: String? = nil,
            errorText: String? = nil,
            checkoutDetails: String? = nil,
            errorDetail: Chargebee.PaymentIntent.PaymentAttempts.ErrorDetail? = nil,
            routingRuleId: String? = nil,
            paymentMethodDisplayRuleId: String? = nil
        ) {
            self.status = status
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.id = id
            self.paymentMethodType = paymentMethodType
            self.idAtGateway = idAtGateway
            self.errorCode = errorCode
            self.errorText = errorText
            self.checkoutDetails = checkoutDetails
            self.errorDetail = errorDetail
            self.routingRuleId = routingRuleId
            self.paymentMethodDisplayRuleId = paymentMethodDisplayRuleId
        }
    }
}

extension Chargebee.PaymentIntent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentIntentMetadata: Hashable, Sendable, JSON.Coded {
        public var source: Chargebee.PaymentIntent.PaymentIntentMetadata.Source
        public var clientIpAddress: String?
        public var userAgent: String?
        public var createdAt: Int64?

        public init(source: Chargebee.PaymentIntent.PaymentIntentMetadata.Source, clientIpAddress: String? = nil, userAgent: String? = nil, createdAt: Int64? = nil) {
            self.source = source
            self.clientIpAddress = clientIpAddress
            self.userAgent = userAgent
            self.createdAt = createdAt
        }
    }
}
