public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Customer: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var autoCollection: Chargebee.Customer.AutoCollection
        public var netTermDays: Int32
        public var allowDirectDebit: Bool
        public var createdAt: Int64
        public var promotionalCredits: Int64
        public var unbilledCharges: Int64
        public var refundableCredits: Int64
        public var excessPayments: Int64
        public var deleted: Bool
        public var brandId: String?
        public var firstName: String?
        public var lastName: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var phone: String?
        public var company: String?
        public var vatNumber: String?
        public var offlinePaymentMethod: Chargebee.Customer.OfflinePaymentMethod?
        public var vatNumberValidatedTime: Int64?
        public var vatNumberStatus: Chargebee.Customer.VatNumberStatus?
        public var isLocationValid: Bool?
        public var createdFromIp: String?
        public var exemptionDetails: [JSON]?
        public var taxability: Chargebee.Customer.Taxability?
        public var entityCode: Chargebee.Customer.EntityCode?
        public var exemptNumber: String?
        public var resourceVersion: Int64?
        public var updatedAt: Int64?
        public var locale: String?
        public var billingDate: Int32?
        public var billingMonth: Int32?
        public var billingDateMode: Chargebee.Customer.BillingDateMode?
        public var billingDayOfWeek: Chargebee.Customer.BillingDayOfWeek?
        public var billingDayOfWeekMode: Chargebee.Customer.BillingDayOfWeekMode?
        public var piiCleared: Chargebee.Customer.PiiCleared?
        public var autoCloseInvoices: Bool?
        public var channel: Chargebee.Customer.Channel?
        public var activeId: String?
        public var fraudFlag: Chargebee.Customer.FraudFlag?
        public var primaryPaymentSourceId: String?
        public var backupPaymentSourceId: String?
        public var invoiceNotes: String?
        public var businessEntityId: String?
        public var preferredCurrencyCode: String?
        public var isEinvoiceEnabled: Bool?
        public var einvoicingMethod: Chargebee.Customer.EinvoicingMethod?
        public var metaData: JSON?
        public var registeredForGst: Bool?
        public var consolidatedInvoicing: Bool?
        public var customerType: Chargebee.Customer.CustomerType?
        public var businessCustomerWithoutVatNumber: Bool?
        public var clientProfileId: String?
        public var useDefaultHierarchySettings: Bool?
        public var vatNumberPrefix: String?
        public var entityIdentifierScheme: String?
        public var entityIdentifierStandard: String?
        public var billingAddress: Chargebee.Customer.BillingAddress?
        public var referralUrls: [Chargebee.Customer.ReferralUrls]?
        public var contacts: [Chargebee.Customer.Contacts]?
        public var paymentMethod: Chargebee.Customer.PaymentMethod?
        public var balances: [Chargebee.Customer.Balances]?
        public var entityIdentifiers: [Chargebee.Customer.EntityIdentifiers]?
        public var taxProvidersFields: [Chargebee.Customer.TaxProvidersFields]?
        public var relationship: Chargebee.Customer.Relationship?
        public var parentAccountAccess: Chargebee.Customer.ParentAccountAccess?
        public var childAccountAccess: Chargebee.Customer.ChildAccountAccess?
        @Rest
        public var additional: [String: JSON]

        @inline(never)
        public init(
            id: String,
            autoCollection: Chargebee.Customer.AutoCollection,
            netTermDays: Int32,
            allowDirectDebit: Bool,
            createdAt: Int64,
            promotionalCredits: Int64,
            unbilledCharges: Int64,
            refundableCredits: Int64,
            excessPayments: Int64,
            deleted: Bool,
            brandId: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            phone: String? = nil,
            company: String? = nil,
            vatNumber: String? = nil,
            offlinePaymentMethod: Chargebee.Customer.OfflinePaymentMethod? = nil,
            vatNumberValidatedTime: Int64? = nil,
            vatNumberStatus: Chargebee.Customer.VatNumberStatus? = nil,
            isLocationValid: Bool? = nil,
            createdFromIp: String? = nil,
            exemptionDetails: [JSON]? = nil,
            taxability: Chargebee.Customer.Taxability? = nil,
            entityCode: Chargebee.Customer.EntityCode? = nil,
            exemptNumber: String? = nil,
            resourceVersion: Int64? = nil,
            updatedAt: Int64? = nil,
            locale: String? = nil,
            billingDate: Int32? = nil,
            billingMonth: Int32? = nil,
            billingDateMode: Chargebee.Customer.BillingDateMode? = nil,
            billingDayOfWeek: Chargebee.Customer.BillingDayOfWeek? = nil,
            billingDayOfWeekMode: Chargebee.Customer.BillingDayOfWeekMode? = nil,
            piiCleared: Chargebee.Customer.PiiCleared? = nil,
            autoCloseInvoices: Bool? = nil,
            channel: Chargebee.Customer.Channel? = nil,
            activeId: String? = nil,
            fraudFlag: Chargebee.Customer.FraudFlag? = nil,
            primaryPaymentSourceId: String? = nil,
            backupPaymentSourceId: String? = nil,
            invoiceNotes: String? = nil,
            businessEntityId: String? = nil,
            preferredCurrencyCode: String? = nil,
            isEinvoiceEnabled: Bool? = nil,
            einvoicingMethod: Chargebee.Customer.EinvoicingMethod? = nil,
            metaData: JSON? = nil,
            registeredForGst: Bool? = nil,
            consolidatedInvoicing: Bool? = nil,
            customerType: Chargebee.Customer.CustomerType? = nil,
            businessCustomerWithoutVatNumber: Bool? = nil,
            clientProfileId: String? = nil,
            useDefaultHierarchySettings: Bool? = nil,
            vatNumberPrefix: String? = nil,
            entityIdentifierScheme: String? = nil,
            entityIdentifierStandard: String? = nil,
            billingAddress: Chargebee.Customer.BillingAddress? = nil,
            referralUrls: [Chargebee.Customer.ReferralUrls]? = nil,
            contacts: [Chargebee.Customer.Contacts]? = nil,
            paymentMethod: Chargebee.Customer.PaymentMethod? = nil,
            balances: [Chargebee.Customer.Balances]? = nil,
            entityIdentifiers: [Chargebee.Customer.EntityIdentifiers]? = nil,
            taxProvidersFields: [Chargebee.Customer.TaxProvidersFields]? = nil,
            relationship: Chargebee.Customer.Relationship? = nil,
            parentAccountAccess: Chargebee.Customer.ParentAccountAccess? = nil,
            childAccountAccess: Chargebee.Customer.ChildAccountAccess? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.id = id
            self.autoCollection = autoCollection
            self.netTermDays = netTermDays
            self.allowDirectDebit = allowDirectDebit
            self.createdAt = createdAt
            self.promotionalCredits = promotionalCredits
            self.unbilledCharges = unbilledCharges
            self.refundableCredits = refundableCredits
            self.excessPayments = excessPayments
            self.deleted = deleted
            self.brandId = brandId
            self.firstName = firstName
            self.lastName = lastName
            self.email = email
            self.phone = phone
            self.company = company
            self.vatNumber = vatNumber
            self.offlinePaymentMethod = offlinePaymentMethod
            self.vatNumberValidatedTime = vatNumberValidatedTime
            self.vatNumberStatus = vatNumberStatus
            self.isLocationValid = isLocationValid
            self.createdFromIp = createdFromIp
            self.exemptionDetails = exemptionDetails
            self.taxability = taxability
            self.entityCode = entityCode
            self.exemptNumber = exemptNumber
            self.resourceVersion = resourceVersion
            self.updatedAt = updatedAt
            self.locale = locale
            self.billingDate = billingDate
            self.billingMonth = billingMonth
            self.billingDateMode = billingDateMode
            self.billingDayOfWeek = billingDayOfWeek
            self.billingDayOfWeekMode = billingDayOfWeekMode
            self.piiCleared = piiCleared
            self.autoCloseInvoices = autoCloseInvoices
            self.channel = channel
            self.activeId = activeId
            self.fraudFlag = fraudFlag
            self.primaryPaymentSourceId = primaryPaymentSourceId
            self.backupPaymentSourceId = backupPaymentSourceId
            self.invoiceNotes = invoiceNotes
            self.businessEntityId = businessEntityId
            self.preferredCurrencyCode = preferredCurrencyCode
            self.isEinvoiceEnabled = isEinvoiceEnabled
            self.einvoicingMethod = einvoicingMethod
            self.metaData = metaData
            self.registeredForGst = registeredForGst
            self.consolidatedInvoicing = consolidatedInvoicing
            self.customerType = customerType
            self.businessCustomerWithoutVatNumber = businessCustomerWithoutVatNumber
            self.clientProfileId = clientProfileId
            self.useDefaultHierarchySettings = useDefaultHierarchySettings
            self.vatNumberPrefix = vatNumberPrefix
            self.entityIdentifierScheme = entityIdentifierScheme
            self.entityIdentifierStandard = entityIdentifierStandard
            self.billingAddress = billingAddress
            self.referralUrls = referralUrls
            self.contacts = contacts
            self.paymentMethod = paymentMethod
            self.balances = balances
            self.entityIdentifiers = entityIdentifiers
            self.taxProvidersFields = taxProvidersFields
            self.relationship = relationship
            self.parentAccountAccess = parentAccountAccess
            self.childAccountAccess = childAccountAccess
            self.additional = additional
        }
    }
}

