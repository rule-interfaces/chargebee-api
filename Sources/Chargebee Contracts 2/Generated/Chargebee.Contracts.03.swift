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

extension ChargebeeContracts2.Customers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Hierarchy: Hierarchy.Interface, Sendable {
        public protocol Interface {
            func get(
                customerId: String,
                _ query: ChargebeeContracts2.Customers.Hierarchy.Request.GetQuery,
                _ headers: ChargebeeContracts2.Customers.Hierarchy.Request.GetHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Hierarchy.Reply.Get
        }
    }
}

extension ChargebeeContracts2.Customers.Hierarchy: HTTP.Interface {}

extension ChargebeeContracts2.Customers.Hierarchy.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/customers"
        \.customerId
        "hierarchy"
        HTTP.Query.form(ChargebeeContracts2.Customers.Hierarchy.Request.GetQuery.self)
        HTTP.Header.record(ChargebeeContracts2.Customers.Hierarchy.Request.GetHeaders.self)
    }
}

extension ChargebeeContracts2.Customers.Hierarchy {
    public enum Request {}
}

extension ChargebeeContracts2.Customers.Hierarchy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var hierarchyOperationType: ChargebeeContracts2.Customers.Hierarchy.Request.GetQuery.HierarchyOperationType

        public init(hierarchyOperationType: ChargebeeContracts2.Customers.Hierarchy.Request.GetQuery.HierarchyOperationType) {
            self.hierarchyOperationType = hierarchyOperationType
        }
    }
}

extension ChargebeeContracts2.Customers.Hierarchy.Request {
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

extension ChargebeeContracts2.Customers.Hierarchy {
    public enum Reply {}
}

extension ChargebeeContracts2.Customers.Hierarchy.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var hierarchies: [Chargebee.Hierarchy]

        public init(hierarchies: [Chargebee.Hierarchy]) {
            self.hierarchies = hierarchies
        }
    }
}

extension ChargebeeContracts2.Customers.Hierarchy.Request.GetQuery.HierarchyOperationType {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Hierarchy.Request.GetQuery {
    public enum HierarchyOperationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case completeHierarchy = "complete_hierarchy"
        case subordinates
        case pathToRoot = "path_to_root"
    }
}

extension ChargebeeContracts2.Customers.Hierarchy.Request.GetHeaders {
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

extension ChargebeeContracts2.Customers.Hierarchy.Request.GetHeaders {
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
