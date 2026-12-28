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

extension ChargebeeContracts7.Purchases {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Estimate: Estimate.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ChargebeeContracts7.Purchases.Estimate.Request.CreateHeaders,
                _ request: ChargebeeContracts7.Purchases.Estimate.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Purchases.Estimate.Reply.Create
        }
    }
}

extension ChargebeeContracts7.Purchases.Estimate: HTTP.Interface {}

extension ChargebeeContracts7.Purchases.Estimate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/purchases/estimate"
        HTTP.Header.record(ChargebeeContracts7.Purchases.Estimate.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts7.Purchases.Estimate.Request.Create.self)
    }
}

extension ChargebeeContracts7.Purchases.Estimate {
    public enum Request {}
}

extension ChargebeeContracts7.Purchases.Estimate.Request {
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

extension ChargebeeContracts7.Purchases.Estimate.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var clientProfileId: String?
        public var customerId: String?
        public var customer: ChargebeeContracts7.Purchases.Estimate.Request.Create.Customer?
        public var billingAddress: ChargebeeContracts7.Purchases.Estimate.Request.Create.BillingAddress?
        public var purchaseItems: ChargebeeContracts7.Purchases.Estimate.Request.Create.PurchaseItems?
        public var itemTiers: ChargebeeContracts7.Purchases.Estimate.Request.Create.ItemTiers?
        public var shippingAddresses: ChargebeeContracts7.Purchases.Estimate.Request.Create.ShippingAddresses?
        public var discounts: ChargebeeContracts7.Purchases.Estimate.Request.Create.Discounts?
        public var subscriptionInfo: ChargebeeContracts7.Purchases.Estimate.Request.Create.SubscriptionInfo?
        public var contractTerms: ChargebeeContracts7.Purchases.Estimate.Request.Create.ContractTerms?

        @inline(never)
        public init(
            clientProfileId: String? = nil,
            customerId: String? = nil,
            customer: ChargebeeContracts7.Purchases.Estimate.Request.Create.Customer? = nil,
            billingAddress: ChargebeeContracts7.Purchases.Estimate.Request.Create.BillingAddress? = nil,
            purchaseItems: ChargebeeContracts7.Purchases.Estimate.Request.Create.PurchaseItems? = nil,
            itemTiers: ChargebeeContracts7.Purchases.Estimate.Request.Create.ItemTiers? = nil,
            shippingAddresses: ChargebeeContracts7.Purchases.Estimate.Request.Create.ShippingAddresses? = nil,
            discounts: ChargebeeContracts7.Purchases.Estimate.Request.Create.Discounts? = nil,
            subscriptionInfo: ChargebeeContracts7.Purchases.Estimate.Request.Create.SubscriptionInfo? = nil,
            contractTerms: ChargebeeContracts7.Purchases.Estimate.Request.Create.ContractTerms? = nil
        ) {
            self.clientProfileId = clientProfileId
            self.customerId = customerId
            self.customer = customer
            self.billingAddress = billingAddress
            self.purchaseItems = purchaseItems
            self.itemTiers = itemTiers
            self.shippingAddresses = shippingAddresses
            self.discounts = discounts
            self.subscriptionInfo = subscriptionInfo
            self.contractTerms = contractTerms
        }
    }
}

extension ChargebeeContracts7.Purchases.Estimate {
    public enum Reply {}
}

extension ChargebeeContracts7.Purchases.Estimate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var estimate: Chargebee.Estimate

        @inline(never)
        public init(estimate: Chargebee.Estimate) {
            self.estimate = estimate
        }
    }
}

