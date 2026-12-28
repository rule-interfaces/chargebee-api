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

extension ChargebeeContracts4.HostedPages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CheckoutGiftForItems: CheckoutGiftForItems.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Request.CreateHeaders,
                _ request: ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Reply.Create
        }
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutGiftForItems: HTTP.Interface {}

extension ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/hosted_pages/checkout_gift_for_items"
        HTTP.Header.record(ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Request.Create.self)
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutGiftForItems {
    public enum Request {}
}

extension ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Request {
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

extension ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var layout: ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Request.Create.Layout?
        public var businessEntityId: String?
        public var brandId: String?
        public var redirectUrl: String?
        public var couponIds: [String]?
        public var showBillingFrequencySelector: Bool?
        public var gifter: ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Request.Create.Gifter?
        public var subscriptionItems: ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Request.Create.SubscriptionItems?
        public var itemTiers: ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Request.Create.ItemTiers?
        public var allowedBillingFrequencies: ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Request.Create.AllowedBillingFrequencies?

        public init(
            layout: ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Request.Create.Layout? = nil,
            businessEntityId: String? = nil,
            brandId: String? = nil,
            redirectUrl: String? = nil,
            couponIds: [String]? = nil,
            showBillingFrequencySelector: Bool? = nil,
            gifter: ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Request.Create.Gifter? = nil,
            subscriptionItems: ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Request.Create.SubscriptionItems? = nil,
            itemTiers: ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Request.Create.ItemTiers? = nil,
            allowedBillingFrequencies: ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Request.Create.AllowedBillingFrequencies? = nil
        ) {
            self.layout = layout
            self.businessEntityId = businessEntityId
            self.brandId = brandId
            self.redirectUrl = redirectUrl
            self.couponIds = couponIds
            self.showBillingFrequencySelector = showBillingFrequencySelector
            self.gifter = gifter
            self.subscriptionItems = subscriptionItems
            self.itemTiers = itemTiers
            self.allowedBillingFrequencies = allowedBillingFrequencies
        }
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutGiftForItems {
    public enum Reply {}
}

extension ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var hostedPage: Chargebee.HostedPage

        public init(hostedPage: Chargebee.HostedPage) {
            self.hostedPage = hostedPage
        }
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Request.CreateHeaders {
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

extension ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Request.CreateHeaders {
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

extension ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Request.Create.Layout {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Request.Create.AllowedBillingFrequencies.PeriodUnit {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Request.Create.AllowedBillingFrequencies {
    public enum PeriodUnit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
        case year
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Request.Create {
    public enum Layout: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inApp = "in_app"
        case fullPage = "full_page"
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Request.Create {
    @Form(keys: .snake)
    public struct Gifter: Hashable, Sendable, Form.Coded {
        public var customerId: String?
        public var locale: String?

        public init(customerId: String? = nil, locale: String? = nil) {
            self.customerId = customerId
            self.locale = locale
        }
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Request.Create {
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

extension ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Request.Create {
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

extension ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Request.Create {
    @Form(keys: .snake)
    public struct AllowedBillingFrequencies: Hashable, Sendable, Form.Coded {
        public var period: [Int32]?
        public var periodUnit: [ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Request.Create.AllowedBillingFrequencies.PeriodUnit]?

        public init(period: [Int32]? = nil, periodUnit: [ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Request.Create.AllowedBillingFrequencies.PeriodUnit]? = nil) {
            self.period = period
            self.periodUnit = periodUnit
        }
    }
}
