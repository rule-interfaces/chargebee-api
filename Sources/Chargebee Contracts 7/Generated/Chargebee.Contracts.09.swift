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

extension ChargebeeContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CsvTaxRules: CsvTaxRules.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ChargebeeContracts7.CsvTaxRules.Request.CreateHeaders,
                _ request: ChargebeeContracts7.CsvTaxRules.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts7.CsvTaxRules.Reply.Create
        }
    }
}

extension ChargebeeContracts7.CsvTaxRules: HTTP.Interface {}

extension ChargebeeContracts7.CsvTaxRules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/csv_tax_rules"
        HTTP.Header.record(ChargebeeContracts7.CsvTaxRules.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts7.CsvTaxRules.Request.Create.self)
    }
}

extension ChargebeeContracts7.CsvTaxRules {
    public enum Request {}
}

extension ChargebeeContracts7.CsvTaxRules.Request {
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

extension ChargebeeContracts7.CsvTaxRules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var taxProfileName: String?
        public var country: String?
        public var state: String?
        public var zipCode: String?
        public var zipCodeStart: Int32?
        public var zipCodeEnd: Int32?
        public var tax1Name: String?
        public var tax1Rate: Double?
        public var tax1JurisType: ChargebeeContracts7.CsvTaxRules.Request.Create.Tax1JurisType?
        public var tax1JurisName: String?
        public var tax1JurisCode: String?
        public var tax2Name: String?
        public var tax2Rate: Double?
        public var tax2JurisType: ChargebeeContracts7.CsvTaxRules.Request.Create.Tax2JurisType?
        public var tax2JurisName: String?
        public var tax2JurisCode: String?
        public var tax3Name: String?
        public var tax3Rate: Double?
        public var tax3JurisType: ChargebeeContracts7.CsvTaxRules.Request.Create.Tax3JurisType?
        public var tax3JurisName: String?
        public var tax3JurisCode: String?
        public var tax4Name: String?
        public var tax4Rate: Double?
        public var tax4JurisType: ChargebeeContracts7.CsvTaxRules.Request.Create.Tax4JurisType?
        public var tax4JurisName: String?
        public var tax4JurisCode: String?
        public var serviceType: ChargebeeContracts7.CsvTaxRules.Request.Create.ServiceType?
        public var timeZone: String?
        public var validFrom: Int64?
        public var validTill: Int64?
        public var overwrite: Bool?

        public init(
            taxProfileName: String? = nil,
            country: String? = nil,
            state: String? = nil,
            zipCode: String? = nil,
            zipCodeStart: Int32? = nil,
            zipCodeEnd: Int32? = nil,
            tax1Name: String? = nil,
            tax1Rate: Double? = nil,
            tax1JurisType: ChargebeeContracts7.CsvTaxRules.Request.Create.Tax1JurisType? = nil,
            tax1JurisName: String? = nil,
            tax1JurisCode: String? = nil,
            tax2Name: String? = nil,
            tax2Rate: Double? = nil,
            tax2JurisType: ChargebeeContracts7.CsvTaxRules.Request.Create.Tax2JurisType? = nil,
            tax2JurisName: String? = nil,
            tax2JurisCode: String? = nil,
            tax3Name: String? = nil,
            tax3Rate: Double? = nil,
            tax3JurisType: ChargebeeContracts7.CsvTaxRules.Request.Create.Tax3JurisType? = nil,
            tax3JurisName: String? = nil,
            tax3JurisCode: String? = nil,
            tax4Name: String? = nil,
            tax4Rate: Double? = nil,
            tax4JurisType: ChargebeeContracts7.CsvTaxRules.Request.Create.Tax4JurisType? = nil,
            tax4JurisName: String? = nil,
            tax4JurisCode: String? = nil,
            serviceType: ChargebeeContracts7.CsvTaxRules.Request.Create.ServiceType? = nil,
            timeZone: String? = nil,
            validFrom: Int64? = nil,
            validTill: Int64? = nil,
            overwrite: Bool? = nil
        ) {
            self.taxProfileName = taxProfileName
            self.country = country
            self.state = state
            self.zipCode = zipCode
            self.zipCodeStart = zipCodeStart
            self.zipCodeEnd = zipCodeEnd
            self.tax1Name = tax1Name
            self.tax1Rate = tax1Rate
            self.tax1JurisType = tax1JurisType
            self.tax1JurisName = tax1JurisName
            self.tax1JurisCode = tax1JurisCode
            self.tax2Name = tax2Name
            self.tax2Rate = tax2Rate
            self.tax2JurisType = tax2JurisType
            self.tax2JurisName = tax2JurisName
            self.tax2JurisCode = tax2JurisCode
            self.tax3Name = tax3Name
            self.tax3Rate = tax3Rate
            self.tax3JurisType = tax3JurisType
            self.tax3JurisName = tax3JurisName
            self.tax3JurisCode = tax3JurisCode
            self.tax4Name = tax4Name
            self.tax4Rate = tax4Rate
            self.tax4JurisType = tax4JurisType
            self.tax4JurisName = tax4JurisName
            self.tax4JurisCode = tax4JurisCode
            self.serviceType = serviceType
            self.timeZone = timeZone
            self.validFrom = validFrom
            self.validTill = validTill
            self.overwrite = overwrite
        }
    }
}

extension ChargebeeContracts7.CsvTaxRules {
    public enum Reply {}
}

extension ChargebeeContracts7.CsvTaxRules.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var csvTaxRule: Chargebee.CsvTaxRule

        public init(csvTaxRule: Chargebee.CsvTaxRule) {
            self.csvTaxRule = csvTaxRule
        }
    }
}

extension ChargebeeContracts7.CsvTaxRules.Request.CreateHeaders {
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

extension ChargebeeContracts7.CsvTaxRules.Request.CreateHeaders {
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

extension ChargebeeContracts7.CsvTaxRules.Request.Create.Tax1JurisType {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.CsvTaxRules.Request.Create.Tax2JurisType {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.CsvTaxRules.Request.Create.Tax3JurisType {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.CsvTaxRules.Request.Create.Tax4JurisType {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.CsvTaxRules.Request.Create.ServiceType {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.CsvTaxRules.Request.Create {
    public enum Tax1JurisType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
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

extension ChargebeeContracts7.CsvTaxRules.Request.Create {
    public enum Tax2JurisType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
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

extension ChargebeeContracts7.CsvTaxRules.Request.Create {
    public enum Tax3JurisType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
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

extension ChargebeeContracts7.CsvTaxRules.Request.Create {
    public enum Tax4JurisType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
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

extension ChargebeeContracts7.CsvTaxRules.Request.Create {
    public enum ServiceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case digital
        case other
        case notApplicable = "not_applicable"
    }
}