extension Chargebee.Customer.AutoCollection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "on": .on
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .on: "on"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension Chargebee.Customer.OfflinePaymentMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "no_preference": .noPreference
            case "cash": .cash
            case "check": .check
            case "bank_transfer": .bankTransfer
            case "ach_credit": .achCredit
            case "sepa_credit": .sepaCredit
            case "boleto": .boleto
            case "us_automated_bank_transfer": .usAutomatedBankTransfer
            case "eu_automated_bank_transfer": .euAutomatedBankTransfer
            case "uk_automated_bank_transfer": .ukAutomatedBankTransfer
            case "jp_automated_bank_transfer": .jpAutomatedBankTransfer
            case "mx_automated_bank_transfer": .mxAutomatedBankTransfer
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noPreference: "no_preference"
        case .cash: "cash"
        case .check: "check"
        case .bankTransfer: "bank_transfer"
        case .achCredit: "ach_credit"
        case .sepaCredit: "sepa_credit"
        case .boleto: "boleto"
        case .usAutomatedBankTransfer: "us_automated_bank_transfer"
        case .euAutomatedBankTransfer: "eu_automated_bank_transfer"
        case .ukAutomatedBankTransfer: "uk_automated_bank_transfer"
        case .jpAutomatedBankTransfer: "jp_automated_bank_transfer"
        case .mxAutomatedBankTransfer: "mx_automated_bank_transfer"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension Chargebee.Customer.VatNumberStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "valid": .valid
            case "invalid": .invalid
            case "not_validated": .notValidated
            case "undetermined": .undetermined
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .valid: "valid"
        case .invalid: "invalid"
        case .notValidated: "not_validated"
        case .undetermined: "undetermined"
        case .other(let value): value
        }
    }
}

