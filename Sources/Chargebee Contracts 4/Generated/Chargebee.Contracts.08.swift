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
    public struct CheckoutOneTimeForItems: CheckoutOneTimeForItems.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.CreateHeaders,
                _ request: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Reply.Create
        }
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems: HTTP.Interface {}

extension ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/hosted_pages/checkout_one_time_for_items"
        HTTP.Header.record(ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.self)
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems {
    public enum Request {}
}

extension ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request {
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

extension ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var businessEntityId: String?
        public var brandId: String?
        public var layout: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.Layout?
        public var invoiceNote: String?
        public var couponIds: [String]?
        public var currencyCode: String?
        public var redirectUrl: String?
        public var cancelUrl: String?
        public var passThruContent: String?
        public var allowOfflinePaymentMethods: Bool?
        public var checkoutControls: Chargebee.Encoded<JSON>?
        public var customer: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.Customer?
        public var invoice: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.Invoice?
        public var card: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.Card?
        public var billingAddress: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.BillingAddress?
        public var shippingAddress: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.ShippingAddress?
        public var itemPrices: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.ItemPrices?
        public var itemTiers: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.ItemTiers?
        public var charges: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.Charges?
        public var discounts: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.Discounts?
        public var entityIdentifiers: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.EntityIdentifiers?

        @inline(never)
        public init(
            businessEntityId: String? = nil,
            brandId: String? = nil,
            layout: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.Layout? = nil,
            invoiceNote: String? = nil,
            couponIds: [String]? = nil,
            currencyCode: String? = nil,
            redirectUrl: String? = nil,
            cancelUrl: String? = nil,
            passThruContent: String? = nil,
            allowOfflinePaymentMethods: Bool? = nil,
            checkoutControls: Chargebee.Encoded<JSON>? = nil,
            customer: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.Customer? = nil,
            invoice: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.Invoice? = nil,
            card: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.Card? = nil,
            billingAddress: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.BillingAddress? = nil,
            shippingAddress: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.ShippingAddress? = nil,
            itemPrices: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.ItemPrices? = nil,
            itemTiers: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.ItemTiers? = nil,
            charges: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.Charges? = nil,
            discounts: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.Discounts? = nil,
            entityIdentifiers: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.EntityIdentifiers? = nil
        ) {
            self.businessEntityId = businessEntityId
            self.brandId = brandId
            self.layout = layout
            self.invoiceNote = invoiceNote
            self.couponIds = couponIds
            self.currencyCode = currencyCode
            self.redirectUrl = redirectUrl
            self.cancelUrl = cancelUrl
            self.passThruContent = passThruContent
            self.allowOfflinePaymentMethods = allowOfflinePaymentMethods
            self.checkoutControls = checkoutControls
            self.customer = customer
            self.invoice = invoice
            self.card = card
            self.billingAddress = billingAddress
            self.shippingAddress = shippingAddress
            self.itemPrices = itemPrices
            self.itemTiers = itemTiers
            self.charges = charges
            self.discounts = discounts
            self.entityIdentifiers = entityIdentifiers
        }
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems {
    public enum Reply {}
}

extension ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var hostedPage: Chargebee.HostedPage

