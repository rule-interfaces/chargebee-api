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

extension ChargebeeContracts4.Quotes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CreateForChargeItemsAndCharges: CreateForChargeItemsAndCharges.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.CreateHeaders,
                _ request: ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Reply.Create
        }
    }
}

extension ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges: HTTP.Interface {}

extension ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/quotes/create_for_charge_items_and_charges"
        HTTP.Header.record(ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create.self)
    }
}

extension ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges {
    public enum Request {}
}

extension ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request {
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

extension ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var customerId: String
        public var name: String?
        public var poNumber: String?
        public var notes: String?
        public var expiresAt: Int64?
        public var currencyCode: String?
        public var coupon: String?
        public var couponIds: [String]?
        public var netTermDays: Int32?
        public var billingAddress: ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create.BillingAddress?
        public var shippingAddress: ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create.ShippingAddress?
        public var itemPrices: ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create.ItemPrices?
        public var itemTiers: ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create.ItemTiers?
        public var charges: ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create.Charges?
        public var discounts: ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create.Discounts?
        public var taxProvidersFields: ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create.TaxProvidersFields?

        @inline(never)
        public init(
            customerId: String,
            name: String? = nil,
            poNumber: String? = nil,
            notes: String? = nil,
            expiresAt: Int64? = nil,
            currencyCode: String? = nil,
            coupon: String? = nil,
            couponIds: [String]? = nil,
            netTermDays: Int32? = nil,
            billingAddress: ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create.BillingAddress? = nil,
            shippingAddress: ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create.ShippingAddress? = nil,
            itemPrices: ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create.ItemPrices? = nil,
            itemTiers: ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create.ItemTiers? = nil,
            charges: ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create.Charges? = nil,
            discounts: ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create.Discounts? = nil,
            taxProvidersFields: ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create.TaxProvidersFields? = nil
        ) {
            self.customerId = customerId
            self.name = name
            self.poNumber = poNumber
            self.notes = notes
            self.expiresAt = expiresAt
            self.currencyCode = currencyCode
            self.coupon = coupon
            self.couponIds = couponIds
            self.netTermDays = netTermDays
            self.billingAddress = billingAddress
            self.shippingAddress = shippingAddress
            self.itemPrices = itemPrices
            self.itemTiers = itemTiers
            self.charges = charges
            self.discounts = discounts
            self.taxProvidersFields = taxProvidersFields
        }
    }
}

extension ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges {
    public enum Reply {}
}

extension ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var quote: Chargebee.Quote
        public var quotedCharge: Chargebee.QuotedCharge?

        @inline(never)
        public init(quote: Chargebee.Quote, quotedCharge: Chargebee.QuotedCharge? = nil) {
            self.quote = quote
            self.quotedCharge = quotedCharge
        }
    }
}

extension ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.CreateHeaders {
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

extension ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.CreateHeaders {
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

extension ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create.BillingAddress.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create.BillingAddress {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create.ShippingAddress.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create.ShippingAddress {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create.ItemTiers.PricingType {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create.ItemTiers {
    public enum PricingType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case perUnit = "per_unit"
        case flatFee = "flat_fee"
        case package
    }
}

extension ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create.Charges.AvalaraSaleType {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create.Charges {
    public enum AvalaraSaleType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case wholesale
        case retail
        case consumed
        case vendorUse = "vendor_use"
    }
}

extension ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create.Discounts.ApplyOn {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create.Discounts {
    public enum ApplyOn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoiceAmount = "invoice_amount"
        case specificItemPrice = "specific_item_price"
    }
}

extension ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create {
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
        public var validationStatus: ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create.BillingAddress.ValidationStatus?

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
            validationStatus: ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create.BillingAddress.ValidationStatus? = nil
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

extension ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create {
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
        public var validationStatus: ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create.ShippingAddress.ValidationStatus?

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
            validationStatus: ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create.ShippingAddress.ValidationStatus? = nil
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

extension ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create {
    @Form(keys: .snake)
    public struct ItemPrices: Hashable, Sendable, Form.Coded {
        public var itemPriceId: [String]?
        public var quantity: [Int32]?
        public var quantityInDecimal: [String]?
        public var unitPrice: [Int64]?
        public var unitPriceInDecimal: [String]?
        public var servicePeriodDays: [Int32]?

        public init(
            itemPriceId: [String]? = nil,
            quantity: [Int32]? = nil,
            quantityInDecimal: [String]? = nil,
            unitPrice: [Int64]? = nil,
            unitPriceInDecimal: [String]? = nil,
            servicePeriodDays: [Int32]? = nil
        ) {
            self.itemPriceId = itemPriceId
            self.quantity = quantity
            self.quantityInDecimal = quantityInDecimal
            self.unitPrice = unitPrice
            self.unitPriceInDecimal = unitPriceInDecimal
            self.servicePeriodDays = servicePeriodDays
        }
    }
}

extension ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create {
    @Form(keys: .snake)
    public struct ItemTiers: Hashable, Sendable, Form.Coded {
        public var itemPriceId: [String]?
        public var startingUnit: [Int32]?
        public var endingUnit: [Int32]?
        public var price: [Int64]?
        public var startingUnitInDecimal: [String]?
        public var endingUnitInDecimal: [String]?
        public var priceInDecimal: [String]?
        public var pricingType: [ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create.ItemTiers.PricingType]?
        public var packageSize: [Int32]?

        public init(
            itemPriceId: [String]? = nil,
            startingUnit: [Int32]? = nil,
            endingUnit: [Int32]? = nil,
            price: [Int64]? = nil,
            startingUnitInDecimal: [String]? = nil,
            endingUnitInDecimal: [String]? = nil,
            priceInDecimal: [String]? = nil,
            pricingType: [ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create.ItemTiers.PricingType]? = nil,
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

extension ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create {
    @Form(keys: .snake)
    public struct Charges: Hashable, Sendable, Form.Coded {
        public var amount: [Int64]?
        public var amountInDecimal: [String]?
        public var description: [String]?
        public var avalaraSaleType: [ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create.Charges.AvalaraSaleType]?
        public var avalaraTransactionType: [Int32]?
        public var avalaraServiceType: [Int32]?
        public var servicePeriod: [Int32]?

        public init(
            amount: [Int64]? = nil,
            amountInDecimal: [String]? = nil,
            description: [String]? = nil,
            avalaraSaleType: [ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create.Charges.AvalaraSaleType]? = nil,
            avalaraTransactionType: [Int32]? = nil,
            avalaraServiceType: [Int32]? = nil,
            servicePeriod: [Int32]? = nil
        ) {
            self.amount = amount
            self.amountInDecimal = amountInDecimal
            self.description = description
            self.avalaraSaleType = avalaraSaleType
            self.avalaraTransactionType = avalaraTransactionType
            self.avalaraServiceType = avalaraServiceType
            self.servicePeriod = servicePeriod
        }
    }
}

extension ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var applyOn: [ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create.Discounts.ApplyOn]
        public var percentage: [Double]?
        public var quantity: [Int32]?
        public var amount: [Int64]?
        public var itemPriceId: [String]?

        public init(
            applyOn: [ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create.Discounts.ApplyOn],
            percentage: [Double]? = nil,
            quantity: [Int32]? = nil,
            amount: [Int64]? = nil,
            itemPriceId: [String]? = nil
        ) {
            self.applyOn = applyOn
            self.percentage = percentage
            self.quantity = quantity
            self.amount = amount
            self.itemPriceId = itemPriceId
        }
    }
}

extension ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create {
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
