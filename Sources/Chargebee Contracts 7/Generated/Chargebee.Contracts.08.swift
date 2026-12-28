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
    public struct PaymentVouchers: PaymentVouchers.Interface, Sendable {
        public protocol Interface {
            func get(paymentVoucherId: String, _ headers: ChargebeeContracts7.PaymentVouchers.Request.GetHeaders) async throws(Chargebee.Failure) -> ChargebeeContracts7.PaymentVouchers.Reply.Get
            func create(
                _ headers: ChargebeeContracts7.PaymentVouchers.Request.CreateHeaders,
                _ request: ChargebeeContracts7.PaymentVouchers.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts7.PaymentVouchers.Reply.Create
        }
    }
}

extension ChargebeeContracts7.PaymentVouchers: HTTP.Interface {}

extension ChargebeeContracts7.PaymentVouchers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/payment_vouchers"
        \.paymentVoucherId
        HTTP.Header.record(ChargebeeContracts7.PaymentVouchers.Request.GetHeaders.self)
    }
}

extension ChargebeeContracts7.PaymentVouchers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/payment_vouchers"
        HTTP.Header.record(ChargebeeContracts7.PaymentVouchers.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts7.PaymentVouchers.Request.Create.self)
    }
}

extension ChargebeeContracts7.PaymentVouchers {
    public enum Request {}
}

extension ChargebeeContracts7.PaymentVouchers.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var chargebeeRequestOriginDevice: String?
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginIp: String?
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts7.PaymentVouchers.Request {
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

extension ChargebeeContracts7.PaymentVouchers.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var customerId: String
        public var paymentSourceId: String?
        public var voucherPaymentSource: ChargebeeContracts7.PaymentVouchers.Request.Create.VoucherPaymentSource?
        public var invoiceAllocations: ChargebeeContracts7.PaymentVouchers.Request.Create.InvoiceAllocations?

        public init(
            customerId: String,
            paymentSourceId: String? = nil,
            voucherPaymentSource: ChargebeeContracts7.PaymentVouchers.Request.Create.VoucherPaymentSource? = nil,
            invoiceAllocations: ChargebeeContracts7.PaymentVouchers.Request.Create.InvoiceAllocations? = nil
        ) {
            self.customerId = customerId
            self.paymentSourceId = paymentSourceId
            self.voucherPaymentSource = voucherPaymentSource
            self.invoiceAllocations = invoiceAllocations
        }
    }
}

extension ChargebeeContracts7.PaymentVouchers {
    public enum Reply {}
}

extension ChargebeeContracts7.PaymentVouchers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var paymentVoucher: Chargebee.PaymentVoucher

        public init(paymentVoucher: Chargebee.PaymentVoucher) {
            self.paymentVoucher = paymentVoucher
        }
    }
}

extension ChargebeeContracts7.PaymentVouchers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var paymentVoucher: Chargebee.PaymentVoucher

        public init(paymentVoucher: Chargebee.PaymentVoucher) {
            self.paymentVoucher = paymentVoucher
        }
    }
}

extension ChargebeeContracts7.PaymentVouchers.Request.GetHeaders {
    public static var names: [String] {
        ["chargebee-request-origin-device", "chargebee-request-origin-user", "chargebee-request-origin-user-encoded", "chargebee-request-origin-ip", "chargebee-business-entity-id"]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            chargebeeRequestOriginDevice: values.chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: values.chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: values.chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: values.chargebeeRequestOriginIp,
            chargebeeBusinessEntityId: values.chargebeeBusinessEntityId
        )
    }

    public var values: Values {
        .init(
            chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: chargebeeRequestOriginIp,
            chargebeeBusinessEntityId: chargebeeBusinessEntityId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ChargebeeContracts7.PaymentVouchers.Request.GetHeaders {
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
        @Named("chargebee-business-entity-id")
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts7.PaymentVouchers.Request.CreateHeaders {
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

extension ChargebeeContracts7.PaymentVouchers.Request.CreateHeaders {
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

extension ChargebeeContracts7.PaymentVouchers.Request.Create.VoucherPaymentSource.VoucherType {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.PaymentVouchers.Request.Create.VoucherPaymentSource {
    public enum VoucherType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case boleto
    }
}

extension ChargebeeContracts7.PaymentVouchers.Request.Create {
    @Form(keys: .snake)
    public struct VoucherPaymentSource: Hashable, Sendable, Form.Coded {
        public let voucherType: ChargebeeContracts7.PaymentVouchers.Request.Create.VoucherPaymentSource.VoucherType

        public init() {
            self.voucherType = .boleto
        }

        private init(voucherType: ChargebeeContracts7.PaymentVouchers.Request.Create.VoucherPaymentSource.VoucherType) {
            self.voucherType = voucherType
        }
    }
}

extension ChargebeeContracts7.PaymentVouchers.Request.Create {
    @Form(keys: .snake)
    public struct InvoiceAllocations: Hashable, Sendable, Form.Coded {
        public var invoiceId: [String]

        public init(invoiceId: [String]) {
            self.invoiceId = invoiceId
        }
    }
}
