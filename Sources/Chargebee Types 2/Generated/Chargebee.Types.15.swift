public import Chargebee_Types_1
public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Order: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var priceType: Chargebee.Order.PriceType
        public var createdAt: Int64
        public var isResent: Bool
        public var deleted: Bool
        public var documentNumber: String?
        public var invoiceId: String?
        public var subscriptionId: String?
        public var customerId: String?
        public var status: Chargebee.Order.Status?
        public var cancellationReason: Chargebee.Order.CancellationReason?
        public var paymentStatus: Chargebee.Order.PaymentStatus?
        public var orderType: Chargebee.Order.OrderType?
        public var referenceId: String?
        public var fulfillmentStatus: String?
        public var orderDate: Int64?
        public var shippingDate: Int64?
        public var note: String?
        public var trackingId: String?
        public var trackingUrl: String?
        public var batchId: String?
        public var createdBy: String?
        public var shipmentCarrier: String?
        public var invoiceRoundOffAmount: Int64?
        public var tax: Int64?
        public var amountPaid: Int64?
        public var amountAdjusted: Int64?
        public var refundableCreditsIssued: Int64?
        public var refundableCredits: Int64?
        public var roundingAdjustement: Int64?
        public var paidOn: Int64?
        public var shippingCutOffDate: Int64?
        public var statusUpdateAt: Int64?
        public var deliveredAt: Int64?
        public var shippedAt: Int64?
        public var resourceVersion: Int64?
        public var updatedAt: Int64?
        public var cancelledAt: Int64?
        public var resentStatus: Chargebee.Order.ResentStatus?
        public var originalOrderId: String?
        public var discount: Int64?
        public var subTotal: Int64?
        public var total: Int64?
        public var currencyCode: String?
        public var isGifted: Bool?
        public var giftNote: String?
        public var giftId: String?
        public var resendReason: String?
        public var businessEntityId: String?
        public var orderLineItems: [Chargebee.Order.OrderLineItems]?
        public var shippingAddress: Chargebee.Order.ShippingAddress?
        public var billingAddress: Chargebee.Order.BillingAddress?
        public var lineItemTaxes: [Chargebee.Order.LineItemTaxes]?
        public var lineItemDiscounts: [Chargebee.Order.LineItemDiscounts]?
        public var linkedCreditNotes: [Chargebee.Order.LinkedCreditNotes]?
        public var resentOrders: [Chargebee.Order.ResentOrders]?

        @inline(never)
        public init(
            id: String,
            priceType: Chargebee.Order.PriceType,
            createdAt: Int64,
            isResent: Bool,
            deleted: Bool,
            documentNumber: String? = nil,
            invoiceId: String? = nil,
            subscriptionId: String? = nil,
            customerId: String? = nil,
            status: Chargebee.Order.Status? = nil,
            cancellationReason: Chargebee.Order.CancellationReason? = nil,
            paymentStatus: Chargebee.Order.PaymentStatus? = nil,
            orderType: Chargebee.Order.OrderType? = nil,
            referenceId: String? = nil,
            fulfillmentStatus: String? = nil,
            orderDate: Int64? = nil,
            shippingDate: Int64? = nil,
            note: String? = nil,
            trackingId: String? = nil,
            trackingUrl: String? = nil,
            batchId: String? = nil,
            createdBy: String? = nil,
            shipmentCarrier: String? = nil,
            invoiceRoundOffAmount: Int64? = nil,
            tax: Int64? = nil,
            amountPaid: Int64? = nil,
            amountAdjusted: Int64? = nil,
            refundableCreditsIssued: Int64? = nil,
            refundableCredits: Int64? = nil,
            roundingAdjustement: Int64? = nil,
            paidOn: Int64? = nil,
            shippingCutOffDate: Int64? = nil,
            statusUpdateAt: Int64? = nil,
            deliveredAt: Int64? = nil,
            shippedAt: Int64? = nil,
            resourceVersion: Int64? = nil,
            updatedAt: Int64? = nil,
            cancelledAt: Int64? = nil,
            resentStatus: Chargebee.Order.ResentStatus? = nil,
            originalOrderId: String? = nil,
            discount: Int64? = nil,
            subTotal: Int64? = nil,
            total: Int64? = nil,
            currencyCode: String? = nil,
            isGifted: Bool? = nil,
            giftNote: String? = nil,
            giftId: String? = nil,
            resendReason: String? = nil,
            businessEntityId: String? = nil,
            orderLineItems: [Chargebee.Order.OrderLineItems]? = nil,
            shippingAddress: Chargebee.Order.ShippingAddress? = nil,
            billingAddress: Chargebee.Order.BillingAddress? = nil,
            lineItemTaxes: [Chargebee.Order.LineItemTaxes]? = nil,
            lineItemDiscounts: [Chargebee.Order.LineItemDiscounts]? = nil,
            linkedCreditNotes: [Chargebee.Order.LinkedCreditNotes]? = nil,
            resentOrders: [Chargebee.Order.ResentOrders]? = nil
        ) {
            self.id = id
            self.priceType = priceType
            self.createdAt = createdAt
            self.isResent = isResent
            self.deleted = deleted
            self.documentNumber = documentNumber
            self.invoiceId = invoiceId
            self.subscriptionId = subscriptionId
            self.customerId = customerId
            self.status = status
            self.cancellationReason = cancellationReason
            self.paymentStatus = paymentStatus
            self.orderType = orderType
            self.referenceId = referenceId
            self.fulfillmentStatus = fulfillmentStatus
            self.orderDate = orderDate
            self.shippingDate = shippingDate
            self.note = note
            self.trackingId = trackingId
            self.trackingUrl = trackingUrl
            self.batchId = batchId
            self.createdBy = createdBy
            self.shipmentCarrier = shipmentCarrier
            self.invoiceRoundOffAmount = invoiceRoundOffAmount
            self.tax = tax
            self.amountPaid = amountPaid
            self.amountAdjusted = amountAdjusted
            self.refundableCreditsIssued = refundableCreditsIssued
            self.refundableCredits = refundableCredits
            self.roundingAdjustement = roundingAdjustement
            self.paidOn = paidOn
            self.shippingCutOffDate = shippingCutOffDate
            self.statusUpdateAt = statusUpdateAt
            self.deliveredAt = deliveredAt
            self.shippedAt = shippedAt
            self.resourceVersion = resourceVersion
            self.updatedAt = updatedAt
            self.cancelledAt = cancelledAt
            self.resentStatus = resentStatus
            self.originalOrderId = originalOrderId
            self.discount = discount
            self.subTotal = subTotal
            self.total = total
            self.currencyCode = currencyCode
            self.isGifted = isGifted
            self.giftNote = giftNote
            self.giftId = giftId
            self.resendReason = resendReason
            self.businessEntityId = businessEntityId
            self.orderLineItems = orderLineItems
            self.shippingAddress = shippingAddress
            self.billingAddress = billingAddress
            self.lineItemTaxes = lineItemTaxes
            self.lineItemDiscounts = lineItemDiscounts
            self.linkedCreditNotes = linkedCreditNotes
            self.resentOrders = resentOrders
        }
    }
}

