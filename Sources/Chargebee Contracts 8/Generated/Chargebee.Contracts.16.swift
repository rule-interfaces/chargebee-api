public import Chargebee_Types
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

extension ChargebeeContracts8 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WebhookEndpoints: WebhookEndpoints.Interface, Sendable {
        public protocol Interface {
            func delete(
                webhookEndpointId: String,
                _ headers: ChargebeeContracts8.WebhookEndpoints.Request.DeleteHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts8.WebhookEndpoints.Reply.Delete
            func get(webhookEndpointId: String, _ headers: ChargebeeContracts8.WebhookEndpoints.Request.GetHeaders) async throws(Chargebee.Failure) -> ChargebeeContracts8.WebhookEndpoints.Reply.Get
            func update(
                webhookEndpointId: String,
                _ headers: ChargebeeContracts8.WebhookEndpoints.Request.UpdateHeaders,
                _ request: ChargebeeContracts8.WebhookEndpoints.Request.Update
            ) async throws(Chargebee.Failure) -> ChargebeeContracts8.WebhookEndpoints.Reply.Update
            func list(
                _ query: ChargebeeContracts8.WebhookEndpoints.Request.ListQuery,
                _ headers: ChargebeeContracts8.WebhookEndpoints.Request.ListHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts8.WebhookEndpoints.Reply.List
            func create(
                _ headers: ChargebeeContracts8.WebhookEndpoints.Request.CreateHeaders,
                _ request: ChargebeeContracts8.WebhookEndpoints.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts8.WebhookEndpoints.Reply.Create
        }
    }
}

extension ChargebeeContracts8.WebhookEndpoints: HTTP.Interface {}

extension ChargebeeContracts8.WebhookEndpoints.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/webhook_endpoints"
        \.webhookEndpointId
        "delete"
        HTTP.Header.record(ChargebeeContracts8.WebhookEndpoints.Request.DeleteHeaders.self)
    }
}

extension ChargebeeContracts8.WebhookEndpoints.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/webhook_endpoints"
        \.webhookEndpointId
        HTTP.Header.record(ChargebeeContracts8.WebhookEndpoints.Request.GetHeaders.self)
    }
}

extension ChargebeeContracts8.WebhookEndpoints.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/webhook_endpoints"
        \.webhookEndpointId
        HTTP.Header.record(ChargebeeContracts8.WebhookEndpoints.Request.UpdateHeaders.self)
        HTTP.Body.form(ChargebeeContracts8.WebhookEndpoints.Request.Update.self)
    }
}

extension ChargebeeContracts8.WebhookEndpoints.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/webhook_endpoints"
        HTTP.Query.form(ChargebeeContracts8.WebhookEndpoints.Request.ListQuery.self)
        HTTP.Header.record(ChargebeeContracts8.WebhookEndpoints.Request.ListHeaders.self)
    }
}

extension ChargebeeContracts8.WebhookEndpoints.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/webhook_endpoints"
        HTTP.Header.record(ChargebeeContracts8.WebhookEndpoints.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts8.WebhookEndpoints.Request.Create.self)
    }
}

extension ChargebeeContracts8.WebhookEndpoints {
    public enum Request {}
}

extension ChargebeeContracts8.WebhookEndpoints.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts8.WebhookEndpoints.Request {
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

extension ChargebeeContracts8.WebhookEndpoints.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts8.WebhookEndpoints.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var name: String?
        public var apiVersion: ChargebeeContracts8.WebhookEndpoints.Request.Update.ApiVersion?
        public var url: String?
        public var primaryUrl: Bool?
        public var sendCardResource: Bool?
        public var basicAuthPassword: String?
        public var basicAuthUsername: String?
        public var disabled: Bool?
        public var enabledEvents: [ChargebeeContracts8.WebhookEndpoints.Request.Update.EnabledEvents]?

        public init(
            name: String? = nil,
            apiVersion: ChargebeeContracts8.WebhookEndpoints.Request.Update.ApiVersion? = nil,
            url: String? = nil,
            primaryUrl: Bool? = nil,
            sendCardResource: Bool? = nil,
            basicAuthPassword: String? = nil,
            basicAuthUsername: String? = nil,
            disabled: Bool? = nil,
            enabledEvents: [ChargebeeContracts8.WebhookEndpoints.Request.Update.EnabledEvents]? = nil
        ) {
            self.name = name
            self.apiVersion = apiVersion
            self.url = url
            self.primaryUrl = primaryUrl
            self.sendCardResource = sendCardResource
            self.basicAuthPassword = basicAuthPassword
            self.basicAuthUsername = basicAuthUsername
            self.disabled = disabled
            self.enabledEvents = enabledEvents
        }
    }
}

extension ChargebeeContracts8.WebhookEndpoints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var offset: String?

        public init(limit: Int32? = nil, offset: String? = nil) {
            self.limit = limit
            self.offset = offset
        }
    }
}

extension ChargebeeContracts8.WebhookEndpoints.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts8.WebhookEndpoints.Request {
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

extension ChargebeeContracts8.WebhookEndpoints.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var name: String
        public var url: String
        public var apiVersion: ChargebeeContracts8.WebhookEndpoints.Request.Create.ApiVersion?
        public var primaryUrl: Bool?
        public var disabled: Bool?
        public var basicAuthPassword: String?
        public var basicAuthUsername: String?
        public var sendCardResource: Bool?
        public var chargebeeResponseSchemaType: ChargebeeContracts8.WebhookEndpoints.Request.Create.ChargebeeResponseSchemaType?
        public var enabledEvents: [ChargebeeContracts8.WebhookEndpoints.Request.Create.EnabledEvents]?

