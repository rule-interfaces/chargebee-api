public import Chargebee_Types
public import Chargebee_Types_1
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

extension ChargebeeContracts8.LedgerOperations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authorize: Authorize.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ChargebeeContracts8.LedgerOperations.Authorize.Request.CreateHeaders,
                _ request: ChargebeeContracts8.LedgerOperations.Authorize.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts8.LedgerOperations.Authorize.Reply.Create
        }
    }
}

extension ChargebeeContracts8.LedgerOperations.Authorize: HTTP.Interface {}

extension ChargebeeContracts8.LedgerOperations.Authorize.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/ledger_operations/authorize"
        HTTP.Header.record(ChargebeeContracts8.LedgerOperations.Authorize.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts8.LedgerOperations.Authorize.Request.Create.self)
    }
}

extension ChargebeeContracts8.LedgerOperations.Authorize {
    public enum Request {}
}

extension ChargebeeContracts8.LedgerOperations.Authorize.Request {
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

extension ChargebeeContracts8.LedgerOperations.Authorize.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var subscriptionId: String
        public var unitId: String
        public var amount: String
        public var ledgerOperationTimestamp: Int64
        public var id: String?
        public var autoReleaseTimestamp: Int64?
        public var metadata: Chargebee.Encoded<JSON>?

        public init(
            subscriptionId: String,
            unitId: String,
            amount: String,
            ledgerOperationTimestamp: Int64,
            id: String? = nil,
            autoReleaseTimestamp: Int64? = nil,
            metadata: Chargebee.Encoded<JSON>? = nil
        ) {
            self.subscriptionId = subscriptionId
            self.unitId = unitId
            self.amount = amount
            self.ledgerOperationTimestamp = ledgerOperationTimestamp
            self.id = id
            self.autoReleaseTimestamp = autoReleaseTimestamp
            self.metadata = metadata
        }
    }
}

extension ChargebeeContracts8.LedgerOperations.Authorize {
    public enum Reply {}
}

extension ChargebeeContracts8.LedgerOperations.Authorize.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ledgerOperations: [Chargebee.LedgerOperation]
        public var ledgerAccountBalance: Chargebee.LedgerAccountBalance
        public var grantBlocks: [Chargebee.GrantBlock]
        public var ledgerEntries: [Chargebee.LedgerEntry]
        public var ledgerOperation: Chargebee.LedgerOperation?

        public init(
            ledgerOperations: [Chargebee.LedgerOperation],
            ledgerAccountBalance: Chargebee.LedgerAccountBalance,
            grantBlocks: [Chargebee.GrantBlock],
            ledgerEntries: [Chargebee.LedgerEntry],
            ledgerOperation: Chargebee.LedgerOperation? = nil
        ) {
            self.ledgerOperations = ledgerOperations
            self.ledgerAccountBalance = ledgerAccountBalance
            self.grantBlocks = grantBlocks
            self.ledgerEntries = ledgerEntries
            self.ledgerOperation = ledgerOperation
        }
    }
}

extension ChargebeeContracts8.LedgerOperations.Authorize.Request.CreateHeaders {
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

extension ChargebeeContracts8.LedgerOperations.Authorize.Request.CreateHeaders {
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
