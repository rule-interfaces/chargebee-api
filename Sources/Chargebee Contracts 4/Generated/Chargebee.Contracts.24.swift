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
    public struct CreateInvoiceForItems: CreateInvoiceForItems.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.CreateHeaders,
                _ request: ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Estimates.CreateInvoiceForItems.Reply.Create
        }
    }
}

extension ChargebeeContracts4.Estimates.CreateInvoiceForItems: HTTP.Interface {}

extension ChargebeeContracts4.Estimates.CreateInvoiceForItems.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/estimates/create_invoice_for_items"
        HTTP.Header.record(ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.self)
    }
}

extension ChargebeeContracts4.Estimates.CreateInvoiceForItems {
    public enum Request {}
}

extension ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request {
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

extension ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var currencyCode: String?
        public var invoiceNote: String?
        public var removeGeneralNote: Bool?
        public var couponIds: [String]?
        public var authorizationTransactionId: String?
        public var paymentSourceId: String?
        public var autoCollection: ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.AutoCollection?
        public var invoiceDate: Int64?
        public var invoice: ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.Invoice?
        public var shippingAddress: ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.ShippingAddress?
        public var billingAddress: ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.BillingAddress?
        public var itemPrices: ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.ItemPrices?
        public var itemTiers: ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.ItemTiers?
        public var charges: ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.Charges?
        public var notesToRemove: ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.NotesToRemove?
        public var discounts: ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.Discounts?
        public var taxProvidersFields: ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.TaxProvidersFields?

        @inline(never)
        public init(
            currencyCode: String? = nil,
            invoiceNote: String? = nil,
            removeGeneralNote: Bool? = nil,
            couponIds: [String]? = nil,
            authorizationTransactionId: String? = nil,
            paymentSourceId: String? = nil,
            autoCollection: ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.AutoCollection? = nil,
            invoiceDate: Int64? = nil,
            invoice: ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.Invoice? = nil,
            shippingAddress: ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.ShippingAddress? = nil,
            billingAddress: ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.BillingAddress? = nil,
            itemPrices: ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.ItemPrices? = nil,
            itemTiers: ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.ItemTiers? = nil,
            charges: ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.Charges? = nil,
            notesToRemove: ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.NotesToRemove? = nil,
            discounts: ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.Discounts? = nil,
            taxProvidersFields: ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.TaxProvidersFields? = nil
        ) {
            self.currencyCode = currencyCode
            self.invoiceNote = invoiceNote
            self.removeGeneralNote = removeGeneralNote
            self.couponIds = couponIds
            self.authorizationTransactionId = authorizationTransactionId
            self.paymentSourceId = paymentSourceId
            self.autoCollection = autoCollection
            self.invoiceDate = invoiceDate
            self.invoice = invoice
            self.shippingAddress = shippingAddress
            self.billingAddress = billingAddress
            self.itemPrices = itemPrices
            self.itemTiers = itemTiers
            self.charges = charges
            self.notesToRemove = notesToRemove
            self.discounts = discounts
            self.taxProvidersFields = taxProvidersFields
        }
    }
}

extension ChargebeeContracts4.Estimates.CreateInvoiceForItems {
    public enum Reply {}
}

extension ChargebeeContracts4.Estimates.CreateInvoiceForItems.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var estimate: Chargebee.Estimate

        @inline(never)
        public init(estimate: Chargebee.Estimate) {
            self.estimate = estimate
        }
    }
}

extension ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.CreateHeaders {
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

extension ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.CreateHeaders {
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

extension ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.AutoCollection {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.ShippingAddress.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.ShippingAddress {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.BillingAddress.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.BillingAddress {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.ItemTiers.PricingType {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.ItemTiers {
    public enum PricingType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case perUnit = "per_unit"
        case flatFee = "flat_fee"
        case package
    }
}

extension ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.Charges.AvalaraSaleType {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.Charges {
    public enum AvalaraSaleType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case wholesale
        case retail
        case consumed
        case vendorUse = "vendor_use"
    }
}

extension ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.NotesToRemove.EntityType {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.NotesToRemove {
    public enum EntityType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case customer
        case subscription
        case coupon
        case planItemPrice = "plan_item_price"
        case addonItemPrice = "addon_item_price"
        case chargeItemPrice = "charge_item_price"
    }
}

extension ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.Discounts.ApplyOn {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.Discounts {
    public enum ApplyOn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoiceAmount = "invoice_amount"
        case specificItemPrice = "specific_item_price"
    }
}

extension ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create {
    public enum AutoCollection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case on
        case off
    }
}

extension ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create {
    @Form(keys: .snake)
    public struct Invoice: Hashable, Sendable, Form.Coded {
        public var customerId: String?
        public var subscriptionId: String?
        public var poNumber: String?

