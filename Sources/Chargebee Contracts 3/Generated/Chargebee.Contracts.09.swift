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
    public struct ImportInvoice: ImportInvoice.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ChargebeeContracts3.Invoices.ImportInvoice.Request.CreateHeaders,
                _ request: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.ImportInvoice.Reply.Create
        }
    }
}

extension ChargebeeContracts3.Invoices.ImportInvoice: HTTP.Interface {}

extension ChargebeeContracts3.Invoices.ImportInvoice.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/invoices/import_invoice"
        HTTP.Header.record(ChargebeeContracts3.Invoices.ImportInvoice.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.self)
    }
}

extension ChargebeeContracts3.Invoices.ImportInvoice {
    public enum Request {}
}

extension ChargebeeContracts3.Invoices.ImportInvoice.Request {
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

extension ChargebeeContracts3.Invoices.ImportInvoice.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var id: String
        public var date: Int64
        public var total: Int64
        public var currencyCode: String?
        public var customerId: String?
        public var subscriptionId: String?
        public var poNumber: String?
        public var priceType: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.PriceType?
        public var taxOverrideReason: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.TaxOverrideReason?
        public var vatNumber: String?
        public var vatNumberPrefix: String?
        public var roundOff: Int64?
        public var status: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.Status?
        public var voidedAt: Int64?
        public var voidReasonCode: String?
        public var isWrittenOff: Bool?
        public var writeOffAmount: Int64?
        public var writeOffDate: Int64?
        public var dueDate: Int64?
        public var netTermDays: Int32?
        public var hasAdvanceCharges: Bool?
        public var useForProration: Bool?
        public var paidAt: Int64?
        public var creditNote: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.CreditNote?
        public var billingAddress: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.BillingAddress?
        public var shippingAddress: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.ShippingAddress?
        public var lineItems: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.LineItems?
        public var paymentReferenceNumbers: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.PaymentReferenceNumbers?
        public var lineItemTiers: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.LineItemTiers?
        public var discounts: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.Discounts?
        public var taxes: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.Taxes?
        public var payments: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.Payments?
        public var notes: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.Notes?
        public var lineItemAddresses: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.LineItemAddresses?
        @Remaining
        public var additional: [String: String]

        @inline(never)
        public init(
            id: String,
            date: Int64,
            total: Int64,
            currencyCode: String? = nil,
            customerId: String? = nil,
            subscriptionId: String? = nil,
            poNumber: String? = nil,
            priceType: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.PriceType? = nil,
            taxOverrideReason: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.TaxOverrideReason? = nil,
            vatNumber: String? = nil,
            vatNumberPrefix: String? = nil,
            roundOff: Int64? = nil,
            status: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.Status? = nil,
            voidedAt: Int64? = nil,
            voidReasonCode: String? = nil,
            isWrittenOff: Bool? = nil,
            writeOffAmount: Int64? = nil,
            writeOffDate: Int64? = nil,
            dueDate: Int64? = nil,
            netTermDays: Int32? = nil,
            hasAdvanceCharges: Bool? = nil,
            useForProration: Bool? = nil,
            paidAt: Int64? = nil,
            creditNote: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.CreditNote? = nil,
            billingAddress: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.BillingAddress? = nil,
            shippingAddress: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.ShippingAddress? = nil,
            lineItems: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.LineItems? = nil,
            paymentReferenceNumbers: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.PaymentReferenceNumbers? = nil,
            lineItemTiers: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.LineItemTiers? = nil,
            discounts: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.Discounts? = nil,
            taxes: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.Taxes? = nil,
            payments: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.Payments? = nil,
            notes: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.Notes? = nil,
            lineItemAddresses: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.LineItemAddresses? = nil,
            additional: [String: String] = [:]
        ) {
            self.id = id
            self.date = date
            self.total = total
            self.currencyCode = currencyCode
            self.customerId = customerId
            self.subscriptionId = subscriptionId
            self.poNumber = poNumber
            self.priceType = priceType
            self.taxOverrideReason = taxOverrideReason
            self.vatNumber = vatNumber
            self.vatNumberPrefix = vatNumberPrefix
            self.roundOff = roundOff
            self.status = status
            self.voidedAt = voidedAt
            self.voidReasonCode = voidReasonCode
            self.isWrittenOff = isWrittenOff
            self.writeOffAmount = writeOffAmount
            self.writeOffDate = writeOffDate
            self.dueDate = dueDate
            self.netTermDays = netTermDays
            self.hasAdvanceCharges = hasAdvanceCharges
            self.useForProration = useForProration
            self.paidAt = paidAt
            self.creditNote = creditNote
            self.billingAddress = billingAddress
            self.shippingAddress = shippingAddress
            self.lineItems = lineItems
            self.paymentReferenceNumbers = paymentReferenceNumbers
            self.lineItemTiers = lineItemTiers
            self.discounts = discounts
            self.taxes = taxes
            self.payments = payments
            self.notes = notes
            self.lineItemAddresses = lineItemAddresses
            self.additional = additional
        }
    }
}

