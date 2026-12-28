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

extension ChargebeeContracts3.CreditNotes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ImportCreditNote: ImportCreditNote.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.CreateHeaders,
                _ request: ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.CreditNotes.ImportCreditNote.Reply.Create
        }
    }
}

extension ChargebeeContracts3.CreditNotes.ImportCreditNote: HTTP.Interface {}

extension ChargebeeContracts3.CreditNotes.ImportCreditNote.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/credit_notes/import_credit_note"
        HTTP.Header.record(ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.self)
    }
}

extension ChargebeeContracts3.CreditNotes.ImportCreditNote {
    public enum Request {}
}

extension ChargebeeContracts3.CreditNotes.ImportCreditNote.Request {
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

extension ChargebeeContracts3.CreditNotes.ImportCreditNote.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var id: String
        public var referenceInvoiceId: String
        public var type: ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.TypeValue
        public var createReasonCode: String
        public var date: Int64
        public var customerId: String?
        public var subscriptionId: String?
        public var currencyCode: String?
        public var customerNotes: String?
        public var status: ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.Status?
        public var total: Int64?
        public var refundedAt: Int64?
        public var voidedAt: Int64?
        public var subTotal: Int64?
        public var roundOffAmount: Int64?
        public var fractionalCorrection: Int64?
        public var vatNumberPrefix: String?
        public var lineItems: ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.LineItems?
        public var lineItemTiers: ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.LineItemTiers?
        public var discounts: ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.Discounts?
        public var taxes: ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.Taxes?
        public var allocations: ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.Allocations?
        public var linkedRefunds: ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.LinkedRefunds?
        @Remaining
        public var additional: [String: String]

        @inline(never)
        public init(
            id: String,
            referenceInvoiceId: String,
            type: ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.TypeValue,
            createReasonCode: String,
            date: Int64,
            customerId: String? = nil,
            subscriptionId: String? = nil,
            currencyCode: String? = nil,
            customerNotes: String? = nil,
            status: ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.Status? = nil,
            total: Int64? = nil,
            refundedAt: Int64? = nil,
            voidedAt: Int64? = nil,
            subTotal: Int64? = nil,
            roundOffAmount: Int64? = nil,
            fractionalCorrection: Int64? = nil,
            vatNumberPrefix: String? = nil,
            lineItems: ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.LineItems? = nil,
            lineItemTiers: ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.LineItemTiers? = nil,
            discounts: ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.Discounts? = nil,
            taxes: ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.Taxes? = nil,
            allocations: ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.Allocations? = nil,
            linkedRefunds: ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.LinkedRefunds? = nil,
            additional: [String: String] = [:]
        ) {
            self.id = id
            self.referenceInvoiceId = referenceInvoiceId
            self.type = type
            self.createReasonCode = createReasonCode
            self.date = date
            self.customerId = customerId
            self.subscriptionId = subscriptionId
            self.currencyCode = currencyCode
            self.customerNotes = customerNotes
            self.status = status
            self.total = total
            self.refundedAt = refundedAt
            self.voidedAt = voidedAt
            self.subTotal = subTotal
            self.roundOffAmount = roundOffAmount
            self.fractionalCorrection = fractionalCorrection
            self.vatNumberPrefix = vatNumberPrefix
            self.lineItems = lineItems
            self.lineItemTiers = lineItemTiers
            self.discounts = discounts
            self.taxes = taxes
            self.allocations = allocations
            self.linkedRefunds = linkedRefunds
            self.additional = additional
        }
    }
}

extension ChargebeeContracts3.CreditNotes.ImportCreditNote {
    public enum Reply {}
}

extension ChargebeeContracts3.CreditNotes.ImportCreditNote.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var creditNote: Chargebee.CreditNote

        @inline(never)
        public init(creditNote: Chargebee.CreditNote) {
            self.creditNote = creditNote
        }
    }
}