extension Chargebee.Customer.Taxability {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "taxable": .taxable
            case "exempt": .exempt
            case "zero_rated": .zeroRated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .taxable: "taxable"
        case .exempt: "exempt"
        case .zeroRated: "zero_rated"
        case .other(let value): value
        }
    }
}

extension Chargebee.Customer.EntityCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "a": .a
            case "b": .b
            case "c": .c
            case "d": .d
            case "e": .e
            case "f": .f
            case "g": .g
            case "h": .h
            case "i": .i
            case "j": .j
            case "k": .k
            case "l": .l
            case "m": .m
            case "n": .n
            case "p": .p
            case "q": .q
            case "r": .r
            case "med1": .med1
            case "med2": .med2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .a: "a"
        case .b: "b"
        case .c: "c"
        case .d: "d"
        case .e: "e"
        case .f: "f"
        case .g: "g"
        case .h: "h"
        case .i: "i"
        case .j: "j"
        case .k: "k"
        case .l: "l"
        case .m: "m"
        case .n: "n"
        case .p: "p"
        case .q: "q"
        case .r: "r"
        case .med1: "med1"
        case .med2: "med2"
        case .other(let value): value
        }
    }
}

extension Chargebee.Customer.BillingDateMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "using_defaults": .usingDefaults
            case "manually_set": .manuallySet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .usingDefaults: "using_defaults"
        case .manuallySet: "manually_set"
        case .other(let value): value
        }
    }
}