extension ChargebeeContracts3.Invoices.ImportInvoice {
    public enum Reply {}
}

extension ChargebeeContracts3.Invoices.ImportInvoice.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var invoice: Chargebee.Invoice
        public var creditNote: Chargebee.CreditNote?

        @inline(never)
        public init(invoice: Chargebee.Invoice, creditNote: Chargebee.CreditNote? = nil) {
            self.invoice = invoice
            self.creditNote = creditNote
        }
    }
}

extension ChargebeeContracts3.Invoices.ImportInvoice.Request.CreateHeaders {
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

extension ChargebeeContracts3.Invoices.ImportInvoice.Request.CreateHeaders {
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

extension ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.PriceType {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.TaxOverrideReason {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.Status {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.BillingAddress.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.BillingAddress {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.ShippingAddress.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.ShippingAddress {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.LineItems.EntityType {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.LineItems.TaxExemptReason {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.LineItems.ProrationMode {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.LineItems {
    public enum EntityType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adhoc
        case planItemPrice = "plan_item_price"
        case addonItemPrice = "addon_item_price"
        case chargeItemPrice = "charge_item_price"
    }
}

extension ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.LineItems {
    public enum TaxExemptReason: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case regionNonTaxable = "region_non_taxable"
        case export
        case customerExempt = "customer_exempt"
        case productExempt = "product_exempt"
        case zeroRated = "zero_rated"
        case reverseCharge = "reverse_charge"
        case highValuePhysicalGoods = "high_value_physical_goods"
        case zeroValueItem = "zero_value_item"
        case taxNotConfiguredExternalProvider = "tax_not_configured_external_provider"
    }
}

extension ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.LineItems {
    public enum ProrationMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case reset
        case delta
        case servicePeriodRevision = "service_period_revision"
        case adjustedTerm = "adjusted_term"
    }
}

extension ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.PaymentReferenceNumbers.TypeValue {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.PaymentReferenceNumbers {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case kid
        case ocr
        case frn
        case fik
        case swissReference = "swiss_reference"
    }
}

extension ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.Discounts.EntityType {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.Discounts {
    public enum EntityType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case itemLevelCoupon = "item_level_coupon"
        case documentLevelCoupon = "document_level_coupon"
        case promotionalCredits = "promotional_credits"
        case itemLevelDiscount = "item_level_discount"
        case documentLevelDiscount = "document_level_discount"
    }
}

extension ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.Taxes.JurisType {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.Taxes {
    public enum JurisType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case country
        case federal
        case state
        case county
        case city
        case special
        case unincorporated
        case other
    }
}

extension ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.Payments.PaymentMethod {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.Payments {
    public enum PaymentMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cash
        case check
        case bankTransfer = "bank_transfer"
        case other
        case custom
    }
}

extension ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.Notes.EntityType {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.Notes {
    public enum EntityType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case coupon
        case planItemPrice = "plan_item_price"
        case addonItemPrice = "addon_item_price"
        case chargeItemPrice = "charge_item_price"
    }
}

extension ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.LineItemAddresses.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.LineItemAddresses {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts3.Invoices.ImportInvoice.Request.Create {
    public enum PriceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case taxExclusive = "tax_exclusive"
        case taxInclusive = "tax_inclusive"
    }
}

extension ChargebeeContracts3.Invoices.ImportInvoice.Request.Create {
    public enum TaxOverrideReason: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case zeroRated = "zero_rated"
        case idExempt = "id_exempt"
        case customerExempt = "customer_exempt"
        case regionNonTaxable = "region_non_taxable"
        case productExempt = "product_exempt"
        case export
        case highValuePhysicalGoods = "high_value_physical_goods"
        case zeroValueItem = "zero_value_item"
        case taxNotConfiguredExternalProvider = "tax_not_configured_external_provider"
    }
}

extension ChargebeeContracts3.Invoices.ImportInvoice.Request.Create {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case paid
        case posted
        case paymentDue = "payment_due"
        case notPaid = "not_paid"
        case voided
        case pending
    }
}

extension ChargebeeContracts3.Invoices.ImportInvoice.Request.Create {
    @Form(keys: .snake)
    public struct CreditNote: Hashable, Sendable, Form.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension ChargebeeContracts3.Invoices.ImportInvoice.Request.Create {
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
        public var validationStatus: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.BillingAddress.ValidationStatus?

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
            validationStatus: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.BillingAddress.ValidationStatus? = nil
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

extension ChargebeeContracts3.Invoices.ImportInvoice.Request.Create {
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
        public var validationStatus: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.ShippingAddress.ValidationStatus?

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
            validationStatus: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.ShippingAddress.ValidationStatus? = nil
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

extension ChargebeeContracts3.Invoices.ImportInvoice.Request.Create {
    @Form(keys: .snake)
    public struct LineItems: Hashable, Sendable, Form.Coded {
        public var description: [String]
        public var id: [String]?
        public var dateFrom: [Int64]?
        public var dateTo: [Int64]?
        public var subscriptionId: [String]?
        public var unitAmount: [Int64]?
        public var quantity: [Int32]?
        public var amount: [Int64]?
        public var unitAmountInDecimal: [String]?
        public var quantityInDecimal: [String]?
        public var amountInDecimal: [String]?
        public var entityType: [ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.LineItems.EntityType]?
        public var entityId: [String]?
        public var itemLevelDiscount1EntityId: [String]?
        public var itemLevelDiscount1Amount: [Int64]?
        public var itemLevelDiscount2EntityId: [String]?
        public var itemLevelDiscount2Amount: [Int64]?
        public var tax1Name: [String]?
        public var tax1Amount: [Int64]?
        public var tax2Name: [String]?
        public var tax2Amount: [Int64]?
        public var tax3Name: [String]?
        public var tax3Amount: [Int64]?
        public var tax4Name: [String]?
        public var tax4Amount: [Int64]?
        public var tax5Name: [String]?
        public var tax5Amount: [Int64]?
        public var tax6Name: [String]?
        public var tax6Amount: [Int64]?
        public var tax7Name: [String]?
        public var tax7Amount: [Int64]?
        public var tax8Name: [String]?
        public var tax8Amount: [Int64]?
        public var tax9Name: [String]?
        public var tax9Amount: [Int64]?
        public var tax10Name: [String]?
        public var tax10Amount: [Int64]?
        public var isPartialTaxApplied: [Bool]?
        public var taxableAmount: [Int64]?
        public var taxExemptReason: [ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.LineItems.TaxExemptReason]?
        public var prorationMode: [ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.LineItems.ProrationMode]?
        public var createdAt: [Int64]?

