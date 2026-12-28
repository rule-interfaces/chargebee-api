public import Chargebee_Types
public import Chargebee_Types_2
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

extension ChargebeeContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Purchases: Purchases.Interface, Sendable {
        public protocol Interface {
            var estimate: ChargebeeContracts7.Purchases.Estimate { get }
            func create(
                _ headers: ChargebeeContracts7.Purchases.Request.CreateHeaders,
                _ request: ChargebeeContracts7.Purchases.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Purchases.Reply.Create
        }
    }
}

extension ChargebeeContracts7.Purchases: HTTP.Interface {}

extension ChargebeeContracts7.Purchases.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/purchases"
        HTTP.Header.record(ChargebeeContracts7.Purchases.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts7.Purchases.Request.Create.self)
    }
}

extension ChargebeeContracts7.Purchases {
    public enum Request {}
}

extension ChargebeeContracts7.Purchases.Request {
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

extension ChargebeeContracts7.Purchases.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var customerId: String
        public var paymentSourceId: String?
        public var replacePrimaryPaymentSource: Bool?
        public var invoiceInfo: ChargebeeContracts7.Purchases.Request.Create.InvoiceInfo?
        public var paymentSchedule: ChargebeeContracts7.Purchases.Request.Create.PaymentSchedule?
        public var statementDescriptor: ChargebeeContracts7.Purchases.Request.Create.StatementDescriptor?
        public var paymentIntent: ChargebeeContracts7.Purchases.Request.Create.PaymentIntent?
        public var purchaseItems: ChargebeeContracts7.Purchases.Request.Create.PurchaseItems?
        public var itemTiers: ChargebeeContracts7.Purchases.Request.Create.ItemTiers?
        public var shippingAddresses: ChargebeeContracts7.Purchases.Request.Create.ShippingAddresses?
        public var discounts: ChargebeeContracts7.Purchases.Request.Create.Discounts?
        public var subscriptionInfo: ChargebeeContracts7.Purchases.Request.Create.SubscriptionInfo?
        public var contractTerms: ChargebeeContracts7.Purchases.Request.Create.ContractTerms?

        @inline(never)
        public init(
            customerId: String,
            paymentSourceId: String? = nil,
            replacePrimaryPaymentSource: Bool? = nil,
            invoiceInfo: ChargebeeContracts7.Purchases.Request.Create.InvoiceInfo? = nil,
            paymentSchedule: ChargebeeContracts7.Purchases.Request.Create.PaymentSchedule? = nil,
            statementDescriptor: ChargebeeContracts7.Purchases.Request.Create.StatementDescriptor? = nil,
            paymentIntent: ChargebeeContracts7.Purchases.Request.Create.PaymentIntent? = nil,
            purchaseItems: ChargebeeContracts7.Purchases.Request.Create.PurchaseItems? = nil,
            itemTiers: ChargebeeContracts7.Purchases.Request.Create.ItemTiers? = nil,
            shippingAddresses: ChargebeeContracts7.Purchases.Request.Create.ShippingAddresses? = nil,
            discounts: ChargebeeContracts7.Purchases.Request.Create.Discounts? = nil,
            subscriptionInfo: ChargebeeContracts7.Purchases.Request.Create.SubscriptionInfo? = nil,
            contractTerms: ChargebeeContracts7.Purchases.Request.Create.ContractTerms? = nil
        ) {
            self.customerId = customerId
            self.paymentSourceId = paymentSourceId
            self.replacePrimaryPaymentSource = replacePrimaryPaymentSource
            self.invoiceInfo = invoiceInfo
            self.paymentSchedule = paymentSchedule
            self.statementDescriptor = statementDescriptor
            self.paymentIntent = paymentIntent
            self.purchaseItems = purchaseItems
            self.itemTiers = itemTiers
            self.shippingAddresses = shippingAddresses
            self.discounts = discounts
            self.subscriptionInfo = subscriptionInfo
            self.contractTerms = contractTerms
        }
    }
}

extension ChargebeeContracts7.Purchases {
    public enum Reply {}
}

extension ChargebeeContracts7.Purchases.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var purchase: Chargebee.Purchase

        public init(purchase: Chargebee.Purchase) {
            self.purchase = purchase
        }
    }
}