extension Chargebee.Order.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "new": .new
            case "processing": .processing
            case "complete": .complete
            case "cancelled": .cancelled
            case "voided": .voided
            case "queued": .queued
            case "awaiting_shipment": .awaitingShipment
            case "on_hold": .onHold
            case "delivered": .delivered
            case "shipped": .shipped
            case "partially_delivered": .partiallyDelivered
            case "returned": .returned
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .new: "new"
        case .processing: "processing"
        case .complete: "complete"
        case .cancelled: "cancelled"
        case .voided: "voided"
        case .queued: "queued"
        case .awaitingShipment: "awaiting_shipment"
        case .onHold: "on_hold"
        case .delivered: "delivered"
        case .shipped: "shipped"
        case .partiallyDelivered: "partially_delivered"
        case .returned: "returned"
        case .other(let value): value
        }
    }
}

extension Chargebee.Order.CancellationReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "shipping_cut_off_passed": .shippingCutOffPassed
            case "product_unsatisfactory": .productUnsatisfactory
            case "third_party_cancellation": .thirdPartyCancellation
            case "product_not_required": .productNotRequired
            case "delivery_date_missed": .deliveryDateMissed
            case "alternative_found": .alternativeFound
            case "invoice_written_off": .invoiceWrittenOff
            case "invoice_voided": .invoiceVoided
            case "fraudulent_transaction": .fraudulentTransaction
            case "payment_declined": .paymentDeclined
            case "subscription_cancelled": .subscriptionCancelled
            case "product_not_available": .productNotAvailable
            case "others": .others
            case "order_resent": .orderResent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .shippingCutOffPassed: "shipping_cut_off_passed"
        case .productUnsatisfactory: "product_unsatisfactory"
        case .thirdPartyCancellation: "third_party_cancellation"
        case .productNotRequired: "product_not_required"
        case .deliveryDateMissed: "delivery_date_missed"
        case .alternativeFound: "alternative_found"
        case .invoiceWrittenOff: "invoice_written_off"
        case .invoiceVoided: "invoice_voided"
        case .fraudulentTransaction: "fraudulent_transaction"
        case .paymentDeclined: "payment_declined"
        case .subscriptionCancelled: "subscription_cancelled"
        case .productNotAvailable: "product_not_available"
        case .others: "others"
        case .orderResent: "order_resent"
        case .other(let value): value
        }
    }
}