        public init(
            name: String,
            url: String,
            apiVersion: ChargebeeContracts8.WebhookEndpoints.Request.Create.ApiVersion? = nil,
            primaryUrl: Bool? = nil,
            disabled: Bool? = nil,
            basicAuthPassword: String? = nil,
            basicAuthUsername: String? = nil,
            sendCardResource: Bool? = nil,
            chargebeeResponseSchemaType: ChargebeeContracts8.WebhookEndpoints.Request.Create.ChargebeeResponseSchemaType? = nil,
            enabledEvents: [ChargebeeContracts8.WebhookEndpoints.Request.Create.EnabledEvents]? = nil
        ) {
            self.name = name
            self.url = url
            self.apiVersion = apiVersion
            self.primaryUrl = primaryUrl
            self.disabled = disabled
            self.basicAuthPassword = basicAuthPassword
            self.basicAuthUsername = basicAuthUsername
            self.sendCardResource = sendCardResource
            self.chargebeeResponseSchemaType = chargebeeResponseSchemaType
            self.enabledEvents = enabledEvents
        }
    }
}

extension ChargebeeContracts8.WebhookEndpoints {
    public enum Reply {}
}

extension ChargebeeContracts8.WebhookEndpoints.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var webhookEndpoint: Chargebee.WebhookEndpoint

        public init(webhookEndpoint: Chargebee.WebhookEndpoint) {
            self.webhookEndpoint = webhookEndpoint
        }
    }
}

extension ChargebeeContracts8.WebhookEndpoints.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var webhookEndpoint: Chargebee.WebhookEndpoint

        public init(webhookEndpoint: Chargebee.WebhookEndpoint) {
            self.webhookEndpoint = webhookEndpoint
        }
    }
}

extension ChargebeeContracts8.WebhookEndpoints.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var webhookEndpoint: Chargebee.WebhookEndpoint

        public init(webhookEndpoint: Chargebee.WebhookEndpoint) {
            self.webhookEndpoint = webhookEndpoint
        }
    }
}

extension ChargebeeContracts8.WebhookEndpoints.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts8.WebhookEndpoints.Reply.List.ListValue]
        public var nextOffset: String?

        public init(list: [ChargebeeContracts8.WebhookEndpoints.Reply.List.ListValue], nextOffset: String? = nil) {
            self.list = list
            self.nextOffset = nextOffset
        }
    }
}

extension ChargebeeContracts8.WebhookEndpoints.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var webhookEndpoint: Chargebee.WebhookEndpoint

        public init(webhookEndpoint: Chargebee.WebhookEndpoint) {
            self.webhookEndpoint = webhookEndpoint
        }
    }
}