extension ChargebeeContracts7.Purchases.Request.CreateHeaders {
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

extension ChargebeeContracts7.Purchases.Request.CreateHeaders {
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

extension ChargebeeContracts7.Purchases.Request.Create.PaymentIntent.PaymentMethodType {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.Purchases.Request.Create.PaymentIntent {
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

extension ChargebeeContracts7.Purchases.Request.Create.ShippingAddresses.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.Purchases.Request.Create.ShippingAddresses {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts7.Purchases.Request.Create.ContractTerms.ActionAtTermEnd {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.Purchases.Request.Create.ContractTerms {
    public enum ActionAtTermEnd: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case renew
        case evergreen
        case cancel
        case renewOnce = "renew_once"
    }
}

extension ChargebeeContracts7.Purchases.Request.Create {
    @Form(keys: .snake)
    public struct InvoiceInfo: Hashable, Sendable, Form.Coded {
        public var poNumber: String?
        public var notes: String?

        public init(poNumber: String? = nil, notes: String? = nil) {
            self.poNumber = poNumber
            self.notes = notes
        }
    }
}

extension ChargebeeContracts7.Purchases.Request.Create {
    @Form(keys: .snake)
    public struct PaymentSchedule: Hashable, Sendable, Form.Coded {
        public var schemeId: String?
        public var amount: Int64?

        public init(schemeId: String? = nil, amount: Int64? = nil) {
            self.schemeId = schemeId
            self.amount = amount
        }
    }
}

extension ChargebeeContracts7.Purchases.Request.Create {
    @Form(keys: .snake)
    public struct StatementDescriptor: Hashable, Sendable, Form.Coded {
        public var descriptor: String?

        public init(descriptor: String? = nil) {
            self.descriptor = descriptor
        }
    }
}

extension ChargebeeContracts7.Purchases.Request.Create {
    @Form(keys: .snake)
    public struct PaymentIntent: Hashable, Sendable, Form.Coded {
        public var id: String?
        public var gatewayAccountId: String?
        public var gwToken: String?
        public var paymentMethodType: ChargebeeContracts7.Purchases.Request.Create.PaymentIntent.PaymentMethodType?
        public var referenceId: String?
        public var additionalInformation: String?

