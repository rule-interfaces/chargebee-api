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

extension ChargebeeContracts5.Usages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pdf: Pdf.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ChargebeeContracts5.Usages.Pdf.Request.CreateHeaders,
                _ request: ChargebeeContracts5.Usages.Pdf.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Usages.Pdf.Reply.Create
        }
    }
}

extension ChargebeeContracts5.Usages.Pdf: HTTP.Interface {}

extension ChargebeeContracts5.Usages.Pdf.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/usages/pdf"
        HTTP.Header.record(ChargebeeContracts5.Usages.Pdf.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts5.Usages.Pdf.Request.Create.self)
    }
}

extension ChargebeeContracts5.Usages.Pdf {
    public enum Request {}
}

extension ChargebeeContracts5.Usages.Pdf.Request {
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

extension ChargebeeContracts5.Usages.Pdf.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var dispositionType: ChargebeeContracts5.Usages.Pdf.Request.Create.DispositionType?
        public var invoice: ChargebeeContracts5.Usages.Pdf.Request.Create.Invoice?
        public var groupBy: ChargebeeContracts5.Usages.Pdf.Request.Create.GroupBy?

        public init(
            dispositionType: ChargebeeContracts5.Usages.Pdf.Request.Create.DispositionType? = nil,
            invoice: ChargebeeContracts5.Usages.Pdf.Request.Create.Invoice? = nil,
            groupBy: ChargebeeContracts5.Usages.Pdf.Request.Create.GroupBy? = nil
        ) {
            self.dispositionType = dispositionType
            self.invoice = invoice
            self.groupBy = groupBy
        }
    }
}

extension ChargebeeContracts5.Usages.Pdf {
    public enum Reply {}
}

extension ChargebeeContracts5.Usages.Pdf.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var download: Chargebee.Download

        public init(download: Chargebee.Download) {
            self.download = download
        }
    }
}

extension ChargebeeContracts5.Usages.Pdf.Request.CreateHeaders {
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

extension ChargebeeContracts5.Usages.Pdf.Request.CreateHeaders {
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

extension ChargebeeContracts5.Usages.Pdf.Request.Create.DispositionType {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Usages.Pdf.Request.Create.GroupBy.WindowSize {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Usages.Pdf.Request.Create.GroupBy {
    public enum WindowSize: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case none
    }
}

extension ChargebeeContracts5.Usages.Pdf.Request.Create {
    public enum DispositionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case attachment
        case inline
    }
}

extension ChargebeeContracts5.Usages.Pdf.Request.Create {
    @Form(keys: .snake)
    public struct Invoice: Hashable, Sendable, Form.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension ChargebeeContracts5.Usages.Pdf.Request.Create {
    @Form(keys: .snake)
    public struct GroupBy: Hashable, Sendable, Form.Coded {
        public var featureId: [String]?
        public var attributes: [String]?
        public var windowSize: [ChargebeeContracts5.Usages.Pdf.Request.Create.GroupBy.WindowSize]?

        public init(featureId: [String]? = nil, attributes: [String]? = nil, windowSize: [ChargebeeContracts5.Usages.Pdf.Request.Create.GroupBy.WindowSize]? = nil) {
            self.featureId = featureId
            self.attributes = attributes
            self.windowSize = windowSize
        }
    }
}
