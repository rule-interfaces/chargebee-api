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

extension ChargebeeContracts3.Invoices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CreateForChargeItemsAndCharges: CreateForChargeItemsAndCharges.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.CreateHeaders,
                _ request: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Reply.Create
        }
    }
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges: HTTP.Interface {}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/invoices/create_for_charge_items_and_charges"
        HTTP.Header.record(ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.self)
    }
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges {
    public enum Request {}
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request {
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

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var customerId: String?
        public var subscriptionId: String?
        public var currencyCode: String?
        public var invoiceNote: String?
        public var removeGeneralNote: Bool?
        public var poNumber: String?
        public var couponIds: [String]?
        public var authorizationTransactionId: String?
        public var paymentSourceId: String?
        public var autoCollection: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.AutoCollection?
        public var netTermDays: Int32?
        public var offlinePaymentMethod: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.OfflinePaymentMethod?
        public var invoiceDate: Int64?
        public var createPendingInvoice: Bool?
        public var tokenId: String?
        public var replacePrimaryPaymentSource: Bool?
        public var retainPaymentSource: Bool?
        public var paymentInitiator: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.PaymentInitiator?
        public var shippingAddress: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.ShippingAddress?
        public var statementDescriptor: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.StatementDescriptor?
        public var card: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.Card?
        public var bankAccount: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.BankAccount?
        public var paymentMethod: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.PaymentMethod?
        public var paymentIntent: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.PaymentIntent?
        public var itemPrices: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.ItemPrices?
        public var itemTiers: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.ItemTiers?
        public var charges: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.Charges?
        public var notesToRemove: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.NotesToRemove?
        public var taxProvidersFields: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.TaxProvidersFields?
        public var discounts: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.Discounts?
        @Remaining
        public var additional: [String: String]

        @inline(never)
        public init(
            customerId: String? = nil,
            subscriptionId: String? = nil,
            currencyCode: String? = nil,
            invoiceNote: String? = nil,
            removeGeneralNote: Bool? = nil,
            poNumber: String? = nil,
            couponIds: [String]? = nil,
            authorizationTransactionId: String? = nil,
            paymentSourceId: String? = nil,
            autoCollection: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.AutoCollection? = nil,
            netTermDays: Int32? = nil,
            offlinePaymentMethod: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.OfflinePaymentMethod? = nil,
            invoiceDate: Int64? = nil,
            createPendingInvoice: Bool? = nil,
            tokenId: String? = nil,
            replacePrimaryPaymentSource: Bool? = nil,
            retainPaymentSource: Bool? = nil,
            paymentInitiator: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.PaymentInitiator? = nil,
            shippingAddress: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.ShippingAddress? = nil,
            statementDescriptor: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.StatementDescriptor? = nil,
            card: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.Card? = nil,
            bankAccount: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.BankAccount? = nil,
            paymentMethod: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.PaymentMethod? = nil,
            paymentIntent: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.PaymentIntent? = nil,
            itemPrices: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.ItemPrices? = nil,
            itemTiers: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.ItemTiers? = nil,
            charges: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.Charges? = nil,
            notesToRemove: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.NotesToRemove? = nil,
            taxProvidersFields: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.TaxProvidersFields? = nil,
            discounts: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.Discounts? = nil,
            additional: [String: String] = [:]
        ) {
            self.customerId = customerId
            self.subscriptionId = subscriptionId
            self.currencyCode = currencyCode
            self.invoiceNote = invoiceNote
            self.removeGeneralNote = removeGeneralNote
            self.poNumber = poNumber
            self.couponIds = couponIds
            self.authorizationTransactionId = authorizationTransactionId
            self.paymentSourceId = paymentSourceId
            self.autoCollection = autoCollection
            self.netTermDays = netTermDays
            self.offlinePaymentMethod = offlinePaymentMethod
            self.invoiceDate = invoiceDate
            self.createPendingInvoice = createPendingInvoice
            self.tokenId = tokenId
            self.replacePrimaryPaymentSource = replacePrimaryPaymentSource
            self.retainPaymentSource = retainPaymentSource
            self.paymentInitiator = paymentInitiator
            self.shippingAddress = shippingAddress
            self.statementDescriptor = statementDescriptor
            self.card = card
            self.bankAccount = bankAccount
            self.paymentMethod = paymentMethod
            self.paymentIntent = paymentIntent
            self.itemPrices = itemPrices
            self.itemTiers = itemTiers
            self.charges = charges
            self.notesToRemove = notesToRemove
            self.taxProvidersFields = taxProvidersFields
            self.discounts = discounts
            self.additional = additional
        }
    }
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges {
    public enum Reply {}
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var invoice: Chargebee.Invoice

        @inline(never)
        public init(invoice: Chargebee.Invoice) {
            self.invoice = invoice
        }
    }
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.CreateHeaders {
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

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.CreateHeaders {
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

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.AutoCollection {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.OfflinePaymentMethod {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.PaymentInitiator {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.ShippingAddress.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.ShippingAddress {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.Card.PreferredScheme {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.Card {
    public enum PreferredScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cartesBancaires = "cartes_bancaires"
        case mastercard
        case visa
        case dankort
    }
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.BankAccount.AccountType {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.BankAccount.AccountHolderType {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.BankAccount.EcheckType {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.BankAccount {
    public enum AccountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case checking
        case savings
        case businessChecking = "business_checking"
        case current
    }
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.BankAccount {
    public enum AccountHolderType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case individual
        case company
    }
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.BankAccount {
    public enum EcheckType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case ppd
        case ccd
    }
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.PaymentMethod.TypeValue {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.PaymentMethod {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case card
        case paypalExpressCheckout = "paypal_express_checkout"
        case amazonPayments = "amazon_payments"
        case directDebit = "direct_debit"
        case generic
        case alipay
        case unionpay
        case applePay = "apple_pay"
        case wechatPay = "wechat_pay"
        case ideal
        case googlePay = "google_pay"
        case sofort
        case bancontact
        case giropay
        case dotpay
        case upi
        case netbankingEmandates = "netbanking_emandates"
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
        case twint
        case goPay = "go_pay"
        case grabPay = "grab_pay"
        case payCo = "pay_co"
        case afterPay = "after_pay"
        case swish
        case payme
        case pix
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

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.PaymentIntent.PaymentMethodType {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.PaymentIntent {
    public enum PaymentMethodType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case card
        case ideal
        case sofort
        case bancontact
        case googlePay = "google_pay"
        case dotpay
        case giropay
        case applePay = "apple_pay"
        case upi
        case netbankingEmandates = "netbanking_emandates"
        case paypalExpressCheckout = "paypal_express_checkout"
        case directDebit = "direct_debit"
        case boleto
        case venmo
        case amazonPayments = "amazon_payments"
        case payTo = "pay_to"
        case fasterPayments = "faster_payments"
        case sepaInstantTransfer = "sepa_instant_transfer"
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
        case wechatPay = "wechat_pay"
        case alipay
        case twint
        case goPay = "go_pay"
        case grabPay = "grab_pay"
        case payCo = "pay_co"
        case afterPay = "after_pay"
        case swish
        case payme
        case pix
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

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.ItemTiers.PricingType {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.ItemTiers {
    public enum PricingType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case perUnit = "per_unit"
        case flatFee = "flat_fee"
        case package
    }
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.Charges.AvalaraSaleType {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.Charges {
    public enum AvalaraSaleType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case wholesale
        case retail
        case consumed
        case vendorUse = "vendor_use"
    }
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.NotesToRemove.EntityType {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.NotesToRemove {
    public enum EntityType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case customer
        case subscription
        case coupon
        case planItemPrice = "plan_item_price"
        case addonItemPrice = "addon_item_price"
        case chargeItemPrice = "charge_item_price"
    }
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.Discounts.ApplyOn {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.Discounts {
    public enum ApplyOn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoiceAmount = "invoice_amount"
        case specificItemPrice = "specific_item_price"
    }
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create {
    public enum AutoCollection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case on
        case off
    }
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create {
    public enum OfflinePaymentMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case noPreference = "no_preference"
        case cash
        case check
        case bankTransfer = "bank_transfer"
        case achCredit = "ach_credit"
        case sepaCredit = "sepa_credit"
        case boleto
        case usAutomatedBankTransfer = "us_automated_bank_transfer"
        case euAutomatedBankTransfer = "eu_automated_bank_transfer"
        case ukAutomatedBankTransfer = "uk_automated_bank_transfer"
        case jpAutomatedBankTransfer = "jp_automated_bank_transfer"
        case mxAutomatedBankTransfer = "mx_automated_bank_transfer"
        case custom
    }
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create {
    public enum PaymentInitiator: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case customer
        case merchant
    }
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create {
    @Form(keys: .snake)
    public struct ShippingAddress: Hashable, Sendable, Form.Coded {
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
        public var zip: String?
        public var country: String?
        public var validationStatus: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.ShippingAddress.ValidationStatus?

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
            zip: String? = nil,
            country: String? = nil,
            validationStatus: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.ShippingAddress.ValidationStatus? = nil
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
            self.zip = zip
            self.country = country
            self.validationStatus = validationStatus
        }
    }
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create {
    @Form(keys: .snake)
    public struct StatementDescriptor: Hashable, Sendable, Form.Coded {
        public var descriptor: String?

        public init(descriptor: String? = nil) {
            self.descriptor = descriptor
        }
    }
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create {
    @Form(keys: .snake)
    public struct Card: Hashable, Sendable, Form.Coded {
        public var gatewayAccountId: String?
        public var firstName: String?
        public var lastName: String?
        public var number: String?
        public var expiryMonth: Int32?
        public var expiryYear: Int32?
        public var cvv: String?
        public var preferredScheme: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.Card.PreferredScheme?
        public var billingAddr1: String?
        public var billingAddr2: String?
        public var billingCity: String?
        public var billingStateCode: String?
        public var billingState: String?
        public var billingZip: String?
        public var billingCountry: String?
        public var additionalInformation: String?

        public init(
            gatewayAccountId: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            number: String? = nil,
            expiryMonth: Int32? = nil,
            expiryYear: Int32? = nil,
            cvv: String? = nil,
            preferredScheme: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.Card.PreferredScheme? = nil,
            billingAddr1: String? = nil,
            billingAddr2: String? = nil,
            billingCity: String? = nil,
            billingStateCode: String? = nil,
            billingState: String? = nil,
            billingZip: String? = nil,
            billingCountry: String? = nil,
            additionalInformation: String? = nil
        ) {
            self.gatewayAccountId = gatewayAccountId
            self.firstName = firstName
            self.lastName = lastName
            self.number = number
            self.expiryMonth = expiryMonth
            self.expiryYear = expiryYear
            self.cvv = cvv
            self.preferredScheme = preferredScheme
            self.billingAddr1 = billingAddr1
            self.billingAddr2 = billingAddr2
            self.billingCity = billingCity
            self.billingStateCode = billingStateCode
            self.billingState = billingState
            self.billingZip = billingZip
            self.billingCountry = billingCountry
            self.additionalInformation = additionalInformation
        }
    }
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create {
    @Form(keys: .snake)
    public struct BankAccount: Hashable, Sendable, Form.Coded {
        public var gatewayAccountId: String?
        public var iban: String?
        public var firstName: String?
        public var lastName: String?
        public var company: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var phone: String?
        public var bankName: String?
        public var accountNumber: String?
        public var routingNumber: String?
        public var bankCode: String?
        public var accountType: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.BankAccount.AccountType?
        public var accountHolderType: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.BankAccount.AccountHolderType?
        public var echeckType: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.BankAccount.EcheckType?
        public var issuingCountry: String?
        public var swedishIdentityNumber: String?
        public var billingAddress: String?

        public init(
            gatewayAccountId: String? = nil,
            iban: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            company: String? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            phone: String? = nil,
            bankName: String? = nil,
            accountNumber: String? = nil,
            routingNumber: String? = nil,
            bankCode: String? = nil,
            accountType: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.BankAccount.AccountType? = nil,
            accountHolderType: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.BankAccount.AccountHolderType? = nil,
            echeckType: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.BankAccount.EcheckType? = nil,
            issuingCountry: String? = nil,
            swedishIdentityNumber: String? = nil,
            billingAddress: String? = nil
        ) {
            self.gatewayAccountId = gatewayAccountId
            self.iban = iban
            self.firstName = firstName
            self.lastName = lastName
            self.company = company
            self.email = email
            self.phone = phone
            self.bankName = bankName
            self.accountNumber = accountNumber
            self.routingNumber = routingNumber
            self.bankCode = bankCode
            self.accountType = accountType
            self.accountHolderType = accountHolderType
            self.echeckType = echeckType
            self.issuingCountry = issuingCountry
            self.swedishIdentityNumber = swedishIdentityNumber
            self.billingAddress = billingAddress
        }
    }
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create {
    @Form(keys: .snake)
    public struct PaymentMethod: Hashable, Sendable, Form.Coded {
        public var type: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.PaymentMethod.TypeValue?
        public var gatewayAccountId: String?
        public var referenceId: String?
        public var tmpToken: String?
        public var issuingCountry: String?
        public var additionalInformation: String?

        public init(
            type: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.PaymentMethod.TypeValue? = nil,
            gatewayAccountId: String? = nil,
            referenceId: String? = nil,
            tmpToken: String? = nil,
            issuingCountry: String? = nil,
            additionalInformation: String? = nil
        ) {
            self.type = type
            self.gatewayAccountId = gatewayAccountId
            self.referenceId = referenceId
            self.tmpToken = tmpToken
            self.issuingCountry = issuingCountry
            self.additionalInformation = additionalInformation
        }
    }
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create {
    @Form(keys: .snake)
    public struct PaymentIntent: Hashable, Sendable, Form.Coded {
        public var id: String?
        public var gatewayAccountId: String?
        public var gwToken: String?
        public var paymentMethodType: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.PaymentIntent.PaymentMethodType?
        public var referenceId: String?
        public var additionalInformation: String?

        public init(
            id: String? = nil,
            gatewayAccountId: String? = nil,
            gwToken: String? = nil,
            paymentMethodType: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.PaymentIntent.PaymentMethodType? = nil,
            referenceId: String? = nil,
            additionalInformation: String? = nil
        ) {
            self.id = id
            self.gatewayAccountId = gatewayAccountId
            self.gwToken = gwToken
            self.paymentMethodType = paymentMethodType
            self.referenceId = referenceId
            self.additionalInformation = additionalInformation
        }
    }
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create {
    @Form(keys: .snake)
    public struct ItemPrices: Hashable, Sendable, Form.Coded {
        public var itemPriceId: [String]?
        public var quantity: [Int32]?
        public var quantityInDecimal: [String]?
        public var unitPrice: [Int64]?
        public var unitPriceInDecimal: [String]?
        public var dateFrom: [Int64]?
        public var dateTo: [Int64]?
        public var description: [String]?
        public var entityDescription: [String]?

        public init(
            itemPriceId: [String]? = nil,
            quantity: [Int32]? = nil,
            quantityInDecimal: [String]? = nil,
            unitPrice: [Int64]? = nil,
            unitPriceInDecimal: [String]? = nil,
            dateFrom: [Int64]? = nil,
            dateTo: [Int64]? = nil,
            description: [String]? = nil,
            entityDescription: [String]? = nil
        ) {
            self.itemPriceId = itemPriceId
            self.quantity = quantity
            self.quantityInDecimal = quantityInDecimal
            self.unitPrice = unitPrice
            self.unitPriceInDecimal = unitPriceInDecimal
            self.dateFrom = dateFrom
            self.dateTo = dateTo
            self.description = description
            self.entityDescription = entityDescription
        }
    }
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create {
    @Form(keys: .snake)
    public struct ItemTiers: Hashable, Sendable, Form.Coded {
        public var itemPriceId: [String]?
        public var startingUnit: [Int32]?
        public var endingUnit: [Int32]?
        public var price: [Int64]?
        public var startingUnitInDecimal: [String]?
        public var endingUnitInDecimal: [String]?
        public var priceInDecimal: [String]?
        public var pricingType: [ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.ItemTiers.PricingType]?
        public var packageSize: [Int32]?

        public init(
            itemPriceId: [String]? = nil,
            startingUnit: [Int32]? = nil,
            endingUnit: [Int32]? = nil,
            price: [Int64]? = nil,
            startingUnitInDecimal: [String]? = nil,
            endingUnitInDecimal: [String]? = nil,
            priceInDecimal: [String]? = nil,
            pricingType: [ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.ItemTiers.PricingType]? = nil,
            packageSize: [Int32]? = nil
        ) {
            self.itemPriceId = itemPriceId
            self.startingUnit = startingUnit
            self.endingUnit = endingUnit
            self.price = price
            self.startingUnitInDecimal = startingUnitInDecimal
            self.endingUnitInDecimal = endingUnitInDecimal
            self.priceInDecimal = priceInDecimal
            self.pricingType = pricingType
            self.packageSize = packageSize
        }
    }
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create {
    @Form(keys: .snake)
    public struct Charges: Hashable, Sendable, Form.Coded {
        public var entityDescription: [String]?
        public var amount: [Int64]?
        public var amountInDecimal: [String]?
        public var description: [String]?
        public var taxable: [Bool]?
        public var taxProfileId: [String]?
        public var avalaraTaxCode: [String]?
        public var hsnCode: [String]?
        public var taxjarProductCode: [String]?
        public var avalaraSaleType: [ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.Charges.AvalaraSaleType]?
        public var avalaraTransactionType: [Int32]?
        public var avalaraServiceType: [Int32]?
        public var dateFrom: [Int64]?
        public var dateTo: [Int64]?

        public init(
            entityDescription: [String]? = nil,
            amount: [Int64]? = nil,
            amountInDecimal: [String]? = nil,
            description: [String]? = nil,
            taxable: [Bool]? = nil,
            taxProfileId: [String]? = nil,
            avalaraTaxCode: [String]? = nil,
            hsnCode: [String]? = nil,
            taxjarProductCode: [String]? = nil,
            avalaraSaleType: [ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.Charges.AvalaraSaleType]? = nil,
            avalaraTransactionType: [Int32]? = nil,
            avalaraServiceType: [Int32]? = nil,
            dateFrom: [Int64]? = nil,
            dateTo: [Int64]? = nil
        ) {
            self.entityDescription = entityDescription
            self.amount = amount
            self.amountInDecimal = amountInDecimal
            self.description = description
            self.taxable = taxable
            self.taxProfileId = taxProfileId
            self.avalaraTaxCode = avalaraTaxCode
            self.hsnCode = hsnCode
            self.taxjarProductCode = taxjarProductCode
            self.avalaraSaleType = avalaraSaleType
            self.avalaraTransactionType = avalaraTransactionType
            self.avalaraServiceType = avalaraServiceType
            self.dateFrom = dateFrom
            self.dateTo = dateTo
        }
    }
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create {
    @Form(keys: .snake)
    public struct NotesToRemove: Hashable, Sendable, Form.Coded {
        public var entityType: [ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.NotesToRemove.EntityType]?
        public var entityId: [String]?

        public init(entityType: [ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.NotesToRemove.EntityType]? = nil, entityId: [String]? = nil) {
            self.entityType = entityType
            self.entityId = entityId
        }
    }
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create {
    @Form(keys: .snake)
    public struct TaxProvidersFields: Hashable, Sendable, Form.Coded {
        public var providerName: [String]?
        public var fieldId: [String]?
        public var fieldValue: [String]?

        public init(providerName: [String]? = nil, fieldId: [String]? = nil, fieldValue: [String]? = nil) {
            self.providerName = providerName
            self.fieldId = fieldId
            self.fieldValue = fieldValue
        }
    }
}

extension ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var applyOn: [ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.Discounts.ApplyOn]
        public var percentage: [Double]?
        public var amount: [Int64]?
        public var quantity: [Int32]?
        public var itemPriceId: [String]?

        public init(
            applyOn: [ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.Discounts.ApplyOn],
            percentage: [Double]? = nil,
            amount: [Int64]? = nil,
            quantity: [Int32]? = nil,
            itemPriceId: [String]? = nil
        ) {
            self.applyOn = applyOn
            self.percentage = percentage
            self.amount = amount
            self.quantity = quantity
            self.itemPriceId = itemPriceId
        }
    }
}