        public init(
            id: String? = nil,
            gatewayAccountId: String? = nil,
            gwToken: String? = nil,
            paymentMethodType: ChargebeeContracts7.Purchases.Request.Create.PaymentIntent.PaymentMethodType? = nil,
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

extension ChargebeeContracts7.Purchases.Request.Create {
    @Form(keys: .snake)
    public struct PurchaseItems: Hashable, Sendable, Form.Coded {
        public var index: [Int32]
        public var itemPriceId: [String]
        public var quantity: [Int32]?
        public var unitAmount: [Int32]?
        public var unitAmountInDecimal: [String]?
        public var quantityInDecimal: [String]?
        public var trialEnd: [Int64]?

        public init(
            index: [Int32],
            itemPriceId: [String],
            quantity: [Int32]? = nil,
            unitAmount: [Int32]? = nil,
            unitAmountInDecimal: [String]? = nil,
            quantityInDecimal: [String]? = nil,
            trialEnd: [Int64]? = nil
        ) {
            self.index = index
            self.itemPriceId = itemPriceId
            self.quantity = quantity
            self.unitAmount = unitAmount
            self.unitAmountInDecimal = unitAmountInDecimal
            self.quantityInDecimal = quantityInDecimal
            self.trialEnd = trialEnd
        }
    }
}

extension ChargebeeContracts7.Purchases.Request.Create {
    @Form(keys: .snake)
    public struct ItemTiers: Hashable, Sendable, Form.Coded {
        public var index: [Int32]
        public var itemPriceId: [String]?
        public var startingUnit: [Int32]?
        public var endingUnit: [Int32]?
        public var price: [Int64]?
        public var startingUnitInDecimal: [String]?
        public var endingUnitInDecimal: [String]?
        public var priceInDecimal: [String]?

        public init(
            index: [Int32],
            itemPriceId: [String]? = nil,
            startingUnit: [Int32]? = nil,
            endingUnit: [Int32]? = nil,
            price: [Int64]? = nil,
            startingUnitInDecimal: [String]? = nil,
            endingUnitInDecimal: [String]? = nil,
            priceInDecimal: [String]? = nil
        ) {
            self.index = index
            self.itemPriceId = itemPriceId
            self.startingUnit = startingUnit
            self.endingUnit = endingUnit
            self.price = price
            self.startingUnitInDecimal = startingUnitInDecimal
            self.endingUnitInDecimal = endingUnitInDecimal
            self.priceInDecimal = priceInDecimal
        }
    }
}

extension ChargebeeContracts7.Purchases.Request.Create {
    @Form(keys: .snake)
    public struct ShippingAddresses: Hashable, Sendable, Form.Coded {
        public var firstName: [String]?
        public var lastName: [String]?
        public var email: [Coder::Coder.Text<Email::Email.Address>]?
        public var company: [String]?
        public var phone: [String]?
        public var line1: [String]?
        public var line2: [String]?
        public var line3: [String]?
        public var city: [String]?
        public var state: [String]?
        public var stateCode: [String]?
        public var country: [String]?
        public var zip: [String]?
        public var validationStatus: [ChargebeeContracts7.Purchases.Request.Create.ShippingAddresses.ValidationStatus]?

        public init(
            firstName: [String]? = nil,
            lastName: [String]? = nil,
            email: [Coder::Coder.Text<Email::Email.Address>]? = nil,
            company: [String]? = nil,
            phone: [String]? = nil,
            line1: [String]? = nil,
            line2: [String]? = nil,
            line3: [String]? = nil,
            city: [String]? = nil,
            state: [String]? = nil,
            stateCode: [String]? = nil,
            country: [String]? = nil,
            zip: [String]? = nil,
            validationStatus: [ChargebeeContracts7.Purchases.Request.Create.ShippingAddresses.ValidationStatus]? = nil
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
            self.state = state
            self.stateCode = stateCode
            self.country = country
            self.zip = zip
            self.validationStatus = validationStatus
        }
    }
}

extension ChargebeeContracts7.Purchases.Request.Create {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var index: [Int32]?
        public var couponId: [String]?
        public var percentage: [Double]?
        public var quantity: [Int32]?
        public var amount: [Int64]?
        public var includedInMrr: [Bool]?

        public init(index: [Int32]? = nil, couponId: [String]? = nil, percentage: [Double]? = nil, quantity: [Int32]? = nil, amount: [Int64]? = nil, includedInMrr: [Bool]? = nil) {
            self.index = index
            self.couponId = couponId
            self.percentage = percentage
            self.quantity = quantity
            self.amount = amount
            self.includedInMrr = includedInMrr
        }
    }
}

extension ChargebeeContracts7.Purchases.Request.Create {
    @Form(keys: .snake)
    public struct SubscriptionInfo: Hashable, Sendable, Form.Coded {
        public var index: [Int32]
        public var subscriptionId: [String]?
        public var billingCycles: [Int32]?
        public var contractTermBillingCycleOnRenewal: [Int32]?
        public var trialEnd: [Int64]?
        public var startDate: [Int64]?
        public var metaData: [String]?

        public init(
            index: [Int32],
            subscriptionId: [String]? = nil,
            billingCycles: [Int32]? = nil,
            contractTermBillingCycleOnRenewal: [Int32]? = nil,
            trialEnd: [Int64]? = nil,
            startDate: [Int64]? = nil,
            metaData: [String]? = nil
        ) {
            self.index = index
            self.subscriptionId = subscriptionId
            self.billingCycles = billingCycles
            self.contractTermBillingCycleOnRenewal = contractTermBillingCycleOnRenewal
            self.trialEnd = trialEnd
            self.startDate = startDate
            self.metaData = metaData
        }
    }
}

extension ChargebeeContracts7.Purchases.Request.Create {
    @Form(keys: .snake)
    public struct ContractTerms: Hashable, Sendable, Form.Coded {
        public var index: [Int32]
        public var actionAtTermEnd: [ChargebeeContracts7.Purchases.Request.Create.ContractTerms.ActionAtTermEnd]?
        public var cancellationCutoffPeriod: [Int32]?

        public init(index: [Int32], actionAtTermEnd: [ChargebeeContracts7.Purchases.Request.Create.ContractTerms.ActionAtTermEnd]? = nil, cancellationCutoffPeriod: [Int32]? = nil) {
            self.index = index
            self.actionAtTermEnd = actionAtTermEnd
            self.cancellationCutoffPeriod = cancellationCutoffPeriod
        }
    }
}