        public init(hostedPage: Chargebee.HostedPage) {
            self.hostedPage = hostedPage
        }
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.CreateHeaders {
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

extension ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.CreateHeaders {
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

extension ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.Layout {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.Customer.Taxability {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.Customer.EinvoicingMethod {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.Customer {
    public enum Taxability: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case taxable
        case exempt
        case zeroRated = "zero_rated"
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.Customer {
    public enum EinvoicingMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case manual
        case siteDefault = "site_default"
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.BillingAddress.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.BillingAddress {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.ShippingAddress.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.ShippingAddress {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.ItemTiers.PricingType {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.ItemTiers {
    public enum PricingType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case perUnit = "per_unit"
        case flatFee = "flat_fee"
        case package
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.Charges.AvalaraSaleType {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.Charges {
    public enum AvalaraSaleType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case wholesale
        case retail
        case consumed
        case vendorUse = "vendor_use"
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.Discounts.ApplyOn {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.Discounts {
    public enum ApplyOn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoiceAmount = "invoice_amount"
        case specificItemPrice = "specific_item_price"
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.EntityIdentifiers.Operation {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.EntityIdentifiers {
    public enum Operation: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case create
        case update
        case delete
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create {
    public enum Layout: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inApp = "in_app"
        case fullPage = "full_page"
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create {
    @Form(keys: .snake)
    public struct Customer: Hashable, Sendable, Form.Coded {
        public var id: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var firstName: String?
        public var lastName: String?
        public var company: String?
        public var phone: String?
        public var locale: String?
        public var taxability: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.Customer.Taxability?
        public var vatNumber: String?
        public var vatNumberPrefix: String?
        public var einvoicingMethod: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.Customer.EinvoicingMethod?
        public var isEinvoiceEnabled: Bool?
        public var entityIdentifierScheme: String?
        public var entityIdentifierStandard: String?
        public var consolidatedInvoicing: Bool?
        @Remaining
        public var additional: [String: String]

        public init(
            id: String? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            company: String? = nil,
            phone: String? = nil,
            locale: String? = nil,
            taxability: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.Customer.Taxability? = nil,
            vatNumber: String? = nil,
            vatNumberPrefix: String? = nil,
            einvoicingMethod: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.Customer.EinvoicingMethod? = nil,
            isEinvoiceEnabled: Bool? = nil,
            entityIdentifierScheme: String? = nil,
            entityIdentifierStandard: String? = nil,
            consolidatedInvoicing: Bool? = nil,
            additional: [String: String] = [:]
        ) {
            self.id = id
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
            self.company = company
            self.phone = phone
            self.locale = locale
            self.taxability = taxability
            self.vatNumber = vatNumber
            self.vatNumberPrefix = vatNumberPrefix
            self.einvoicingMethod = einvoicingMethod
            self.isEinvoiceEnabled = isEinvoiceEnabled
            self.entityIdentifierScheme = entityIdentifierScheme
            self.entityIdentifierStandard = entityIdentifierStandard
            self.consolidatedInvoicing = consolidatedInvoicing
            self.additional = additional
        }
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create {
    @Form(keys: .snake)
    public struct Invoice: Hashable, Sendable, Form.Coded {
        public var poNumber: String?

        public init(poNumber: String? = nil) {
            self.poNumber = poNumber
        }
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create {
    @Form(keys: .snake)
    public struct Card: Hashable, Sendable, Form.Coded {
        public var gatewayAccountId: String?

        public init(gatewayAccountId: String? = nil) {
            self.gatewayAccountId = gatewayAccountId
        }
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create {
    @Form(keys: .snake)
    public struct BillingAddress: Hashable, Sendable, Form.Coded {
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
        public var validationStatus: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.BillingAddress.ValidationStatus?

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
            validationStatus: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.BillingAddress.ValidationStatus? = nil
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

extension ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create {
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
        public var validationStatus: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.ShippingAddress.ValidationStatus?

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
            validationStatus: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.ShippingAddress.ValidationStatus? = nil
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

extension ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create {
    @Form(keys: .snake)
    public struct ItemPrices: Hashable, Sendable, Form.Coded {
        public var itemPriceId: [String]?
        public var quantity: [Int32]?
        public var quantityInDecimal: [String]?
        public var unitPrice: [Int64]?
        public var unitPriceInDecimal: [String]?
        public var dateFrom: [Int64]?
        public var dateTo: [Int64]?

        public init(
            itemPriceId: [String]? = nil,
            quantity: [Int32]? = nil,
            quantityInDecimal: [String]? = nil,
            unitPrice: [Int64]? = nil,
            unitPriceInDecimal: [String]? = nil,
            dateFrom: [Int64]? = nil,
            dateTo: [Int64]? = nil
        ) {
            self.itemPriceId = itemPriceId
            self.quantity = quantity
            self.quantityInDecimal = quantityInDecimal
            self.unitPrice = unitPrice
            self.unitPriceInDecimal = unitPriceInDecimal
            self.dateFrom = dateFrom
            self.dateTo = dateTo
        }
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create {
    @Form(keys: .snake)
    public struct ItemTiers: Hashable, Sendable, Form.Coded {
        public var itemPriceId: [String]?
        public var startingUnit: [Int32]?
        public var endingUnit: [Int32]?
        public var price: [Int64]?
        public var startingUnitInDecimal: [String]?
        public var endingUnitInDecimal: [String]?
        public var priceInDecimal: [String]?
        public var pricingType: [ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.ItemTiers.PricingType]?
        public var packageSize: [Int32]?

        public init(
            itemPriceId: [String]? = nil,
            startingUnit: [Int32]? = nil,
            endingUnit: [Int32]? = nil,
            price: [Int64]? = nil,
            startingUnitInDecimal: [String]? = nil,
            endingUnitInDecimal: [String]? = nil,
            priceInDecimal: [String]? = nil,
            pricingType: [ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.ItemTiers.PricingType]? = nil,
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

extension ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create {
    @Form(keys: .snake)
    public struct Charges: Hashable, Sendable, Form.Coded {
        public var amount: [Int64]?
        public var amountInDecimal: [String]?
        public var description: [String]?
        public var taxable: [Bool]?
        public var taxProfileId: [String]?
        public var avalaraTaxCode: [String]?
        public var hsnCode: [String]?
        public var taxjarProductCode: [String]?
        public var avalaraSaleType: [ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.Charges.AvalaraSaleType]?
        public var avalaraTransactionType: [Int32]?
        public var avalaraServiceType: [Int32]?
        public var dateFrom: [Int64]?
        public var dateTo: [Int64]?

        public init(
            amount: [Int64]? = nil,
            amountInDecimal: [String]? = nil,
            description: [String]? = nil,
            taxable: [Bool]? = nil,
            taxProfileId: [String]? = nil,
            avalaraTaxCode: [String]? = nil,
            hsnCode: [String]? = nil,
            taxjarProductCode: [String]? = nil,
            avalaraSaleType: [ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.Charges.AvalaraSaleType]? = nil,
            avalaraTransactionType: [Int32]? = nil,
            avalaraServiceType: [Int32]? = nil,
            dateFrom: [Int64]? = nil,
            dateTo: [Int64]? = nil
        ) {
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

extension ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var applyOn: [ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.Discounts.ApplyOn]
        public var percentage: [Double]?
        public var amount: [Int64]?
        public var quantity: [Int32]?
        public var itemPriceId: [String]?

        public init(
            applyOn: [ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.Discounts.ApplyOn],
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

extension ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create {
    @Form(keys: .snake)
    public struct EntityIdentifiers: Hashable, Sendable, Form.Coded {
        public var id: [String]?
        public var scheme: [String]?
        public var value: [String]?
        public var operation: [ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.EntityIdentifiers.Operation]?
        public var standard: [String]?

        public init(
            id: [String]? = nil,
            scheme: [String]? = nil,
            value: [String]? = nil,
            operation: [ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.EntityIdentifiers.Operation]? = nil,
            standard: [String]? = nil
        ) {
            self.id = id
            self.scheme = scheme
            self.value = value
            self.operation = operation
            self.standard = standard
        }
    }
}
