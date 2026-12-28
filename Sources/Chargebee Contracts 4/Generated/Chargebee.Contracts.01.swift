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

extension ChargebeeContracts4.Orders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ImportOrder: ImportOrder.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ChargebeeContracts4.Orders.ImportOrder.Request.CreateHeaders,
                _ request: ChargebeeContracts4.Orders.ImportOrder.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Orders.ImportOrder.Reply.Create
        }
    }
}

extension ChargebeeContracts4.Orders.ImportOrder: HTTP.Interface {}

extension ChargebeeContracts4.Orders.ImportOrder.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/orders/import_order"
        HTTP.Header.record(ChargebeeContracts4.Orders.ImportOrder.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts4.Orders.ImportOrder.Request.Create.self)
    }
}

extension ChargebeeContracts4.Orders.ImportOrder {
    public enum Request {}
}

extension ChargebeeContracts4.Orders.ImportOrder.Request {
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

extension ChargebeeContracts4.Orders.ImportOrder.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var invoiceId: String
        public var status: ChargebeeContracts4.Orders.ImportOrder.Request.Create.Status
        public var createdAt: Int64
        public var orderDate: Int64
        public var shippingDate: Int64
        public var id: String?
        public var documentNumber: String?
        public var subscriptionId: String?
        public var customerId: String?
        public var referenceId: String?
        public var fulfillmentStatus: String?
        public var note: String?
        public var trackingId: String?
        public var trackingUrl: String?
        public var batchId: String?
        public var shipmentCarrier: String?
        public var shippingCutOffDate: Int64?
        public var deliveredAt: Int64?
        public var shippedAt: Int64?
        public var cancelledAt: Int64?
        public var cancellationReason: ChargebeeContracts4.Orders.ImportOrder.Request.Create.CancellationReason?
        public var refundableCreditsIssued: Int64?
        public var shippingAddress: ChargebeeContracts4.Orders.ImportOrder.Request.Create.ShippingAddress?
        public var billingAddress: ChargebeeContracts4.Orders.ImportOrder.Request.Create.BillingAddress?

        @inline(never)
        public init(
            invoiceId: String,
            status: ChargebeeContracts4.Orders.ImportOrder.Request.Create.Status,
            createdAt: Int64,
            orderDate: Int64,
            shippingDate: Int64,
            id: String? = nil,
            documentNumber: String? = nil,
            subscriptionId: String? = nil,
            customerId: String? = nil,
            referenceId: String? = nil,
            fulfillmentStatus: String? = nil,
            note: String? = nil,
            trackingId: String? = nil,
            trackingUrl: String? = nil,
            batchId: String? = nil,
            shipmentCarrier: String? = nil,
            shippingCutOffDate: Int64? = nil,
            deliveredAt: Int64? = nil,
            shippedAt: Int64? = nil,
            cancelledAt: Int64? = nil,
            cancellationReason: ChargebeeContracts4.Orders.ImportOrder.Request.Create.CancellationReason? = nil,
            refundableCreditsIssued: Int64? = nil,
            shippingAddress: ChargebeeContracts4.Orders.ImportOrder.Request.Create.ShippingAddress? = nil,
            billingAddress: ChargebeeContracts4.Orders.ImportOrder.Request.Create.BillingAddress? = nil
        ) {
            self.invoiceId = invoiceId
            self.status = status
            self.createdAt = createdAt
            self.orderDate = orderDate
            self.shippingDate = shippingDate
            self.id = id
            self.documentNumber = documentNumber
            self.subscriptionId = subscriptionId
            self.customerId = customerId
            self.referenceId = referenceId
            self.fulfillmentStatus = fulfillmentStatus
            self.note = note
            self.trackingId = trackingId
            self.trackingUrl = trackingUrl
            self.batchId = batchId
            self.shipmentCarrier = shipmentCarrier
            self.shippingCutOffDate = shippingCutOffDate
            self.deliveredAt = deliveredAt
            self.shippedAt = shippedAt
            self.cancelledAt = cancelledAt
            self.cancellationReason = cancellationReason
            self.refundableCreditsIssued = refundableCreditsIssued
            self.shippingAddress = shippingAddress
            self.billingAddress = billingAddress
        }
    }
}

extension ChargebeeContracts4.Orders.ImportOrder {
    public enum Reply {}
}

extension ChargebeeContracts4.Orders.ImportOrder.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var order: Chargebee.Order

        @inline(never)
        public init(order: Chargebee.Order) {
            self.order = order
        }
    }
}

extension ChargebeeContracts4.Orders.ImportOrder.Request.CreateHeaders {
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

extension ChargebeeContracts4.Orders.ImportOrder.Request.CreateHeaders {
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

extension ChargebeeContracts4.Orders.ImportOrder.Request.Create.Status {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Orders.ImportOrder.Request.Create.CancellationReason {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Orders.ImportOrder.Request.Create.ShippingAddress.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Orders.ImportOrder.Request.Create.ShippingAddress {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts4.Orders.ImportOrder.Request.Create.BillingAddress.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Orders.ImportOrder.Request.Create.BillingAddress {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts4.Orders.ImportOrder.Request.Create {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cancelled
        case queued
        case awaitingShipment = "awaiting_shipment"
        case onHold = "on_hold"
        case delivered
        case shipped
        case partiallyDelivered = "partially_delivered"
        case returned
    }
}

extension ChargebeeContracts4.Orders.ImportOrder.Request.Create {
    public enum CancellationReason: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case shippingCutOffPassed = "shipping_cut_off_passed"
        case productUnsatisfactory = "product_unsatisfactory"
        case thirdPartyCancellation = "third_party_cancellation"
        case productNotRequired = "product_not_required"
        case deliveryDateMissed = "delivery_date_missed"
        case alternativeFound = "alternative_found"
        case invoiceWrittenOff = "invoice_written_off"
        case invoiceVoided = "invoice_voided"
        case fraudulentTransaction = "fraudulent_transaction"
        case paymentDeclined = "payment_declined"
        case subscriptionCancelled = "subscription_cancelled"
        case productNotAvailable = "product_not_available"
        case others
        case orderResent = "order_resent"
    }
}

extension ChargebeeContracts4.Orders.ImportOrder.Request.Create {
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
        public var validationStatus: ChargebeeContracts4.Orders.ImportOrder.Request.Create.ShippingAddress.ValidationStatus?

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
            validationStatus: ChargebeeContracts4.Orders.ImportOrder.Request.Create.ShippingAddress.ValidationStatus? = nil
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

extension ChargebeeContracts4.Orders.ImportOrder.Request.Create {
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
        public var validationStatus: ChargebeeContracts4.Orders.ImportOrder.Request.Create.BillingAddress.ValidationStatus?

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
            validationStatus: ChargebeeContracts4.Orders.ImportOrder.Request.Create.BillingAddress.ValidationStatus? = nil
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