extension ChargebeeContracts7.Purchases.Estimate.Request.CreateHeaders {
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

extension ChargebeeContracts7.Purchases.Estimate.Request.CreateHeaders {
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

extension ChargebeeContracts7.Purchases.Estimate.Request.Create.Customer.Taxability {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.Purchases.Estimate.Request.Create.Customer.EntityCode {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.Purchases.Estimate.Request.Create.Customer.CustomerType {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.Purchases.Estimate.Request.Create.Customer {
    public enum Taxability: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case taxable
        case exempt
        case zeroRated = "zero_rated"
    }
}

extension ChargebeeContracts7.Purchases.Estimate.Request.Create.Customer {
    public enum EntityCode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case a
        case b
        case c
        case d
        case e
        case f
        case g
        case h
        case i
        case j
        case k
        case l
        case m
        case n
        case p
        case q
        case r
        case med1
        case med2
    }
}

extension ChargebeeContracts7.Purchases.Estimate.Request.Create.Customer {
    public enum CustomerType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case residential
        case business
        case seniorCitizen = "senior_citizen"
        case industrial
    }
}

extension ChargebeeContracts7.Purchases.Estimate.Request.Create.BillingAddress.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.Purchases.Estimate.Request.Create.BillingAddress {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts7.Purchases.Estimate.Request.Create.ShippingAddresses.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.Purchases.Estimate.Request.Create.ShippingAddresses {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts7.Purchases.Estimate.Request.Create.ContractTerms.ActionAtTermEnd {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.Purchases.Estimate.Request.Create.ContractTerms {
    public enum ActionAtTermEnd: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case renew
        case evergreen
        case cancel
        case renewOnce = "renew_once"
    }
}

extension ChargebeeContracts7.Purchases.Estimate.Request.Create {
    @Form(keys: .snake)
    public struct Customer: Hashable, Sendable, Form.Coded {
        public var vatNumber: String?
        public var vatNumberPrefix: String?
        public var registeredForGst: Bool?
        public var taxability: ChargebeeContracts7.Purchases.Estimate.Request.Create.Customer.Taxability?
        public var entityCode: ChargebeeContracts7.Purchases.Estimate.Request.Create.Customer.EntityCode?
        public var exemptNumber: String?
        public var exemptionDetails: [String]?
        public var customerType: ChargebeeContracts7.Purchases.Estimate.Request.Create.Customer.CustomerType?

        public init(
            vatNumber: String? = nil,
            vatNumberPrefix: String? = nil,
            registeredForGst: Bool? = nil,
            taxability: ChargebeeContracts7.Purchases.Estimate.Request.Create.Customer.Taxability? = nil,
            entityCode: ChargebeeContracts7.Purchases.Estimate.Request.Create.Customer.EntityCode? = nil,
            exemptNumber: String? = nil,
            exemptionDetails: [String]? = nil,
            customerType: ChargebeeContracts7.Purchases.Estimate.Request.Create.Customer.CustomerType? = nil
        ) {
            self.vatNumber = vatNumber
            self.vatNumberPrefix = vatNumberPrefix
            self.registeredForGst = registeredForGst
            self.taxability = taxability
            self.entityCode = entityCode
            self.exemptNumber = exemptNumber
            self.exemptionDetails = exemptionDetails
            self.customerType = customerType
        }
    }
}

extension ChargebeeContracts7.Purchases.Estimate.Request.Create {
    @Form(keys: .snake)
    public struct BillingAddress: Hashable, Sendable, Form.Coded {
        public var line1: String?
        public var line2: String?
        public var line3: String?
        public var city: String?
        public var stateCode: String?
        public var zip: String?
        public var country: String?
        public var validationStatus: ChargebeeContracts7.Purchases.Estimate.Request.Create.BillingAddress.ValidationStatus?

        public init(
            line1: String? = nil,
            line2: String? = nil,
            line3: String? = nil,
            city: String? = nil,
            stateCode: String? = nil,
            zip: String? = nil,
            country: String? = nil,
            validationStatus: ChargebeeContracts7.Purchases.Estimate.Request.Create.BillingAddress.ValidationStatus? = nil
        ) {
            self.line1 = line1
            self.line2 = line2
            self.line3 = line3
            self.city = city
            self.stateCode = stateCode
            self.zip = zip
            self.country = country
            self.validationStatus = validationStatus
        }
    }
}

extension ChargebeeContracts7.Purchases.Estimate.Request.Create {
    @Form(keys: .snake)
    public struct PurchaseItems: Hashable, Sendable, Form.Coded {
        public var index: [Int32]
        public var itemPriceId: [String]
        public var quantity: [Int32]?
        public var unitAmount: [Int32]?
        public var unitAmountInDecimal: [String]?
        public var quantityInDecimal: [String]?
        public var trialEnd: [Int64]?

        public init(
            index: [Int32],
            itemPriceId: [String],
            quantity: [Int32]? = nil,
            unitAmount: [Int32]? = nil,
            unitAmountInDecimal: [String]? = nil,
            quantityInDecimal: [String]? = nil,
            trialEnd: [Int64]? = nil
        ) {
            self.index = index
            self.itemPriceId = itemPriceId
            self.quantity = quantity
            self.unitAmount = unitAmount
            self.unitAmountInDecimal = unitAmountInDecimal
            self.quantityInDecimal = quantityInDecimal
            self.trialEnd = trialEnd
        }
    }
}

extension ChargebeeContracts7.Purchases.Estimate.Request.Create {
    @Form(keys: .snake)
    public struct ItemTiers: Hashable, Sendable, Form.Coded {
        public var index: [Int32]
        public var itemPriceId: [String]?
        public var startingUnit: [Int32]?
        public var endingUnit: [Int32]?
        public var price: [Int64]?
        public var startingUnitInDecimal: [String]?
        public var endingUnitInDecimal: [String]?
        public var priceInDecimal: [String]?