        public init(
            description: [String],
            id: [String]? = nil,
            dateFrom: [Int64]? = nil,
            dateTo: [Int64]? = nil,
            subscriptionId: [String]? = nil,
            unitAmount: [Int64]? = nil,
            quantity: [Int32]? = nil,
            amount: [Int64]? = nil,
            unitAmountInDecimal: [String]? = nil,
            quantityInDecimal: [String]? = nil,
            amountInDecimal: [String]? = nil,
            entityType: [ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.LineItems.EntityType]? = nil,
            entityId: [String]? = nil,
            itemLevelDiscount1EntityId: [String]? = nil,
            itemLevelDiscount1Amount: [Int64]? = nil,
            itemLevelDiscount2EntityId: [String]? = nil,
            itemLevelDiscount2Amount: [Int64]? = nil,
            tax1Name: [String]? = nil,
            tax1Amount: [Int64]? = nil,
            tax2Name: [String]? = nil,
            tax2Amount: [Int64]? = nil,
            tax3Name: [String]? = nil,
            tax3Amount: [Int64]? = nil,
            tax4Name: [String]? = nil,
            tax4Amount: [Int64]? = nil,
            tax5Name: [String]? = nil,
            tax5Amount: [Int64]? = nil,
            tax6Name: [String]? = nil,
            tax6Amount: [Int64]? = nil,
            tax7Name: [String]? = nil,
            tax7Amount: [Int64]? = nil,
            tax8Name: [String]? = nil,
            tax8Amount: [Int64]? = nil,
            tax9Name: [String]? = nil,
            tax9Amount: [Int64]? = nil,
            tax10Name: [String]? = nil,
            tax10Amount: [Int64]? = nil,
            isPartialTaxApplied: [Bool]? = nil,
            taxableAmount: [Int64]? = nil,
            taxExemptReason: [ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.LineItems.TaxExemptReason]? = nil,
            prorationMode: [ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.LineItems.ProrationMode]? = nil,
            createdAt: [Int64]? = nil
        ) {
            self.description = description
            self.id = id
            self.dateFrom = dateFrom
            self.dateTo = dateTo
            self.subscriptionId = subscriptionId
            self.unitAmount = unitAmount
            self.quantity = quantity
            self.amount = amount
            self.unitAmountInDecimal = unitAmountInDecimal
            self.quantityInDecimal = quantityInDecimal
            self.amountInDecimal = amountInDecimal
            self.entityType = entityType
            self.entityId = entityId
            self.itemLevelDiscount1EntityId = itemLevelDiscount1EntityId
            self.itemLevelDiscount1Amount = itemLevelDiscount1Amount
            self.itemLevelDiscount2EntityId = itemLevelDiscount2EntityId
            self.itemLevelDiscount2Amount = itemLevelDiscount2Amount
            self.tax1Name = tax1Name
            self.tax1Amount = tax1Amount
            self.tax2Name = tax2Name
            self.tax2Amount = tax2Amount
            self.tax3Name = tax3Name
            self.tax3Amount = tax3Amount
            self.tax4Name = tax4Name
            self.tax4Amount = tax4Amount
            self.tax5Name = tax5Name
            self.tax5Amount = tax5Amount
            self.tax6Name = tax6Name
            self.tax6Amount = tax6Amount
            self.tax7Name = tax7Name
            self.tax7Amount = tax7Amount
            self.tax8Name = tax8Name
            self.tax8Amount = tax8Amount
            self.tax9Name = tax9Name
            self.tax9Amount = tax9Amount
            self.tax10Name = tax10Name
            self.tax10Amount = tax10Amount
            self.isPartialTaxApplied = isPartialTaxApplied
            self.taxableAmount = taxableAmount
            self.taxExemptReason = taxExemptReason
            self.prorationMode = prorationMode
            self.createdAt = createdAt
        }
    }
}

extension ChargebeeContracts3.Invoices.ImportInvoice.Request.Create {
    @Form(keys: .snake)
    public struct PaymentReferenceNumbers: Hashable, Sendable, Form.Coded {
        public var type: [ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.PaymentReferenceNumbers.TypeValue]
        public var number: [String]
        public var id: [String]?