extension ChargebeeContracts8.WebhookEndpoints.Request.DeleteHeaders {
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

extension ChargebeeContracts8.WebhookEndpoints.Request.DeleteHeaders {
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

extension ChargebeeContracts8.WebhookEndpoints.Request.GetHeaders {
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

extension ChargebeeContracts8.WebhookEndpoints.Request.GetHeaders {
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

extension ChargebeeContracts8.WebhookEndpoints.Request.UpdateHeaders {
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

extension ChargebeeContracts8.WebhookEndpoints.Request.UpdateHeaders {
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

extension ChargebeeContracts8.WebhookEndpoints.Request.Update.ApiVersion {
    public var description: String { rawValue }
}

extension ChargebeeContracts8.WebhookEndpoints.Request.Update.EnabledEvents {
    public var description: String { rawValue }
}

extension ChargebeeContracts8.WebhookEndpoints.Request.Update {
    public enum ApiVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case v1
        case v2
    }
}

extension ChargebeeContracts8.WebhookEndpoints.Request.Update {
    public enum EnabledEvents: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case couponCreated = "coupon_created"
        case couponUpdated = "coupon_updated"
        case couponDeleted = "coupon_deleted"
        case couponSetCreated = "coupon_set_created"
        case couponSetUpdated = "coupon_set_updated"
        case couponSetDeleted = "coupon_set_deleted"
        case couponCodesAdded = "coupon_codes_added"
        case couponCodesDeleted = "coupon_codes_deleted"
        case couponCodesUpdated = "coupon_codes_updated"
        case customerCreated = "customer_created"
        case customerChanged = "customer_changed"
        case customerDeleted = "customer_deleted"
        case customerMovedOut = "customer_moved_out"
        case customerMovedIn = "customer_moved_in"
        case promotionalCreditsAdded = "promotional_credits_added"
        case promotionalCreditsDeducted = "promotional_credits_deducted"
        case subscriptionCreated = "subscription_created"
        case subscriptionCreatedWithBackdating = "subscription_created_with_backdating"
        case subscriptionStarted = "subscription_started"
        case subscriptionTrialEndReminder = "subscription_trial_end_reminder"
        case subscriptionActivated = "subscription_activated"
        case subscriptionActivatedWithBackdating = "subscription_activated_with_backdating"
        case subscriptionChanged = "subscription_changed"
        case subscriptionTrialExtended = "subscription_trial_extended"
        case mrrUpdated = "mrr_updated"
        case subscriptionChangedWithBackdating = "subscription_changed_with_backdating"
        case subscriptionCancellationScheduled = "subscription_cancellation_scheduled"
        case subscriptionCancellationReminder = "subscription_cancellation_reminder"
        case subscriptionCancelled = "subscription_cancelled"
        case subscriptionCanceledWithBackdating = "subscription_canceled_with_backdating"
        case subscriptionReactivated = "subscription_reactivated"
        case subscriptionReactivatedWithBackdating = "subscription_reactivated_with_backdating"
        case subscriptionRenewed = "subscription_renewed"
        case subscriptionItemsRenewed = "subscription_items_renewed"
        case subscriptionScheduledCancellationRemoved = "subscription_scheduled_cancellation_removed"
        case subscriptionChangesScheduled = "subscription_changes_scheduled"
        case subscriptionScheduledChangesRemoved = "subscription_scheduled_changes_removed"
        case subscriptionShippingAddressUpdated = "subscription_shipping_address_updated"
        case subscriptionDeleted = "subscription_deleted"
        case subscriptionPaused = "subscription_paused"
        case subscriptionPauseScheduled = "subscription_pause_scheduled"
        case subscriptionScheduledPauseRemoved = "subscription_scheduled_pause_removed"
        case subscriptionResumed = "subscription_resumed"
        case subscriptionResumptionScheduled = "subscription_resumption_scheduled"
        case subscriptionScheduledResumptionRemoved = "subscription_scheduled_resumption_removed"
        case subscriptionAdvanceInvoiceScheduleAdded = "subscription_advance_invoice_schedule_added"
        case subscriptionAdvanceInvoiceScheduleUpdated = "subscription_advance_invoice_schedule_updated"
        case subscriptionAdvanceInvoiceScheduleRemoved = "subscription_advance_invoice_schedule_removed"
        case pendingInvoiceCreated = "pending_invoice_created"
        case pendingInvoiceUpdated = "pending_invoice_updated"
        case invoiceGenerated = "invoice_generated"
        case invoiceGeneratedWithBackdating = "invoice_generated_with_backdating"
        case invoiceUpdated = "invoice_updated"
        case invoiceDeleted = "invoice_deleted"
        case creditNoteCreated = "credit_note_created"
        case creditNoteCreatedWithBackdating = "credit_note_created_with_backdating"
        case creditNoteUpdated = "credit_note_updated"
        case creditNoteDeleted = "credit_note_deleted"
        case einvoiceCreated = "einvoice_created"
        case einvoiceUpdated = "einvoice_updated"
        case paymentSchedulesCreated = "payment_schedules_created"
        case paymentSchedulesUpdated = "payment_schedules_updated"
        case paymentScheduleSchemeCreated = "payment_schedule_scheme_created"
        case paymentScheduleSchemeDeleted = "payment_schedule_scheme_deleted"
        case paymentSchedulesCancelled = "payment_schedules_cancelled"
        case subscriptionRenewalReminder = "subscription_renewal_reminder"
        case addUsagesReminder = "add_usages_reminder"
        case paymentDueReminder = "payment_due_reminder"
        case transactionCreated = "transaction_created"
        case transactionUpdated = "transaction_updated"
        case transactionDeleted = "transaction_deleted"
        case paymentSucceeded = "payment_succeeded"
        case paymentFailed = "payment_failed"
        case dunningUpdated = "dunning_updated"
        case retrySegmentAssigned = "retry_segment_assigned"
        case paymentRefunded = "payment_refunded"
        case refundFailed = "refund_failed"
        case paymentInitiated = "payment_initiated"
        case refundInitiated = "refund_initiated"
        case authorizationSucceeded = "authorization_succeeded"
        case authorizationVoided = "authorization_voided"
        case cardAdded = "card_added"
        case cardUpdated = "card_updated"
        case cardExpiryReminder = "card_expiry_reminder"
        case cardExpired = "card_expired"
        case cardDeleted = "card_deleted"
        case paymentSourceAdded = "payment_source_added"
        case paymentSourceUpdated = "payment_source_updated"
        case paymentSourceDeleted = "payment_source_deleted"
        case paymentSourceExpiring = "payment_source_expiring"
        case paymentSourceExpired = "payment_source_expired"
        case paymentSourceLocallyDeleted = "payment_source_locally_deleted"
        case virtualBankAccountAdded = "virtual_bank_account_added"
        case virtualBankAccountUpdated = "virtual_bank_account_updated"
        case virtualBankAccountDeleted = "virtual_bank_account_deleted"
        case tokenCreated = "token_created"
        case tokenConsumed = "token_consumed"
        case tokenExpired = "token_expired"
        case unbilledChargesCreated = "unbilled_charges_created"
        case unbilledChargesVoided = "unbilled_charges_voided"
        case unbilledChargesDeleted = "unbilled_charges_deleted"
        case unbilledChargesInvoiced = "unbilled_charges_invoiced"
        case orderCreated = "order_created"
        case orderUpdated = "order_updated"
        case orderCancelled = "order_cancelled"
        case orderDelivered = "order_delivered"
        case orderReturned = "order_returned"
        case orderReadyToProcess = "order_ready_to_process"
        case orderReadyToShip = "order_ready_to_ship"
        case orderDeleted = "order_deleted"
        case orderResent = "order_resent"
        case quoteCreated = "quote_created"
        case quoteUpdated = "quote_updated"
        case quoteDeleted = "quote_deleted"
        case quoteSignatureCreated = "quote_signature_created"
        case quoteSignatureUpdated = "quote_signature_updated"
        case quoteSignatureSigned = "quote_signature_signed"
        case quoteSignatureDeclined = "quote_signature_declined"
        case quoteSignatureCancelled = "quote_signature_cancelled"
        case taxWithheldRecorded = "tax_withheld_recorded"
        case taxWithheldDeleted = "tax_withheld_deleted"
        case taxWithheldRefunded = "tax_withheld_refunded"
        case giftScheduled = "gift_scheduled"
        case giftUnclaimed = "gift_unclaimed"
        case giftClaimed = "gift_claimed"
        case giftExpired = "gift_expired"
        case giftCancelled = "gift_cancelled"
        case giftUpdated = "gift_updated"
        case hierarchyCreated = "hierarchy_created"
        case hierarchyDeleted = "hierarchy_deleted"
        case paymentIntentCreated = "payment_intent_created"
        case paymentIntentUpdated = "payment_intent_updated"
        case contractTermCreated = "contract_term_created"
        case contractTermRenewed = "contract_term_renewed"
        case contractTermTerminated = "contract_term_terminated"
        case contractTermCompleted = "contract_term_completed"
        case contractTermCancelled = "contract_term_cancelled"
        case itemFamilyCreated = "item_family_created"
        case itemFamilyUpdated = "item_family_updated"
        case itemFamilyDeleted = "item_family_deleted"
        case itemCreated = "item_created"
        case itemUpdated = "item_updated"
        case itemDeleted = "item_deleted"
        case itemPriceCreated = "item_price_created"
        case itemPriceUpdated = "item_price_updated"
        case itemPriceDeleted = "item_price_deleted"
        case attachedItemCreated = "attached_item_created"
        case attachedItemUpdated = "attached_item_updated"
        case attachedItemDeleted = "attached_item_deleted"
        case differentialPriceCreated = "differential_price_created"
        case differentialPriceUpdated = "differential_price_updated"
        case differentialPriceDeleted = "differential_price_deleted"
        case featureCreated = "feature_created"
        case featureUpdated = "feature_updated"
        case featureDeleted = "feature_deleted"
        case featureActivated = "feature_activated"
        case featureReactivated = "feature_reactivated"
        case featureArchived = "feature_archived"
        case itemEntitlementsUpdated = "item_entitlements_updated"
        case entitlementOverridesUpdated = "entitlement_overrides_updated"
        case entitlementOverridesRemoved = "entitlement_overrides_removed"
        case itemEntitlementsRemoved = "item_entitlements_removed"
        case entitlementOverridesAutoRemoved = "entitlement_overrides_auto_removed"
        case subscriptionEntitlementsCreated = "subscription_entitlements_created"
        case subscriptionEntitlementsUpdated = "subscription_entitlements_updated"
        case businessEntityCreated = "business_entity_created"
        case businessEntityUpdated = "business_entity_updated"
        case businessEntityDeleted = "business_entity_deleted"
        case customerBusinessEntityChanged = "customer_business_entity_changed"
        case subscriptionBusinessEntityChanged = "subscription_business_entity_changed"
        case paymentSourceBusinessEntityChanged = "payment_source_business_entity_changed"
        case organizationDetailsCreated = "organization_details_created"
        case organizationDetailsUpdated = "organization_details_updated"
        case purchaseCreated = "purchase_created"
        case voucherCreated = "voucher_created"
        case voucherExpired = "voucher_expired"
        case voucherCreateFailed = "voucher_create_failed"
        case itemPriceEntitlementsUpdated = "item_price_entitlements_updated"
        case itemPriceEntitlementsRemoved = "item_price_entitlements_removed"
        case subscriptionRampCreated = "subscription_ramp_created"
        case subscriptionRampDeleted = "subscription_ramp_deleted"
        case subscriptionRampApplied = "subscription_ramp_applied"
        case subscriptionRampDrafted = "subscription_ramp_drafted"
        case subscriptionRampUpdated = "subscription_ramp_updated"
        case priceVariantCreated = "price_variant_created"
        case priceVariantUpdated = "price_variant_updated"
        case priceVariantDeleted = "price_variant_deleted"
        case customerEntitlementsUpdated = "customer_entitlements_updated"
        case subscriptionMovedIn = "subscription_moved_in"
        case subscriptionMovedOut = "subscription_moved_out"
        case subscriptionMovementFailed = "subscription_movement_failed"
        case omnichannelSubscriptionCreated = "omnichannel_subscription_created"
        case omnichannelSubscriptionItemRenewed = "omnichannel_subscription_item_renewed"
        case omnichannelSubscriptionItemDowngraded = "omnichannel_subscription_item_downgraded"
        case omnichannelSubscriptionItemExpired = "omnichannel_subscription_item_expired"
        case omnichannelSubscriptionItemCancellationScheduled = "omnichannel_subscription_item_cancellation_scheduled"
        case omnichannelSubscriptionItemScheduledCancellationRemoved = "omnichannel_subscription_item_scheduled_cancellation_removed"
        case omnichannelSubscriptionItemResubscribed = "omnichannel_subscription_item_resubscribed"
        case omnichannelSubscriptionItemUpgraded = "omnichannel_subscription_item_upgraded"
        case omnichannelSubscriptionItemCancelled = "omnichannel_subscription_item_cancelled"
        case omnichannelSubscriptionImported = "omnichannel_subscription_imported"
        case omnichannelSubscriptionItemGracePeriodStarted = "omnichannel_subscription_item_grace_period_started"
        case omnichannelSubscriptionItemGracePeriodExpired = "omnichannel_subscription_item_grace_period_expired"
        case omnichannelSubscriptionItemDunningStarted = "omnichannel_subscription_item_dunning_started"
        case omnichannelSubscriptionItemDunningExpired = "omnichannel_subscription_item_dunning_expired"
        case ruleCreated = "rule_created"
        case ruleUpdated = "rule_updated"
        case ruleDeleted = "rule_deleted"
        case recordPurchaseFailed = "record_purchase_failed"
        case omnichannelSubscriptionItemChangeScheduled = "omnichannel_subscription_item_change_scheduled"
        case omnichannelSubscriptionItemScheduledChangeRemoved = "omnichannel_subscription_item_scheduled_change_removed"
        case omnichannelSubscriptionItemReactivated = "omnichannel_subscription_item_reactivated"
        case salesOrderCreated = "sales_order_created"
        case salesOrderUpdated = "sales_order_updated"
        case omnichannelSubscriptionItemChanged = "omnichannel_subscription_item_changed"
        case omnichannelSubscriptionItemPaused = "omnichannel_subscription_item_paused"
        case omnichannelSubscriptionItemResumed = "omnichannel_subscription_item_resumed"
        case omnichannelOneTimeOrderCreated = "omnichannel_one_time_order_created"
        case omnichannelOneTimeOrderItemCancelled = "omnichannel_one_time_order_item_cancelled"
        case usageFileIngested = "usage_file_ingested"
        case omnichannelSubscriptionItemPauseScheduled = "omnichannel_subscription_item_pause_scheduled"
        case omnichannelSubscriptionMovedIn = "omnichannel_subscription_moved_in"
        case omnichannelTransactionCreated = "omnichannel_transaction_created"
        case alertStatusChanged = "alert_status_changed"
        case omnichannelSubscriptionItemUpdated = "omnichannel_subscription_item_updated"
        case omnichannelSubscriptionItemRecovered = "omnichannel_subscription_item_recovered"
        case priceRampCreated = "price_ramp_created"
        case priceRampUpdated = "price_ramp_updated"
        case priceRampDeleted = "price_ramp_deleted"
        case omnichannelSubscriptionItemMrrUpdated = "omnichannel_subscription_item_mrr_updated"
        case ledgerAccountBalanceUpdated = "ledger_account_balance_updated"
        case grantBlocksCreated = "grant_blocks_created"
        case grantBlocksUpdated = "grant_blocks_updated"
        case ledgerUpdated = "ledger_updated"
        case businessRuleCreated = "business_rule_created"
        case businessRuleUpdated = "business_rule_updated"
        case businessRuleActivated = "business_rule_activated"
        case businessRuleDeactivated = "business_rule_deactivated"
        case businessRuleDeleted = "business_rule_deleted"
        case businessRuleReleased = "business_rule_released"
        case vaultTokenCreated = "vault_token_created"
        case vaultTokenUpdated = "vault_token_updated"
        case vaultTokenDeleted = "vault_token_deleted"
        case chargebackInitiated = "chargeback_initiated"
        case chargebackWon = "chargeback_won"
        case chargebackLost = "chargeback_lost"
        case businessRulesetCreated = "business_ruleset_created"
        case businessRulesetUpdated = "business_ruleset_updated"
        case businessRulesetActivated = "business_ruleset_activated"
        case businessRulesetDeactivated = "business_ruleset_deactivated"
        case businessRulesetDeleted = "business_ruleset_deleted"
        case collectionsReminderSequenceCreated = "collections_reminder_sequence_created"
        case collectionsReminderSequencePaused = "collections_reminder_sequence_paused"
        case collectionsReminderSequenceResumed = "collections_reminder_sequence_resumed"
        case collectionsReminderSequenceCompleted = "collections_reminder_sequence_completed"
        case collectionsPaymentPromiseCreated = "collections_payment_promise_created"
        case collectionsPaymentPromiseUpdated = "collections_payment_promise_updated"
        case collectionsPaymentPromiseFulfilled = "collections_payment_promise_fulfilled"
        case collectionsPaymentPromiseCancelled = "collections_payment_promise_cancelled"
        case collectionsPaymentPromiseBroken = "collections_payment_promise_broken"
        case collectionsDisputeCreated = "collections_dispute_created"
        case collectionsDisputeUpdated = "collections_dispute_updated"
        case collectionsDisputeResolved = "collections_dispute_resolved"
        case collectionsDisputeWithdrawn = "collections_dispute_withdrawn"
        case emailMessageReceived = "email_message_received"
        case privateNoteAdded = "private_note_added"
    }
}

extension ChargebeeContracts8.WebhookEndpoints.Request.ListHeaders {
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

extension ChargebeeContracts8.WebhookEndpoints.Request.ListHeaders {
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

extension ChargebeeContracts8.WebhookEndpoints.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListValue: Hashable, Sendable, JSON.Coded {
        public var webhookEndpoint: Chargebee.WebhookEndpoint

