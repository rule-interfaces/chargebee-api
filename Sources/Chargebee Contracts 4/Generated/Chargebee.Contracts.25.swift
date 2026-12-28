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

extension ChargebeeContracts4.Estimates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GiftSubscriptionForItems: GiftSubscriptionForItems.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.CreateHeaders,
                _ request: ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Reply.Create
        }
    }
}

extension ChargebeeContracts4.Estimates.GiftSubscriptionForItems: HTTP.Interface {}

extension ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/estimates/gift_subscription_for_items"
        HTTP.Header.record(ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.Create.self)
    }
}

extension ChargebeeContracts4.Estimates.GiftSubscriptionForItems {
    public enum Request {}
}

extension ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request {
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

extension ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var couponIds: [String]?
        public var gift: ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.Create.Gift?
        public var gifter: ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.Create.Gifter?
        public var giftReceiver: ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.Create.GiftReceiver?
        public var paymentIntent: ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.Create.PaymentIntent?
        public var shippingAddress: ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.Create.ShippingAddress?
        public var subscriptionItems: ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.Create.SubscriptionItems?
        public var itemTiers: ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.Create.ItemTiers?

        @inline(never)
        public init(
            couponIds: [String]? = nil,
            gift: ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.Create.Gift? = nil,
            gifter: ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.Create.Gifter? = nil,
            giftReceiver: ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.Create.GiftReceiver? = nil,
            paymentIntent: ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.Create.PaymentIntent? = nil,
            shippingAddress: ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.Create.ShippingAddress? = nil,
            subscriptionItems: ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.Create.SubscriptionItems? = nil,
            itemTiers: ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.Create.ItemTiers? = nil
        ) {
            self.couponIds = couponIds
            self.gift = gift
            self.gifter = gifter
            self.giftReceiver = giftReceiver
            self.paymentIntent = paymentIntent
            self.shippingAddress = shippingAddress
            self.subscriptionItems = subscriptionItems
            self.itemTiers = itemTiers
        }
    }
}

extension ChargebeeContracts4.Estimates.GiftSubscriptionForItems {
    public enum Reply {}
}

extension ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var estimate: Chargebee.Estimate

        @inline(never)
        public init(estimate: Chargebee.Estimate) {
            self.estimate = estimate
        }
    }
}

extension ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.CreateHeaders {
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

extension ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.CreateHeaders {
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

extension ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.Create.PaymentIntent.PaymentMethodType {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.Create.PaymentIntent {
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

extension ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.Create.ShippingAddress.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.Create.ShippingAddress {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.Create {
    @Form(keys: .snake)
    public struct Gift: Hashable, Sendable, Form.Coded {
        public var scheduledAt: Int64?
        public var autoClaim: Bool?
        public var noExpiry: Bool?
        public var claimExpiryDate: Int64?

        public init(scheduledAt: Int64? = nil, autoClaim: Bool? = nil, noExpiry: Bool? = nil, claimExpiryDate: Int64? = nil) {
            self.scheduledAt = scheduledAt
            self.autoClaim = autoClaim
            self.noExpiry = noExpiry
            self.claimExpiryDate = claimExpiryDate
        }
    }
}

extension ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.Create {
    @Form(keys: .snake)
    public struct Gifter: Hashable, Sendable, Form.Coded {
        public var customerId: String
        public var signature: String
        public var note: String?
        public var paymentSrcId: String?

        public init(customerId: String, signature: String, note: String? = nil, paymentSrcId: String? = nil) {
            self.customerId = customerId
            self.signature = signature
            self.note = note
            self.paymentSrcId = paymentSrcId
        }
    }
}

extension ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.Create {
    @Form(keys: .snake)
    public struct GiftReceiver: Hashable, Sendable, Form.Coded {
        public var customerId: String
        public var firstName: String
        public var lastName: String
        public var email: Coder::Coder.Text<Email::Email.Address>

        public init(customerId: String, firstName: String, lastName: String, email: Coder::Coder.Text<Email::Email.Address>) {
            self.customerId = customerId
            self.firstName = firstName
            self.lastName = lastName
            self.email = email
        }
    }
}

extension ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.Create {
    @Form(keys: .snake)
    public struct PaymentIntent: Hashable, Sendable, Form.Coded {
        public var id: String?
        public var gatewayAccountId: String?
        public var gwToken: String?
        public var paymentMethodType: ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.Create.PaymentIntent.PaymentMethodType?
        public var referenceId: String?
        public var additionalInformation: String?

        public init(
            id: String? = nil,
            gatewayAccountId: String? = nil,
            gwToken: String? = nil,
            paymentMethodType: ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.Create.PaymentIntent.PaymentMethodType? = nil,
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

extension ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.Create {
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
        public var validationStatus: ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.Create.ShippingAddress.ValidationStatus?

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
            validationStatus: ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.Create.ShippingAddress.ValidationStatus? = nil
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

extension ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.Create {
    @Form(keys: .snake)
    public struct SubscriptionItems: Hashable, Sendable, Form.Coded {
        public var itemPriceId: [String]?
        public var quantity: [Int32]?
        public var quantityInDecimal: [String]?
        public var unitPrice: [Int64]?
        public var unitPriceInDecimal: [String]?

        public init(itemPriceId: [String]? = nil, quantity: [Int32]? = nil, quantityInDecimal: [String]? = nil, unitPrice: [Int64]? = nil, unitPriceInDecimal: [String]? = nil) {
            self.itemPriceId = itemPriceId
            self.quantity = quantity
            self.quantityInDecimal = quantityInDecimal
            self.unitPrice = unitPrice
            self.unitPriceInDecimal = unitPriceInDecimal
        }
    }
}

extension ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.Create {
    @Form(keys: .snake)
    public struct ItemTiers: Hashable, Sendable, Form.Coded {
        public var itemPriceId: [String]?
        public var startingUnit: [Int32]?
        public var endingUnit: [Int32]?
        public var price: [Int64]?
        public var startingUnitInDecimal: [String]?
        public var endingUnitInDecimal: [String]?
        public var priceInDecimal: [String]?

        public init(
            itemPriceId: [String]? = nil,
            startingUnit: [Int32]? = nil,
            endingUnit: [Int32]? = nil,
            price: [Int64]? = nil,
            startingUnitInDecimal: [String]? = nil,
            endingUnitInDecimal: [String]? = nil,
            priceInDecimal: [String]? = nil
        ) {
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