extension Chargebee.Customer.BillingDayOfWeek {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sunday": .sunday
            case "monday": .monday
            case "tuesday": .tuesday
            case "wednesday": .wednesday
            case "thursday": .thursday
            case "friday": .friday
            case "saturday": .saturday
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sunday: "sunday"
        case .monday: "monday"
        case .tuesday: "tuesday"
        case .wednesday: "wednesday"
        case .thursday: "thursday"
        case .friday: "friday"
        case .saturday: "saturday"
        case .other(let value): value
        }
    }
}

extension Chargebee.Customer.BillingDayOfWeekMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "using_defaults": .usingDefaults
            case "manually_set": .manuallySet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .usingDefaults: "using_defaults"
        case .manuallySet: "manually_set"
        case .other(let value): value
        }
    }
}

extension Chargebee.Customer.PiiCleared {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "scheduled_for_clear": .scheduledForClear
            case "cleared": .cleared
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .scheduledForClear: "scheduled_for_clear"
        case .cleared: "cleared"
        case .other(let value): value
        }
    }
}

extension Chargebee.Customer.Channel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "web": .web
            case "app_store": .appStore
            case "play_store": .playStore
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .web: "web"
        case .appStore: "app_store"
        case .playStore: "play_store"
        case .other(let value): value
        }
    }
}

extension Chargebee.Customer.FraudFlag {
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

extension Chargebee.Customer.EinvoicingMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "automatic": .automatic
            case "manual": .manual
            case "site_default": .siteDefault
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .automatic: "automatic"
        case .manual: "manual"
        case .siteDefault: "site_default"
        case .other(let value): value
        }
    }
}

extension Chargebee.Customer.CustomerType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "residential": .residential
            case "business": .business
            case "senior_citizen": .seniorCitizen
            case "industrial": .industrial
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .residential: "residential"
        case .business: "business"
        case .seniorCitizen: "senior_citizen"
        case .industrial: "industrial"
        case .other(let value): value
        }
    }
}

extension Chargebee.Customer.BillingAddress.ValidationStatus {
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

extension Chargebee.Customer.BillingAddress {
    public enum ValidationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notValidated
        case valid
        case partiallyValid
        case invalid
        case other(String)
    }
}

extension Chargebee.Customer.ReferralUrls.ReferralSystem {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "referral_candy": .referralCandy
            case "referral_saasquatch": .referralSaasquatch
            case "friendbuy": .friendbuy
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .referralCandy: "referral_candy"
        case .referralSaasquatch: "referral_saasquatch"
        case .friendbuy: "friendbuy"
        case .other(let value): value
        }
    }
}

extension Chargebee.Customer.ReferralUrls {
    public enum ReferralSystem: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case referralCandy
        case referralSaasquatch
        case friendbuy
        case other(String)
    }
}