extension Chargebee.Order.PaymentStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "not_paid": .notPaid
            case "paid": .paid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notPaid: "not_paid"
        case .paid: "paid"
        case .other(let value): value
        }
    }
}

extension Chargebee.Order.OrderType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "manual": .manual
            case "system_generated": .systemGenerated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .manual: "manual"
        case .systemGenerated: "system_generated"
        case .other(let value): value
        }
    }
}

extension Chargebee.Order.PriceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tax_exclusive": .taxExclusive
            case "tax_inclusive": .taxInclusive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .taxExclusive: "tax_exclusive"
        case .taxInclusive: "tax_inclusive"
        case .other(let value): value
        }
    }
}

extension Chargebee.Order.ResentStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fully_resent": .fullyResent
            case "partially_resent": .partiallyResent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fullyResent: "fully_resent"
        case .partiallyResent: "partially_resent"
        case .other(let value): value
        }
    }
}

extension Chargebee.Order.OrderLineItems.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "awaiting_shipment": .awaitingShipment
            case "on_hold": .onHold
            case "delivered": .delivered
            case "shipped": .shipped
            case "partially_delivered": .partiallyDelivered
            case "returned": .returned
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "queued"
        case .awaitingShipment: "awaiting_shipment"
        case .onHold: "on_hold"
        case .delivered: "delivered"
        case .shipped: "shipped"
        case .partiallyDelivered: "partially_delivered"
        case .returned: "returned"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension Chargebee.Order.OrderLineItems.EntityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "adhoc": .adhoc
            case "plan_item_price": .planItemPrice
            case "addon_item_price": .addonItemPrice
            case "charge_item_price": .chargeItemPrice
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adhoc: "adhoc"
        case .planItemPrice: "plan_item_price"
        case .addonItemPrice: "addon_item_price"
        case .chargeItemPrice: "charge_item_price"
        case .other(let value): value
        }
    }
}

extension Chargebee.Order.OrderLineItems {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case awaitingShipment
        case onHold
        case delivered
        case shipped
        case partiallyDelivered
        case returned
        case cancelled
        case other(String)
    }
}

extension Chargebee.Order.OrderLineItems {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adhoc
        case planItemPrice
        case addonItemPrice
        case chargeItemPrice
        case other(String)
    }
}

extension Chargebee.Order.ShippingAddress.ValidationStatus {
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

extension Chargebee.Order.ShippingAddress {
    public enum ValidationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notValidated
        case valid
        case partiallyValid
        case invalid
        case other(String)
    }
}

extension Chargebee.Order.BillingAddress.ValidationStatus {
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

extension Chargebee.Order.BillingAddress {
    public enum ValidationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notValidated
        case valid
        case partiallyValid
        case invalid
        case other(String)
    }
}

extension Chargebee.Order.LineItemTaxes.TaxJurisType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "country": .country
            case "federal": .federal
            case "state": .state
            case "county": .county
            case "city": .city
            case "special": .special
            case "unincorporated": .unincorporated
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .country: "country"
        case .federal: "federal"
        case .state: "state"
        case .county: "county"
        case .city: "city"
        case .special: "special"
        case .unincorporated: "unincorporated"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Chargebee.Order.LineItemTaxes {
    public enum TaxJurisType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case country
        case federal
        case state
        case county
        case city
        case special
        case unincorporated
        case other
        case otherValue(String)
    }
}

extension Chargebee.Order.LineItemDiscounts.DiscountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "item_level_coupon": .itemLevelCoupon
            case "document_level_coupon": .documentLevelCoupon
            case "promotional_credits": .promotionalCredits
            case "prorated_credits": .proratedCredits
            case "custom_discount": .customDiscount
            case "item_level_discount": .itemLevelDiscount
            case "document_level_discount": .documentLevelDiscount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .itemLevelCoupon: "item_level_coupon"
        case .documentLevelCoupon: "document_level_coupon"
        case .promotionalCredits: "promotional_credits"
        case .proratedCredits: "prorated_credits"
        case .customDiscount: "custom_discount"
        case .itemLevelDiscount: "item_level_discount"
        case .documentLevelDiscount: "document_level_discount"
        case .other(let value): value
        }
    }
}