        public init(
            index: [Int32],
            itemPriceId: [String]? = nil,
            startingUnit: [Int32]? = nil,
            endingUnit: [Int32]? = nil,
            price: [Int64]? = nil,
            startingUnitInDecimal: [String]? = nil,
            endingUnitInDecimal: [String]? = nil,
            priceInDecimal: [String]? = nil
        ) {
            self.index = index
            self.itemPriceId = itemPriceId
            self.startingUnit = startingUnit
            self.endingUnit = endingUnit
            self.price = price
            self.startingUnitInDecimal = startingUnitInDecimal
            self.endingUnitInDecimal = endingUnitInDecimal
            self.priceInDecimal = priceInDecimal
        }
    }
}

extension ChargebeeContracts7.Purchases.Estimate.Request.Create {
    @Form(keys: .snake)
    public struct ShippingAddresses: Hashable, Sendable, Form.Coded {
        public var firstName: [String]?
        public var lastName: [String]?
        public var email: [Coder::Coder.Text<Email::Email.Address>]?
        public var company: [String]?
        public var phone: [String]?
        public var line1: [String]?
        public var line2: [String]?
        public var line3: [String]?
        public var city: [String]?
        public var state: [String]?
        public var stateCode: [String]?
        public var country: [String]?
        public var zip: [String]?
        public var validationStatus: [ChargebeeContracts7.Purchases.Estimate.Request.Create.ShippingAddresses.ValidationStatus]?

        public init(
            firstName: [String]? = nil,
            lastName: [String]? = nil,
            email: [Coder::Coder.Text<Email::Email.Address>]? = nil,
            company: [String]? = nil,
            phone: [String]? = nil,
            line1: [String]? = nil,
            line2: [String]? = nil,
            line3: [String]? = nil,
            city: [String]? = nil,
            state: [String]? = nil,
            stateCode: [String]? = nil,
            country: [String]? = nil,
            zip: [String]? = nil,
            validationStatus: [ChargebeeContracts7.Purchases.Estimate.Request.Create.ShippingAddresses.ValidationStatus]? = nil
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
            self.state = state
            self.stateCode = stateCode
            self.country = country
            self.zip = zip
            self.validationStatus = validationStatus
        }
    }
}

extension ChargebeeContracts7.Purchases.Estimate.Request.Create {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var index: [Int32]?
        public var couponId: [String]?
        public var percentage: [Double]?
        public var quantity: [Int32]?
        public var amount: [Int64]?
        public var includedInMrr: [Bool]?

        public init(index: [Int32]? = nil, couponId: [String]? = nil, percentage: [Double]? = nil, quantity: [Int32]? = nil, amount: [Int64]? = nil, includedInMrr: [Bool]? = nil) {
            self.index = index
            self.couponId = couponId
            self.percentage = percentage
            self.quantity = quantity
            self.amount = amount
            self.includedInMrr = includedInMrr
        }
    }
}

extension ChargebeeContracts7.Purchases.Estimate.Request.Create {
    @Form(keys: .snake)
    public struct SubscriptionInfo: Hashable, Sendable, Form.Coded {
        public var index: [Int32]
        public var subscriptionId: [String]?
        public var billingCycles: [Int32]?
        public var contractTermBillingCycleOnRenewal: [Int32]?
        public var trialEnd: [Int64]?
        public var startDate: [Int64]?

        public init(
            index: [Int32],
            subscriptionId: [String]? = nil,
            billingCycles: [Int32]? = nil,
            contractTermBillingCycleOnRenewal: [Int32]? = nil,
            trialEnd: [Int64]? = nil,
            startDate: [Int64]? = nil
        ) {
            self.index = index
            self.subscriptionId = subscriptionId
            self.billingCycles = billingCycles
            self.contractTermBillingCycleOnRenewal = contractTermBillingCycleOnRenewal
            self.trialEnd = trialEnd
            self.startDate = startDate
        }
    }
}

extension ChargebeeContracts7.Purchases.Estimate.Request.Create {
    @Form(keys: .snake)
    public struct ContractTerms: Hashable, Sendable, Form.Coded {
        public var index: [Int32]
        public var actionAtTermEnd: [ChargebeeContracts7.Purchases.Estimate.Request.Create.ContractTerms.ActionAtTermEnd]?
        public var cancellationCutoffPeriod: [Int32]?

        public init(index: [Int32], actionAtTermEnd: [ChargebeeContracts7.Purchases.Estimate.Request.Create.ContractTerms.ActionAtTermEnd]? = nil, cancellationCutoffPeriod: [Int32]? = nil) {
            self.index = index
            self.actionAtTermEnd = actionAtTermEnd
            self.cancellationCutoffPeriod = cancellationCutoffPeriod
        }
    }
}