extension Chargebee.Customer.PaymentMethod.TypeValue {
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

extension Chargebee.Customer.PaymentMethod.Gateway {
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

extension Chargebee.Customer.PaymentMethod.Status {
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

extension Chargebee.Customer.PaymentMethod {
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

extension Chargebee.Customer.PaymentMethod {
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

extension Chargebee.Customer.PaymentMethod {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case valid
        case expiring
        case expired
        case invalid
        case pendingVerification
        case other(String)
    }
}

extension Chargebee.Customer.ParentAccountAccess.PortalEditChildSubscriptions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "yes": .yes
            case "view_only": .viewOnly
            case "no": .no
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .yes: "yes"
        case .viewOnly: "view_only"
        case .no: "no"
        case .other(let value): value
        }
    }
}

extension Chargebee.Customer.ParentAccountAccess.PortalDownloadChildInvoices {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "yes": .yes
            case "view_only": .viewOnly
            case "no": .no
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .yes: "yes"
        case .viewOnly: "view_only"
        case .no: "no"
        case .other(let value): value
        }
    }
}

extension Chargebee.Customer.ParentAccountAccess {
    public enum PortalEditChildSubscriptions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case yes
        case viewOnly
        case no
        case other(String)
    }
}

extension Chargebee.Customer.ParentAccountAccess {
    public enum PortalDownloadChildInvoices: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case yes
        case viewOnly
        case no
        case other(String)
    }
}

extension Chargebee.Customer.ChildAccountAccess.PortalEditSubscriptions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "yes": .yes
            case "view_only": .viewOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .yes: "yes"
        case .viewOnly: "view_only"
        case .other(let value): value
        }
    }
}

extension Chargebee.Customer.ChildAccountAccess.PortalDownloadInvoices {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "yes": .yes
            case "view_only": .viewOnly
            case "no": .no
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .yes: "yes"
        case .viewOnly: "view_only"
        case .no: "no"
        case .other(let value): value
        }
    }
}

extension Chargebee.Customer.ChildAccountAccess {
    public enum PortalEditSubscriptions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case yes
        case viewOnly
        case other(String)
    }
}

extension Chargebee.Customer.ChildAccountAccess {
    public enum PortalDownloadInvoices: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case yes
        case viewOnly
        case no
        case other(String)
    }
}

extension Chargebee.Customer {
    public enum AutoCollection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Chargebee.Customer {
    public enum OfflinePaymentMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noPreference
        case cash
        case check
        case bankTransfer
        case achCredit
        case sepaCredit
        case boleto
        case usAutomatedBankTransfer
        case euAutomatedBankTransfer
        case ukAutomatedBankTransfer
        case jpAutomatedBankTransfer
        case mxAutomatedBankTransfer
        case custom
        case other(String)
    }
}

extension Chargebee.Customer {
    public enum VatNumberStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case valid
        case invalid
        case notValidated
        case undetermined
        case other(String)
    }
}

extension Chargebee.Customer {
    public enum Taxability: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case taxable
        case exempt
        case zeroRated
        case other(String)
    }
}

extension Chargebee.Customer {
    public enum EntityCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case a
        case b
        case c
        case d
        case e
        case f
        case g
        case h
        case i
        case j
        case k
        case l
        case m
        case n
        case p
        case q
        case r
        case med1
        case med2
        case other(String)
    }
}

extension Chargebee.Customer {
    public enum BillingDateMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case usingDefaults
        case manuallySet
        case other(String)
    }
}

extension Chargebee.Customer {
    public enum BillingDayOfWeek: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sunday
        case monday
        case tuesday
        case wednesday
        case thursday
        case friday
        case saturday
        case other(String)
    }
}

extension Chargebee.Customer {
    public enum BillingDayOfWeekMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case usingDefaults
        case manuallySet
        case other(String)
    }
}

extension Chargebee.Customer {
    public enum PiiCleared: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case scheduledForClear
        case cleared
        case other(String)
    }
}

