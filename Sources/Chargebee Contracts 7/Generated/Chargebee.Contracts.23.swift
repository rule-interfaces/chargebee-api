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

extension ChargebeeContracts7.PricingPageSessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CreateForNewSubscription: CreateForNewSubscription.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.CreateHeaders,
                _ request: ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Reply.Create
        }
    }
}

extension ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription: HTTP.Interface {}

extension ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/pricing_page_sessions/create_for_new_subscription"
        HTTP.Header.record(ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.self)
    }
}

extension ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription {
    public enum Request {}
}

extension ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request {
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

extension ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var redirectUrl: String?
        public var businessEntityId: String?
        public var autoSelectLocalCurrency: Bool?
        public var custom: Chargebee.Encoded<JSON>?
        public var locale: String?
        public var pricingPage: ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.PricingPage?
        public var subscription: ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.Subscription?
        public var customer: ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.Customer?
        public var billingAddress: ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.BillingAddress?
        public var shippingAddress: ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.ShippingAddress?
        public var contractTerm: ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.ContractTerm?
        public var discounts: ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.Discounts?

        @inline(never)
        public init(
            redirectUrl: String? = nil,
            businessEntityId: String? = nil,
            autoSelectLocalCurrency: Bool? = nil,
            custom: Chargebee.Encoded<JSON>? = nil,
            locale: String? = nil,
            pricingPage: ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.PricingPage? = nil,
            subscription: ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.Subscription? = nil,
            customer: ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.Customer? = nil,
            billingAddress: ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.BillingAddress? = nil,
            shippingAddress: ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.ShippingAddress? = nil,
            contractTerm: ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.ContractTerm? = nil,
            discounts: ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.Discounts? = nil
        ) {
            self.redirectUrl = redirectUrl
            self.businessEntityId = businessEntityId
            self.autoSelectLocalCurrency = autoSelectLocalCurrency
            self.custom = custom
            self.locale = locale
            self.pricingPage = pricingPage
            self.subscription = subscription
            self.customer = customer
            self.billingAddress = billingAddress
            self.shippingAddress = shippingAddress
            self.contractTerm = contractTerm
            self.discounts = discounts
        }
    }
}

extension ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription {
    public enum Reply {}
}

extension ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var pricingPageSession: Chargebee.PricingPageSession

        public init(pricingPageSession: Chargebee.PricingPageSession) {
            self.pricingPageSession = pricingPageSession
        }
    }
}

extension ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.CreateHeaders {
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

extension ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.CreateHeaders {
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

extension ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.BillingAddress.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.BillingAddress {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.ShippingAddress.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.ShippingAddress {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.ContractTerm.ActionAtTermEnd {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.ContractTerm {
    public enum ActionAtTermEnd: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case renew
        case evergreen
        case cancel
        case renewOnce = "renew_once"
    }
}

extension ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.Discounts.ApplyOn {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.Discounts.DurationType {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.Discounts.PeriodUnit {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.Discounts {
    public enum ApplyOn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoiceAmount = "invoice_amount"
        case specificItemPrice = "specific_item_price"
    }
}

extension ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.Discounts {
    public enum DurationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case oneTime = "one_time"
        case forever
        case limitedPeriod = "limited_period"
    }
}

extension ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.Discounts {
    public enum PeriodUnit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
        case year
    }
}

extension ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create {
    @Form(keys: .snake)
    public struct PricingPage: Hashable, Sendable, Form.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create {
    @Form(keys: .snake)
    public struct Subscription: Hashable, Sendable, Form.Coded {
        public var id: String?
        @Remaining
        public var additional: [String: String]

        public init(id: String? = nil, additional: [String: String] = [:]) {
            self.id = id
            self.additional = additional
        }
    }
}

extension ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create {
    @Form(keys: .snake)
    public struct Customer: Hashable, Sendable, Form.Coded {
        public var id: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var firstName: String?
        public var lastName: String?
        public var company: String?
        public var phone: String?
        public var locale: String?
        @Remaining
        public var additional: [String: String]

        public init(
            id: String? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            company: String? = nil,
            phone: String? = nil,
            locale: String? = nil,
            additional: [String: String] = [:]
        ) {
            self.id = id
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
            self.company = company
            self.phone = phone
            self.locale = locale
            self.additional = additional
        }
    }
}

extension ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create {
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
        public var validationStatus: ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.BillingAddress.ValidationStatus?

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
            validationStatus: ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.BillingAddress.ValidationStatus? = nil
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

extension ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create {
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
        public var validationStatus: ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.ShippingAddress.ValidationStatus?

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
            validationStatus: ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.ShippingAddress.ValidationStatus? = nil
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

extension ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create {
    @Form(keys: .snake)
    public struct ContractTerm: Hashable, Sendable, Form.Coded {
        public var actionAtTermEnd: ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.ContractTerm.ActionAtTermEnd?
        public var cancellationCutoffPeriod: Int32?

        public init(actionAtTermEnd: ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.ContractTerm.ActionAtTermEnd? = nil, cancellationCutoffPeriod: Int32? = nil) {
            self.actionAtTermEnd = actionAtTermEnd
            self.cancellationCutoffPeriod = cancellationCutoffPeriod
        }
    }
}

extension ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var durationType: [ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.Discounts.DurationType]
        public var applyOn: [ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.Discounts.ApplyOn]?
        public var percentage: [Double]?
        public var amount: [Int64]?
        public var period: [Int32]?
        public var periodUnit: [ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.Discounts.PeriodUnit]?
        public var includedInMrr: [Bool]?
        public var itemPriceId: [String]?
        public var quantity: [Int32]?
        public var label: [String]?

        public init(
            durationType: [ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.Discounts.DurationType],
            applyOn: [ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.Discounts.ApplyOn]? = nil,
            percentage: [Double]? = nil,
            amount: [Int64]? = nil,
            period: [Int32]? = nil,
            periodUnit: [ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create.Discounts.PeriodUnit]? = nil,
            includedInMrr: [Bool]? = nil,
            itemPriceId: [String]? = nil,
            quantity: [Int32]? = nil,
            label: [String]? = nil
        ) {
            self.durationType = durationType
            self.applyOn = applyOn
            self.percentage = percentage
            self.amount = amount
            self.period = period
            self.periodUnit = periodUnit
            self.includedInMrr = includedInMrr
            self.itemPriceId = itemPriceId
            self.quantity = quantity
            self.label = label
        }
    }
}