extension ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.CreateHeaders {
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

extension ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.CreateHeaders {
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

extension ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.Status {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.LineItems.EntityType {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.LineItems.ProrationMode {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.LineItems {
    public enum EntityType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adhoc
        case planItemPrice = "plan_item_price"
        case addonItemPrice = "addon_item_price"
        case chargeItemPrice = "charge_item_price"
    }
}

extension ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.LineItems {
    public enum ProrationMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case reset
        case delta
        case servicePeriodRevision = "service_period_revision"
        case adjustedTerm = "adjusted_term"
    }
}

extension ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.Discounts.EntityType {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.Discounts {
    public enum EntityType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case itemLevelCoupon = "item_level_coupon"
        case documentLevelCoupon = "document_level_coupon"
        case promotionalCredits = "promotional_credits"
        case itemLevelDiscount = "item_level_discount"
        case documentLevelDiscount = "document_level_discount"
    }
}

extension ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.Taxes.JurisType {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.Taxes {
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

extension ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.LinkedRefunds.PaymentMethod {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.LinkedRefunds {
    public enum PaymentMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cash
        case check
        case bankTransfer = "bank_transfer"
        case other
        case custom
    }
}

extension ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adjustment
        case refundable
        case store
    }
}

extension ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adjusted
        case refunded
        case refundDue = "refund_due"
        case voided
    }
}

extension ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create {
    @Form(keys: .snake)
    public struct LineItems: Hashable, Sendable, Form.Coded {
        public var description: [String]
        public var referenceLineItemId: [String]?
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
        public var entityType: [ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.LineItems.EntityType]?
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
        public var prorationMode: [ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.LineItems.ProrationMode]?

        public init(
            description: [String],
            referenceLineItemId: [String]? = nil,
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
            entityType: [ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.LineItems.EntityType]? = nil,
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
            prorationMode: [ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.LineItems.ProrationMode]? = nil
        ) {
            self.description = description
            self.referenceLineItemId = referenceLineItemId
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
            self.prorationMode = prorationMode
        }
    }
}

extension ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create {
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

extension ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var entityType: [ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.Discounts.EntityType]
        public var amount: [Int64]
        public var lineItemId: [String]?
        public var entityId: [String]?
        public var description: [String]?

        public init(
            entityType: [ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.Discounts.EntityType],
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

extension ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create {
    @Form(keys: .snake)
    public struct Taxes: Hashable, Sendable, Form.Coded {
        public var name: [String]
        public var rate: [Double]
        public var amount: [Int64]?
        public var description: [String]?
        public var jurisType: [ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.Taxes.JurisType]?
        public var jurisName: [String]?
        public var jurisCode: [String]?

        public init(
            name: [String],
            rate: [Double],
            amount: [Int64]? = nil,
            description: [String]? = nil,
            jurisType: [ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.Taxes.JurisType]? = nil,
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

extension ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create {
    @Form(keys: .snake)
    public struct Allocations: Hashable, Sendable, Form.Coded {
        public var invoiceId: [String]
        public var allocatedAmount: [Int64]
        public var allocatedAt: [Int64]

        public init(invoiceId: [String], allocatedAmount: [Int64], allocatedAt: [Int64]) {
            self.invoiceId = invoiceId
            self.allocatedAmount = allocatedAmount
            self.allocatedAt = allocatedAt
        }
    }
}

extension ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create {
    @Form(keys: .snake)
    public struct LinkedRefunds: Hashable, Sendable, Form.Coded {
        public var amount: [Int64]
        public var paymentMethod: [ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.LinkedRefunds.PaymentMethod]
        public var date: [Int64]
        public var id: [String]?
        public var referenceNumber: [String]?

        public init(
            amount: [Int64],
            paymentMethod: [ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.LinkedRefunds.PaymentMethod],
            date: [Int64],
            id: [String]? = nil,
            referenceNumber: [String]? = nil
        ) {
            self.amount = amount
            self.paymentMethod = paymentMethod
            self.date = date
            self.id = id
            self.referenceNumber = referenceNumber
        }
    }
}