        public init(type: [ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.PaymentReferenceNumbers.TypeValue], number: [String], id: [String]? = nil) {
            self.type = type
            self.number = number
            self.id = id
        }
    }
}

extension ChargebeeContracts3.Invoices.ImportInvoice.Request.Create {
    @Form(keys: .snake)
    public struct LineItemTiers: Hashable, Sendable, Form.Coded {
        public var lineItemId: [String]
        public var startingUnit: [Int32]?
        public var endingUnit: [Int32]?
        public var quantityUsed: [Int32]?
        public var unitAmount: [Int64]?
        public var startingUnitInDecimal: [String]?
        public var endingUnitInDecimal: [String]?
        public var quantityUsedInDecimal: [String]?
        public var unitAmountInDecimal: [String]?

        public init(
            lineItemId: [String],
            startingUnit: [Int32]? = nil,
            endingUnit: [Int32]? = nil,
            quantityUsed: [Int32]? = nil,
            unitAmount: [Int64]? = nil,
            startingUnitInDecimal: [String]? = nil,
            endingUnitInDecimal: [String]? = nil,
            quantityUsedInDecimal: [String]? = nil,
            unitAmountInDecimal: [String]? = nil
        ) {
            self.lineItemId = lineItemId
            self.startingUnit = startingUnit
            self.endingUnit = endingUnit
            self.quantityUsed = quantityUsed
            self.unitAmount = unitAmount
            self.startingUnitInDecimal = startingUnitInDecimal
            self.endingUnitInDecimal = endingUnitInDecimal
            self.quantityUsedInDecimal = quantityUsedInDecimal
            self.unitAmountInDecimal = unitAmountInDecimal
        }
    }
}

extension ChargebeeContracts3.Invoices.ImportInvoice.Request.Create {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var entityType: [ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.Discounts.EntityType]
        public var amount: [Int64]
        public var lineItemId: [String]?
        public var entityId: [String]?
        public var description: [String]?