        public init(customerId: String? = nil, subscriptionId: String? = nil, poNumber: String? = nil) {
            self.customerId = customerId
            self.subscriptionId = subscriptionId
            self.poNumber = poNumber
        }
    }
}

extension ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create {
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
        public var validationStatus: ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.ShippingAddress.ValidationStatus?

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
            validationStatus: ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.ShippingAddress.ValidationStatus? = nil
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

extension ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create {
    @Form(keys: .snake)
    public struct BillingAddress: Hashable, Sendable, Form.Coded {
        public var line1: String?
        public var line2: String?
        public var line3: String?
        public var city: String?
        public var stateCode: String?
        public var zip: String?
        public var country: String?
        public var validationStatus: ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.BillingAddress.ValidationStatus?

        public init(
            line1: String? = nil,
            line2: String? = nil,
            line3: String? = nil,
            city: String? = nil,
            stateCode: String? = nil,
            zip: String? = nil,
            country: String? = nil,
            validationStatus: ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.BillingAddress.ValidationStatus? = nil
        ) {
            self.line1 = line1
            self.line2 = line2
            self.line3 = line3
            self.city = city
            self.stateCode = stateCode
            self.zip = zip
            self.country = country
            self.validationStatus = validationStatus
        }
    }
}

extension ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create {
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

extension ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create {
    @Form(keys: .snake)
    public struct ItemTiers: Hashable, Sendable, Form.Coded {
        public var itemPriceId: [String]?
        public var startingUnit: [Int32]?
        public var endingUnit: [Int32]?
        public var price: [Int64]?
        public var startingUnitInDecimal: [String]?
        public var endingUnitInDecimal: [String]?
        public var priceInDecimal: [String]?
        public var pricingType: [ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.ItemTiers.PricingType]?
        public var packageSize: [Int32]?

        public init(
            itemPriceId: [String]? = nil,
            startingUnit: [Int32]? = nil,
            endingUnit: [Int32]? = nil,
            price: [Int64]? = nil,
            startingUnitInDecimal: [String]? = nil,
            endingUnitInDecimal: [String]? = nil,
            priceInDecimal: [String]? = nil,
            pricingType: [ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.ItemTiers.PricingType]? = nil,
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

extension ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create {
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
        public var avalaraSaleType: [ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.Charges.AvalaraSaleType]?
        public var avalaraTransactionType: [Int32]?
        public var avalaraServiceType: [Int32]?
        public var dateFrom: [Int64]?
        public var dateTo: [Int64]?
        public var entityDescription: [String]?

        public init(
            amount: [Int64]? = nil,
            amountInDecimal: [String]? = nil,
            description: [String]? = nil,
            taxable: [Bool]? = nil,
            taxProfileId: [String]? = nil,
            avalaraTaxCode: [String]? = nil,
            hsnCode: [String]? = nil,
            taxjarProductCode: [String]? = nil,
            avalaraSaleType: [ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.Charges.AvalaraSaleType]? = nil,
            avalaraTransactionType: [Int32]? = nil,
            avalaraServiceType: [Int32]? = nil,
            dateFrom: [Int64]? = nil,
            dateTo: [Int64]? = nil,
            entityDescription: [String]? = nil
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
            self.entityDescription = entityDescription
        }
    }
}

extension ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create {
    @Form(keys: .snake)
    public struct NotesToRemove: Hashable, Sendable, Form.Coded {
        public var entityType: [ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.NotesToRemove.EntityType]?
        public var entityId: [String]?

        public init(entityType: [ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.NotesToRemove.EntityType]? = nil, entityId: [String]? = nil) {
            self.entityType = entityType
            self.entityId = entityId
        }
    }
}

extension ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var applyOn: [ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.Discounts.ApplyOn]
        public var percentage: [Double]?
        public var amount: [Int64]?
        public var quantity: [Int32]?
        public var itemPriceId: [String]?

        public init(
            applyOn: [ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.Discounts.ApplyOn],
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

extension ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create {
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