extension Chargebee.Customer {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case web
        case appStore
        case playStore
        case other(String)
    }
}

extension Chargebee.Customer {
    public enum FraudFlag: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case safe
        case suspicious
        case fraudulent
        case other(String)
    }
}

extension Chargebee.Customer {
    public enum EinvoicingMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case manual
        case siteDefault
        case other(String)
    }
}

extension Chargebee.Customer {
    public enum CustomerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case residential
        case business
        case seniorCitizen
        case industrial
        case other(String)
    }
}

extension Chargebee.Customer {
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
        public var validationStatus: Chargebee.Customer.BillingAddress.ValidationStatus?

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
            validationStatus: Chargebee.Customer.BillingAddress.ValidationStatus? = nil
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

extension Chargebee.Customer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReferralUrls: Hashable, Sendable, JSON.Coded {
        public var referralSharingUrl: String
        public var createdAt: Int64
        public var updatedAt: Int64
        public var referralCampaignId: String
        public var referralAccountId: String
        public var referralSystem: Chargebee.Customer.ReferralUrls.ReferralSystem
        public var externalCustomerId: String?
        public var referralExternalCampaignId: String?

        public init(
            referralSharingUrl: String,
            createdAt: Int64,
            updatedAt: Int64,
            referralCampaignId: String,
            referralAccountId: String,
            referralSystem: Chargebee.Customer.ReferralUrls.ReferralSystem,
            externalCustomerId: String? = nil,
            referralExternalCampaignId: String? = nil
        ) {
            self.referralSharingUrl = referralSharingUrl
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.referralCampaignId = referralCampaignId
            self.referralAccountId = referralAccountId
            self.referralSystem = referralSystem
            self.externalCustomerId = externalCustomerId
            self.referralExternalCampaignId = referralExternalCampaignId
        }
    }
}

extension Chargebee.Customer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contacts: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var enabled: Bool
        public var sendAccountEmail: Bool
        public var sendBillingEmail: Bool
        public var firstName: String?
        public var lastName: String?
        public var phone: String?
        public var label: String?

        public init(
            id: String,
            email: Coder::Coder.Text<Email::Email.Address>,
            enabled: Bool,
            sendAccountEmail: Bool,
            sendBillingEmail: Bool,
            firstName: String? = nil,
            lastName: String? = nil,
            phone: String? = nil,
            label: String? = nil
        ) {
            self.id = id
            self.email = email
            self.enabled = enabled
            self.sendAccountEmail = sendAccountEmail
            self.sendBillingEmail = sendBillingEmail
            self.firstName = firstName
            self.lastName = lastName
            self.phone = phone
            self.label = label
        }
    }
}

extension Chargebee.Customer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethod: Hashable, Sendable, JSON.Coded {
        public var type: Chargebee.Customer.PaymentMethod.TypeValue
        public var gateway: Chargebee.Customer.PaymentMethod.Gateway
        public var status: Chargebee.Customer.PaymentMethod.Status
        public var referenceId: String
        public var gatewayAccountId: String?

        public init(
            type: Chargebee.Customer.PaymentMethod.TypeValue,
            gateway: Chargebee.Customer.PaymentMethod.Gateway,
            status: Chargebee.Customer.PaymentMethod.Status,
            referenceId: String,
            gatewayAccountId: String? = nil
        ) {
            self.type = type
            self.gateway = gateway
            self.status = status
            self.referenceId = referenceId
            self.gatewayAccountId = gatewayAccountId
        }
    }
}

extension Chargebee.Customer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Balances: Hashable, Sendable, JSON.Coded {
        public var promotionalCredits: Int64
        public var excessPayments: Int64
        public var refundableCredits: Int64
        public var unbilledCharges: Int64
        public var currencyCode: String
        public var businessEntityId: String?