        public init(
            entityType: [ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.Discounts.EntityType],
            amount: [Int64],
            lineItemId: [String]? = nil,
            entityId: [String]? = nil,
            description: [String]? = nil
        ) {
            self.entityType = entityType
            self.amount = amount
            self.lineItemId = lineItemId
            self.entityId = entityId
            self.description = description
        }
    }
}

extension ChargebeeContracts3.Invoices.ImportInvoice.Request.Create {
    @Form(keys: .snake)
    public struct Taxes: Hashable, Sendable, Form.Coded {
        public var name: [String]
        public var rate: [Double]
        public var amount: [Int64]?
        public var description: [String]?
        public var jurisType: [ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.Taxes.JurisType]?
        public var jurisName: [String]?
        public var jurisCode: [String]?

        public init(
            name: [String],
            rate: [Double],
            amount: [Int64]? = nil,
            description: [String]? = nil,
            jurisType: [ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.Taxes.JurisType]? = nil,
            jurisName: [String]? = nil,
            jurisCode: [String]? = nil
        ) {
            self.name = name
            self.rate = rate
            self.amount = amount
            self.description = description
            self.jurisType = jurisType
            self.jurisName = jurisName
            self.jurisCode = jurisCode
        }
    }
}

extension ChargebeeContracts3.Invoices.ImportInvoice.Request.Create {
    @Form(keys: .snake)
    public struct Payments: Hashable, Sendable, Form.Coded {
        public var amount: [Int64]
        public var paymentMethod: [ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.Payments.PaymentMethod]
        public var id: [String]?
        public var date: [Int64]?
        public var referenceNumber: [String]?

        public init(
            amount: [Int64],
            paymentMethod: [ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.Payments.PaymentMethod],
            id: [String]? = nil,
            date: [Int64]? = nil,
            referenceNumber: [String]? = nil
        ) {
            self.amount = amount
            self.paymentMethod = paymentMethod
            self.id = id
            self.date = date
            self.referenceNumber = referenceNumber
        }
    }
}

extension ChargebeeContracts3.Invoices.ImportInvoice.Request.Create {
    @Form(keys: .snake)
    public struct Notes: Hashable, Sendable, Form.Coded {
        public var entityType: [ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.Notes.EntityType]?
        public var entityId: [String]?
        public var note: [String]?

        public init(entityType: [ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.Notes.EntityType]? = nil, entityId: [String]? = nil, note: [String]? = nil) {
            self.entityType = entityType
            self.entityId = entityId
            self.note = note
        }
    }
}

extension ChargebeeContracts3.Invoices.ImportInvoice.Request.Create {
    @Form(keys: .snake)
    public struct LineItemAddresses: Hashable, Sendable, Form.Coded {
        public var lineItemId: [String]?
        public var firstName: [String]?
        public var lastName: [String]?
        public var email: [Coder::Coder.Text<Email::Email.Address>]?
        public var company: [String]?
        public var phone: [String]?
        public var line1: [String]?
        public var line2: [String]?
        public var line3: [String]?
        public var city: [String]?
        public var stateCode: [String]?
        public var state: [String]?
        public var zip: [String]?
        public var country: [String]?
        public var validationStatus: [ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.LineItemAddresses.ValidationStatus]?

        public init(
            lineItemId: [String]? = nil,
            firstName: [String]? = nil,
            lastName: [String]? = nil,
            email: [Coder::Coder.Text<Email::Email.Address>]? = nil,
            company: [String]? = nil,
            phone: [String]? = nil,
            line1: [String]? = nil,
            line2: [String]? = nil,
            line3: [String]? = nil,
            city: [String]? = nil,
            stateCode: [String]? = nil,
            state: [String]? = nil,
            zip: [String]? = nil,
            country: [String]? = nil,
            validationStatus: [ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.LineItemAddresses.ValidationStatus]? = nil
        ) {
            self.lineItemId = lineItemId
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