extension Chargebee.Order.LineItemDiscounts {
    public enum DiscountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case itemLevelCoupon
        case documentLevelCoupon
        case promotionalCredits
        case proratedCredits
        case customDiscount
        case itemLevelDiscount
        case documentLevelDiscount
        case other(String)
    }
}

extension Chargebee.Order.LinkedCreditNotes.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "adjustment": .adjustment
            case "refundable": .refundable
            case "store": .store
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adjustment: "adjustment"
        case .refundable: "refundable"
        case .store: "store"
        case .other(let value): value
        }
    }
}

extension Chargebee.Order.LinkedCreditNotes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "adjusted": .adjusted
            case "refunded": .refunded
            case "refund_due": .refundDue
            case "voided": .voided
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adjusted: "adjusted"
        case .refunded: "refunded"
        case .refundDue: "refund_due"
        case .voided: "voided"
        case .other(let value): value
        }
    }
}

extension Chargebee.Order.LinkedCreditNotes {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adjustment
        case refundable
        case store
        case other(String)
    }
}

extension Chargebee.Order.LinkedCreditNotes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adjusted
        case refunded
        case refundDue
        case voided
        case other(String)
    }
}

extension Chargebee.Order {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case new
        case processing
        case complete
        case cancelled
        case voided
        case queued
        case awaitingShipment
        case onHold
        case delivered
        case shipped
        case partiallyDelivered
        case returned
        case other(String)
    }
}

extension Chargebee.Order {
    public enum CancellationReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case shippingCutOffPassed
        case productUnsatisfactory
        case thirdPartyCancellation
        case productNotRequired
        case deliveryDateMissed
        case alternativeFound
        case invoiceWrittenOff
        case invoiceVoided
        case fraudulentTransaction
        case paymentDeclined
        case subscriptionCancelled
        case productNotAvailable
        case others
        case orderResent
        case other(String)
    }
}

extension Chargebee.Order {
    public enum PaymentStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notPaid
        case paid
        case other(String)
    }
}

extension Chargebee.Order {
    public enum OrderType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case manual
        case systemGenerated
        case other(String)
    }
}

extension Chargebee.Order {
    public enum PriceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case taxExclusive
        case taxInclusive
        case other(String)
    }
}

extension Chargebee.Order {
    public enum ResentStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fullyResent
        case partiallyResent
        case other(String)
    }
}

extension Chargebee.Order {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderLineItems: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var invoiceId: String
        public var invoiceLineItemId: String
        public var isShippable: Bool
        public var entityType: Chargebee.Order.OrderLineItems.EntityType
        public var unitPrice: Int64?
        public var description: String?
        public var amount: Int64?
        public var fulfillmentQuantity: Int32?
        public var fulfillmentAmount: Int64?
        public var taxAmount: Int64?
        public var amountPaid: Int64?
        public var amountAdjusted: Int64?
        public var refundableCreditsIssued: Int64?
        public var refundableCredits: Int64?
        public var sku: String?
        public var status: Chargebee.Order.OrderLineItems.Status?
        public var itemLevelDiscountAmount: Int64?
        public var discountAmount: Int64?
        public var entityId: String?

        public init(
            id: String,
            invoiceId: String,
            invoiceLineItemId: String,
            isShippable: Bool,
            entityType: Chargebee.Order.OrderLineItems.EntityType,
            unitPrice: Int64? = nil,
            description: String? = nil,
            amount: Int64? = nil,
            fulfillmentQuantity: Int32? = nil,
            fulfillmentAmount: Int64? = nil,
            taxAmount: Int64? = nil,
            amountPaid: Int64? = nil,
            amountAdjusted: Int64? = nil,
            refundableCreditsIssued: Int64? = nil,
            refundableCredits: Int64? = nil,
            sku: String? = nil,
            status: Chargebee.Order.OrderLineItems.Status? = nil,
            itemLevelDiscountAmount: Int64? = nil,
            discountAmount: Int64? = nil,
            entityId: String? = nil
        ) {
            self.id = id
            self.invoiceId = invoiceId
            self.invoiceLineItemId = invoiceLineItemId
            self.isShippable = isShippable
            self.entityType = entityType
            self.unitPrice = unitPrice
            self.description = description
            self.amount = amount
            self.fulfillmentQuantity = fulfillmentQuantity
            self.fulfillmentAmount = fulfillmentAmount
            self.taxAmount = taxAmount
            self.amountPaid = amountPaid
            self.amountAdjusted = amountAdjusted
            self.refundableCreditsIssued = refundableCreditsIssued
            self.refundableCredits = refundableCredits
            self.sku = sku
            self.status = status
            self.itemLevelDiscountAmount = itemLevelDiscountAmount
            self.discountAmount = discountAmount
            self.entityId = entityId
        }
    }
}