        public init(promotionalCredits: Int64, excessPayments: Int64, refundableCredits: Int64, unbilledCharges: Int64, currencyCode: String, businessEntityId: String? = nil) {
            self.promotionalCredits = promotionalCredits
            self.excessPayments = excessPayments
            self.refundableCredits = refundableCredits
            self.unbilledCharges = unbilledCharges
            self.currencyCode = currencyCode
            self.businessEntityId = businessEntityId
        }
    }
}

extension Chargebee.Customer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityIdentifiers: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var scheme: String
        public var value: String?
        public var standard: String?

        public init(id: String, scheme: String, value: String? = nil, standard: String? = nil) {
            self.id = id
            self.scheme = scheme
            self.value = value
            self.standard = standard
        }
    }
}

extension Chargebee.Customer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxProvidersFields: Hashable, Sendable, JSON.Coded {
        public var providerName: String
        public var fieldId: String
        public var fieldValue: String

        public init(providerName: String, fieldId: String, fieldValue: String) {
            self.providerName = providerName
            self.fieldId = fieldId
            self.fieldValue = fieldValue
        }
    }
}

extension Chargebee.Customer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Relationship: Hashable, Sendable, JSON.Coded {
        public var paymentOwnerId: String
        public var invoiceOwnerId: String
        public var parentId: String?

        public init(paymentOwnerId: String, invoiceOwnerId: String, parentId: String? = nil) {
            self.paymentOwnerId = paymentOwnerId
            self.invoiceOwnerId = invoiceOwnerId
            self.parentId = parentId
        }
    }
}

extension Chargebee.Customer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ParentAccountAccess: Hashable, Sendable, JSON.Coded {
        public var sendSubscriptionEmails: Bool
        public var sendInvoiceEmails: Bool
        public var sendPaymentEmails: Bool
        public var portalEditChildSubscriptions: Chargebee.Customer.ParentAccountAccess.PortalEditChildSubscriptions?
        public var portalDownloadChildInvoices: Chargebee.Customer.ParentAccountAccess.PortalDownloadChildInvoices?

        public init(
            sendSubscriptionEmails: Bool,
            sendInvoiceEmails: Bool,
            sendPaymentEmails: Bool,
            portalEditChildSubscriptions: Chargebee.Customer.ParentAccountAccess.PortalEditChildSubscriptions? = nil,
            portalDownloadChildInvoices: Chargebee.Customer.ParentAccountAccess.PortalDownloadChildInvoices? = nil
        ) {
            self.sendSubscriptionEmails = sendSubscriptionEmails
            self.sendInvoiceEmails = sendInvoiceEmails
            self.sendPaymentEmails = sendPaymentEmails
            self.portalEditChildSubscriptions = portalEditChildSubscriptions
            self.portalDownloadChildInvoices = portalDownloadChildInvoices
        }
    }
}

extension Chargebee.Customer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChildAccountAccess: Hashable, Sendable, JSON.Coded {
        public var sendSubscriptionEmails: Bool
        public var sendInvoiceEmails: Bool
        public var sendPaymentEmails: Bool
        public var portalEditSubscriptions: Chargebee.Customer.ChildAccountAccess.PortalEditSubscriptions?
        public var portalDownloadInvoices: Chargebee.Customer.ChildAccountAccess.PortalDownloadInvoices?

        public init(
            sendSubscriptionEmails: Bool,
            sendInvoiceEmails: Bool,
            sendPaymentEmails: Bool,
            portalEditSubscriptions: Chargebee.Customer.ChildAccountAccess.PortalEditSubscriptions? = nil,
            portalDownloadInvoices: Chargebee.Customer.ChildAccountAccess.PortalDownloadInvoices? = nil
        ) {
            self.sendSubscriptionEmails = sendSubscriptionEmails
            self.sendInvoiceEmails = sendInvoiceEmails
            self.sendPaymentEmails = sendPaymentEmails
            self.portalEditSubscriptions = portalEditSubscriptions
            self.portalDownloadInvoices = portalDownloadInvoices
        }
    }
}