        public init(webhookEndpoint: Chargebee.WebhookEndpoint) {
            self.webhookEndpoint = webhookEndpoint
        }
    }
}

extension ChargebeeContracts8.WebhookEndpoints.Request.CreateHeaders {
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

extension ChargebeeContracts8.WebhookEndpoints.Request.CreateHeaders {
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

extension ChargebeeContracts8.WebhookEndpoints.Request.Create.ApiVersion {
    public var description: String { rawValue }
}

extension ChargebeeContracts8.WebhookEndpoints.Request.Create.ChargebeeResponseSchemaType {
    public var description: String { rawValue }
}

extension ChargebeeContracts8.WebhookEndpoints.Request.Create.EnabledEvents {
    public var description: String { rawValue }
}

extension ChargebeeContracts8.WebhookEndpoints.Request.Create {
    public enum ApiVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case v1
        case v2
    }
}

extension ChargebeeContracts8.WebhookEndpoints.Request.Create {
    public enum ChargebeeResponseSchemaType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plansAddons = "plans_addons"
        case items
        case compat
    }
}

extension ChargebeeContracts8.WebhookEndpoints.Request.Create {
    public enum EnabledEvents: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case couponCreated = "coupon_created"
        case couponUpdated = "coupon_updated"
        case couponDeleted = "coupon_deleted"
        case couponSetCreated = "coupon_set_created"
        case couponSetUpdated = "coupon_set_updated"
        case couponSetDeleted = "coupon_set_deleted"
        case couponCodesAdded = "coupon_codes_added"
        case couponCodesDeleted = "coupon_codes_deleted"
        case couponCodesUpdated = "coupon_codes_updated"
        case customerCreated = "customer_created"
        case customerChanged = "customer_changed"
        case customerDeleted = "customer_deleted"
        case customerMovedOut = "customer_moved_out"
        case customerMovedIn = "customer_moved_in"
        case promotionalCreditsAdded = "promotional_credits_added"
        case promotionalCreditsDeducted = "promotional_credits_deducted"
        case subscriptionCreated = "subscription_created"
        case subscriptionCreatedWithBackdating = "subscription_created_with_backdating"
        case subscriptionStarted = "subscription_started"
        case subscriptionTrialEndReminder = "subscription_trial_end_reminder"
        case subscriptionActivated = "subscription_activated"
        case subscriptionActivatedWithBackdating = "subscription_activated_with_backdating"
        case subscriptionChanged = "subscription_changed"
        case subscriptionTrialExtended = "subscription_trial_extended"
        case mrrUpdated = "mrr_updated"
        case subscriptionChangedWithBackdating = "subscription_changed_with_backdating"
        case subscriptionCancellationScheduled = "subscription_cancellation_scheduled"
        case subscriptionCancellationReminder = "subscription_cancellation_reminder"
        case subscriptionCancelled = "subscription_cancelled"
        case subscriptionCanceledWithBackdating = "subscription_canceled_with_backdating"
        case subscriptionReactivated = "subscription_reactivated"
        case subscriptionReactivatedWithBackdating = "subscription_reactivated_with_backdating"
        case subscriptionRenewed = "subscription_renewed"
        case subscriptionItemsRenewed = "subscription_items_renewed"
        case subscriptionScheduledCancellationRemoved = "subscription_scheduled_cancellation_removed"
        case subscriptionChangesScheduled = "subscription_changes_scheduled"
        case subscriptionScheduledChangesRemoved = "subscription_scheduled_changes_removed"
        case subscriptionShippingAddressUpdated = "subscription_shipping_address_updated"
        case subscriptionDeleted = "subscription_deleted"
        case subscriptionPaused = "subscription_paused"
        case subscriptionPauseScheduled = "subscription_pause_scheduled"
        case subscriptionScheduledPauseRemoved = "subscription_scheduled_pause_removed"
        case subscriptionResumed = "subscription_resumed"
        case subscriptionResumptionScheduled = "subscription_resumption_scheduled"
        case subscriptionScheduledResumptionRemoved = "subscription_scheduled_resumption_removed"
        case subscriptionAdvanceInvoiceScheduleAdded = "subscription_advance_invoice_schedule_added"
        case subscriptionAdvanceInvoiceScheduleUpdated = "subscription_advance_invoice_schedule_updated"
        case subscriptionAdvanceInvoiceScheduleRemoved = "subscription_advance_invoice_schedule_removed"
        case pendingInvoiceCreated = "pending_invoice_created"
        case pendingInvoiceUpdated = "pending_invoice_updated"
        case invoiceGenerated = "invoice_generated"
        case invoiceGeneratedWithBackdating = "invoice_generated_with_backdating"
        case invoiceUpdated = "invoice_updated"
        case invoiceDeleted = "invoice_deleted"
        case creditNoteCreated = "credit_note_created"
        case creditNoteCreatedWithBackdating = "credit_note_created_with_backdating"
        case creditNoteUpdated = "credit_note_updated"
        case creditNoteDeleted = "credit_note_deleted"
        case einvoiceCreated = "einvoice_created"
        case einvoiceUpdated = "einvoice_updated"
        case paymentSchedulesCreated = "payment_schedules_created"
        case paymentSchedulesUpdated = "payment_schedules_updated"
        case paymentScheduleSchemeCreated = "payment_schedule_scheme_created"
        case paymentScheduleSchemeDeleted = "payment_schedule_scheme_deleted"
        case paymentSchedulesCancelled = "payment_schedules_cancelled"
        case subscriptionRenewalReminder = "subscription_renewal_reminder"
        case addUsagesReminder = "add_usages_reminder"
        case paymentDueReminder = "payment_due_reminder"
        case transactionCreated = "transaction_created"
        case transactionUpdated = "transaction_updated"
        case transactionDeleted = "transaction_deleted"
        case paymentSucceeded = "payment_succeeded"
        case paymentFailed = "payment_failed"
        case dunningUpdated = "dunning_updated"
        case retrySegmentAssigned = "retry_segment_assigned"
        case paymentRefunded = "payment_refunded"
        case refundFailed = "refund_failed"
        case paymentInitiated = "payment_initiated"
        case refundInitiated = "refund_initiated"
        case authorizationSucceeded = "authorization_succeeded"
        case authorizationVoided = "authorization_voided"
        case cardAdded = "card_added"
        case cardUpdated = "card_updated"
        case cardExpiryReminder = "card_expiry_reminder"
        case cardExpired = "card_expired"
        case cardDeleted = "card_deleted"
        case paymentSourceAdded = "payment_source_added"
        case paymentSourceUpdated = "payment_source_updated"
        case paymentSourceDeleted = "payment_source_deleted"
        case paymentSourceExpiring = "payment_source_expiring"
        case paymentSourceExpired = "payment_source_expired"
        case paymentSourceLocallyDeleted = "payment_source_locally_deleted"
        case virtualBankAccountAdded = "virtual_bank_account_added"
        case virtualBankAccountUpdated = "virtual_bank_account_updated"
        case virtualBankAccountDeleted = "virtual_bank_account_deleted"
        case tokenCreated = "token_created"
        case tokenConsumed = "token_consumed"
        case tokenExpired = "token_expired"
        case unbilledChargesCreated = "unbilled_charges_created"
        case unbilledChargesVoided = "unbilled_charges_voided"
        case unbilledChargesDeleted = "unbilled_charges_deleted"
        case unbilledChargesInvoiced = "unbilled_charges_invoiced"
        case orderCreated = "order_created"
        case orderUpdated = "order_updated"
        case orderCancelled = "order_cancelled"
        case orderDelivered = "order_delivered"
        case orderReturned = "order_returned"
        case orderReadyToProcess = "order_ready_to_process"
        case orderReadyToShip = "order_ready_to_ship"
        case orderDeleted = "order_deleted"
        case orderResent = "order_resent"
        case quoteCreated = "quote_created"
        case quoteUpdated = "quote_updated"
        case quoteDeleted = "quote_deleted"
        case quoteSignatureCreated = "quote_signature_created"
        case quoteSignatureUpdated = "quote_signature_updated"
        case quoteSignatureSigned = "quote_signature_signed"
        case quoteSignatureDeclined = "quote_signature_declined"
        case quoteSignatureCancelled = "quote_signature_cancelled"
        case taxWithheldRecorded = "tax_withheld_recorded"
        case taxWithheldDeleted = "tax_withheld_deleted"
        case taxWithheldRefunded = "tax_withheld_refunded"
        case giftScheduled = "gift_scheduled"
        case giftUnclaimed = "gift_unclaimed"
        case giftClaimed = "gift_claimed"
        case giftExpired = "gift_expired"
        case giftCancelled = "gift_cancelled"
        case giftUpdated = "gift_updated"
        case hierarchyCreated = "hierarchy_created"
        case hierarchyDeleted = "hierarchy_deleted"
        case paymentIntentCreated = "payment_intent_created"
        case paymentIntentUpdated = "payment_intent_updated"
        case contractTermCreated = "contract_term_created"
        case contractTermRenewed = "contract_term_renewed"
        case contractTermTerminated = "contract_term_terminated"
        case contractTermCompleted = "contract_term_completed"
        case contractTermCancelled = "contract_term_cancelled"
        case itemFamilyCreated = "item_family_created"
        case itemFamilyUpdated = "item_family_updated"
        case itemFamilyDeleted = "item_family_deleted"
        case itemCreated = "item_created"
        case itemUpdated = "item_updated"
        case itemDeleted = "item_deleted"
        case itemPriceCreated = "item_price_created"
        case itemPriceUpdated = "item_price_updated"
        case itemPriceDeleted = "item_price_deleted"
        case attachedItemCreated = "attached_item_created"
        case attachedItemUpdated = "attached_item_updated"
        case attachedItemDeleted = "attached_item_deleted"
        case differentialPriceCreated = "differential_price_created"
        case differentialPriceUpdated = "differential_price_updated"
        case differentialPriceDeleted = "differential_price_deleted"
        case featureCreated = "feature_created"
        case featureUpdated = "feature_updated"
        case featureDeleted = "feature_deleted"
        case featureActivated = "feature_activated"
        case featureReactivated = "feature_reactivated"
        case featureArchived = "feature_archived"
        case itemEntitlementsUpdated = "item_entitlements_updated"
        case entitlementOverridesUpdated = "entitlement_overrides_updated"
        case entitlementOverridesRemoved = "entitlement_overrides_removed"
        case itemEntitlementsRemoved = "item_entitlements_removed"
        case entitlementOverridesAutoRemoved = "entitlement_overrides_auto_removed"
        case subscriptionEntitlementsCreated = "subscription_entitlements_created"
        case subscriptionEntitlementsUpdated = "subscription_entitlements_updated"
        case businessEntityCreated = "business_entity_created"
        case businessEntityUpdated = "business_entity_updated"
        case businessEntityDeleted = "business_entity_deleted"
        case customerBusinessEntityChanged = "customer_business_entity_changed"
        case subscriptionBusinessEntityChanged = "subscription_business_entity_changed"
        case paymentSourceBusinessEntityChanged = "payment_source_business_entity_changed"
        case organizationDetailsCreated = "organization_details_created"
        case organizationDetailsUpdated = "organization_details_updated"
        case purchaseCreated = "purchase_created"
        case voucherCreated = "voucher_created"
        case voucherExpired = "voucher_expired"
        case voucherCreateFailed = "voucher_create_failed"
        case itemPriceEntitlementsUpdated = "item_price_entitlements_updated"
        case itemPriceEntitlementsRemoved = "item_price_entitlements_removed"
        case subscriptionRampCreated = "subscription_ramp_created"
        case subscriptionRampDeleted = "subscription_ramp_deleted"
        case subscriptionRampApplied = "subscription_ramp_applied"
        case subscriptionRampDrafted = "subscription_ramp_drafted"
        case subscriptionRampUpdated = "subscription_ramp_updated"
        case priceVariantCreated = "price_variant_created"
        case priceVariantUpdated = "price_variant_updated"
        case priceVariantDeleted = "price_variant_deleted"
        case customerEntitlementsUpdated = "customer_entitlements_updated"
        case subscriptionMovedIn = "subscription_moved_in"
        case subscriptionMovedOut = "subscription_moved_out"
        case subscriptionMovementFailed = "subscription_movement_failed"
        case omnichannelSubscriptionCreated = "omnichannel_subscription_created"
        case omnichannelSubscriptionItemRenewed = "omnichannel_subscription_item_renewed"
        case omnichannelSubscriptionItemDowngraded = "omnichannel_subscription_item_downgraded"
        case omnichannelSubscriptionItemExpired = "omnichannel_subscription_item_expired"
        case omnichannelSubscriptionItemCancellationScheduled = "omnichannel_subscription_item_cancellation_scheduled"
        case omnichannelSubscriptionItemScheduledCancellationRemoved = "omnichannel_subscription_item_scheduled_cancellation_removed"
        case omnichannelSubscriptionItemResubscribed = "omnichannel_subscription_item_resubscribed"
        case omnichannelSubscriptionItemUpgraded = "omnichannel_subscription_item_upgraded"
        case omnichannelSubscriptionItemCancelled = "omnichannel_subscription_item_cancelled"
        case omnichannelSubscriptionImported = "omnichannel_subscription_imported"
        case omnichannelSubscriptionItemGracePeriodStarted = "omnichannel_subscription_item_grace_period_started"
        case omnichannelSubscriptionItemGracePeriodExpired = "omnichannel_subscription_item_grace_period_expired"
        case omnichannelSubscriptionItemDunningStarted = "omnichannel_subscription_item_dunning_started"
        case omnichannelSubscriptionItemDunningExpired = "omnichannel_subscription_item_dunning_expired"
        case ruleCreated = "rule_created"
        case ruleUpdated = "rule_updated"
        case ruleDeleted = "rule_deleted"
        case recordPurchaseFailed = "record_purchase_failed"
        case omnichannelSubscriptionItemChangeScheduled = "omnichannel_subscription_item_change_scheduled"
        case omnichannelSubscriptionItemScheduledChangeRemoved = "omnichannel_subscription_item_scheduled_change_removed"
        case omnichannelSubscriptionItemReactivated = "omnichannel_subscription_item_reactivated"
        case salesOrderCreated = "sales_order_created"
        case salesOrderUpdated = "sales_order_updated"
        case omnichannelSubscriptionItemChanged = "omnichannel_subscription_item_changed"
        case omnichannelSubscriptionItemPaused = "omnichannel_subscription_item_paused"
        case omnichannelSubscriptionItemResumed = "omnichannel_subscription_item_resumed"
        case omnichannelOneTimeOrderCreated = "omnichannel_one_time_order_created"
        case omnichannelOneTimeOrderItemCancelled = "omnichannel_one_time_order_item_cancelled"
        case usageFileIngested = "usage_file_ingested"
        case omnichannelSubscriptionItemPauseScheduled = "omnichannel_subscription_item_pause_scheduled"
        case omnichannelSubscriptionMovedIn = "omnichannel_subscription_moved_in"
        case omnichannelTransactionCreated = "omnichannel_transaction_created"
        case alertStatusChanged = "alert_status_changed"
        case omnichannelSubscriptionItemUpdated = "omnichannel_subscription_item_updated"
        case omnichannelSubscriptionItemRecovered = "omnichannel_subscription_item_recovered"
        case priceRampCreated = "price_ramp_created"
        case priceRampUpdated = "price_ramp_updated"
        case priceRampDeleted = "price_ramp_deleted"
        case omnichannelSubscriptionItemMrrUpdated = "omnichannel_subscription_item_mrr_updated"
        case ledgerAccountBalanceUpdated = "ledger_account_balance_updated"
        case grantBlocksCreated = "grant_blocks_created"
        case grantBlocksUpdated = "grant_blocks_updated"
        case ledgerUpdated = "ledger_updated"
        case businessRuleCreated = "business_rule_created"
        case businessRuleUpdated = "business_rule_updated"
        case businessRuleActivated = "business_rule_activated"
        case businessRuleDeactivated = "business_rule_deactivated"
        case businessRuleDeleted = "business_rule_deleted"
        case businessRuleReleased = "business_rule_released"
        case vaultTokenCreated = "vault_token_created"
        case vaultTokenUpdated = "vault_token_updated"
        case vaultTokenDeleted = "vault_token_deleted"
        case chargebackInitiated = "chargeback_initiated"
        case chargebackWon = "chargeback_won"
        case chargebackLost = "chargeback_lost"
        case businessRulesetCreated = "business_ruleset_created"
        case businessRulesetUpdated = "business_ruleset_updated"
        case businessRulesetActivated = "business_ruleset_activated"
        case businessRulesetDeactivated = "business_ruleset_deactivated"
        case businessRulesetDeleted = "business_ruleset_deleted"
        case collectionsReminderSequenceCreated = "collections_reminder_sequence_created"
        case collectionsReminderSequencePaused = "collections_reminder_sequence_paused"
        case collectionsReminderSequenceResumed = "collections_reminder_sequence_resumed"
        case collectionsReminderSequenceCompleted = "collections_reminder_sequence_completed"
        case collectionsPaymentPromiseCreated = "collections_payment_promise_created"
        case collectionsPaymentPromiseUpdated = "collections_payment_promise_updated"
        case collectionsPaymentPromiseFulfilled = "collections_payment_promise_fulfilled"
        case collectionsPaymentPromiseCancelled = "collections_payment_promise_cancelled"
        case collectionsPaymentPromiseBroken = "collections_payment_promise_broken"
        case collectionsDisputeCreated = "collections_dispute_created"
        case collectionsDisputeUpdated = "collections_dispute_updated"
        case collectionsDisputeResolved = "collections_dispute_resolved"
        case collectionsDisputeWithdrawn = "collections_dispute_withdrawn"
        case emailMessageReceived = "email_message_received"
        case privateNoteAdded = "private_note_added"
    }
}