extension Chargebee.Order {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShippingAddress: Hashable, Sendable, JSON.Coded {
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
        public var validationStatus: Chargebee.Order.ShippingAddress.ValidationStatus?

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
            validationStatus: Chargebee.Order.ShippingAddress.ValidationStatus? = nil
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

extension Chargebee.Order {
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
        public var validationStatus: Chargebee.Order.BillingAddress.ValidationStatus?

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
            validationStatus: Chargebee.Order.BillingAddress.ValidationStatus? = nil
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

extension Chargebee.Order {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItemTaxes: Hashable, Sendable, JSON.Coded {
        public var taxName: String
        public var taxRate: Double
        public var taxableAmount: Int64
        public var taxAmount: Int64
        public var lineItemId: String?
        public var dateTo: Int64?
        public var dateFrom: Int64?
        public var proratedTaxableAmount: JSON.Decimal?
        public var isPartialTaxApplied: Bool?
        public var isNonComplianceTax: Bool?
        public var taxJurisType: Chargebee.Order.LineItemTaxes.TaxJurisType?
        public var taxJurisName: String?
        public var taxJurisCode: String?
        public var taxAmountInLocalCurrency: Int64?
        public var localCurrencyCode: String?

        public init(
            taxName: String,
            taxRate: Double,
            taxableAmount: Int64,
            taxAmount: Int64,
            lineItemId: String? = nil,
            dateTo: Int64? = nil,
            dateFrom: Int64? = nil,
            proratedTaxableAmount: JSON.Decimal? = nil,
            isPartialTaxApplied: Bool? = nil,
            isNonComplianceTax: Bool? = nil,
            taxJurisType: Chargebee.Order.LineItemTaxes.TaxJurisType? = nil,
            taxJurisName: String? = nil,
            taxJurisCode: String? = nil,
            taxAmountInLocalCurrency: Int64? = nil,
            localCurrencyCode: String? = nil
        ) {
            self.taxName = taxName
            self.taxRate = taxRate
            self.taxableAmount = taxableAmount
            self.taxAmount = taxAmount
            self.lineItemId = lineItemId
            self.dateTo = dateTo
            self.dateFrom = dateFrom
            self.proratedTaxableAmount = proratedTaxableAmount
            self.isPartialTaxApplied = isPartialTaxApplied
            self.isNonComplianceTax = isNonComplianceTax
            self.taxJurisType = taxJurisType
            self.taxJurisName = taxJurisName
            self.taxJurisCode = taxJurisCode
            self.taxAmountInLocalCurrency = taxAmountInLocalCurrency
            self.localCurrencyCode = localCurrencyCode
        }
    }
}

extension Chargebee.Order {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItemDiscounts: Hashable, Sendable, JSON.Coded {
        public var lineItemId: String
        public var discountType: Chargebee.Order.LineItemDiscounts.DiscountType
        public var discountAmount: Int64
        public var entityId: String?

        public init(lineItemId: String, discountType: Chargebee.Order.LineItemDiscounts.DiscountType, discountAmount: Int64, entityId: String? = nil) {
            self.lineItemId = lineItemId
            self.discountType = discountType
            self.discountAmount = discountAmount
            self.entityId = entityId
        }
    }
}

extension Chargebee.Order {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkedCreditNotes: Hashable, Sendable, JSON.Coded {
        public var type: Chargebee.Order.LinkedCreditNotes.TypeValue
        public var id: String
        public var status: Chargebee.Order.LinkedCreditNotes.Status
        public var amount: Int64?
        public var amountAdjusted: Int64?
        public var amountRefunded: Int64?

        public init(
            type: Chargebee.Order.LinkedCreditNotes.TypeValue,
            id: String,
            status: Chargebee.Order.LinkedCreditNotes.Status,
            amount: Int64? = nil,
            amountAdjusted: Int64? = nil,
            amountRefunded: Int64? = nil
        ) {
            self.type = type
            self.id = id
            self.status = status
            self.amount = amount
            self.amountAdjusted = amountAdjusted
            self.amountRefunded = amountRefunded
        }
    }
}

extension Chargebee.Order {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResentOrders: Hashable, Sendable, JSON.Coded {
        public var orderId: String
        public var reason: String?
        public var amount: Int64?

        public init(orderId: String, reason: String? = nil, amount: Int64? = nil) {
            self.orderId = orderId
            self.reason = reason
            self.amount = amount
        }
    }
}
