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

extension ChargebeeContracts4.Estimates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CreateSubscriptionForItems: CreateSubscriptionForItems.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.CreateHeaders,
                _ request: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Reply.Create
        }
    }
}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems: HTTP.Interface {}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/estimates/create_subscription_for_items"
        HTTP.Header.record(ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.self)
    }
}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems {
    public enum Request {}
}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request {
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

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var billingCycles: Int32?
        public var mandatoryItemsToRemove: [String]?
        public var termsToCharge: Int32?
        public var billingAlignmentMode: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.BillingAlignmentMode?
        public var couponIds: [String]?
        public var invoiceImmediately: Bool?
        public var invoiceDate: Int64?
        public var clientProfileId: String?
        public var subscription: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Subscription?
        public var billingAddress: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.BillingAddress?
        public var shippingAddress: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.ShippingAddress?
        public var customer: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Customer?
        public var contractTerm: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.ContractTerm?
        public var subscriptionItems: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.SubscriptionItems?
        public var discounts: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Discounts?
        public var itemTiers: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.ItemTiers?
        public var taxProvidersFields: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.TaxProvidersFields?

        @inline(never)
        public init(
            billingCycles: Int32? = nil,
            mandatoryItemsToRemove: [String]? = nil,
            termsToCharge: Int32? = nil,
            billingAlignmentMode: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.BillingAlignmentMode? = nil,
            couponIds: [String]? = nil,
            invoiceImmediately: Bool? = nil,
            invoiceDate: Int64? = nil,
            clientProfileId: String? = nil,
            subscription: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Subscription? = nil,
            billingAddress: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.BillingAddress? = nil,
            shippingAddress: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.ShippingAddress? = nil,
            customer: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Customer? = nil,
            contractTerm: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.ContractTerm? = nil,
            subscriptionItems: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.SubscriptionItems? = nil,
            discounts: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Discounts? = nil,
            itemTiers: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.ItemTiers? = nil,
            taxProvidersFields: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.TaxProvidersFields? = nil
        ) {
            self.billingCycles = billingCycles
            self.mandatoryItemsToRemove = mandatoryItemsToRemove
            self.termsToCharge = termsToCharge
            self.billingAlignmentMode = billingAlignmentMode
            self.couponIds = couponIds
            self.invoiceImmediately = invoiceImmediately
            self.invoiceDate = invoiceDate
            self.clientProfileId = clientProfileId
            self.subscription = subscription
            self.billingAddress = billingAddress
            self.shippingAddress = shippingAddress
            self.customer = customer
            self.contractTerm = contractTerm
            self.subscriptionItems = subscriptionItems
            self.discounts = discounts
            self.itemTiers = itemTiers
            self.taxProvidersFields = taxProvidersFields
        }
    }
}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems {
    public enum Reply {}
}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var estimate: Chargebee.Estimate

        @inline(never)
        public init(estimate: Chargebee.Estimate) {
            self.estimate = estimate
        }
    }
}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.CreateHeaders {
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

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.CreateHeaders {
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

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.BillingAlignmentMode {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Subscription.OfflinePaymentMethod {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Subscription.FreePeriodUnit {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Subscription.TrialEndAction {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Subscription {
    public enum OfflinePaymentMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case noPreference = "no_preference"
        case cash
        case check
        case bankTransfer = "bank_transfer"
        case achCredit = "ach_credit"
        case sepaCredit = "sepa_credit"
        case boleto
        case usAutomatedBankTransfer = "us_automated_bank_transfer"
        case euAutomatedBankTransfer = "eu_automated_bank_transfer"
        case ukAutomatedBankTransfer = "uk_automated_bank_transfer"
        case jpAutomatedBankTransfer = "jp_automated_bank_transfer"
        case mxAutomatedBankTransfer = "mx_automated_bank_transfer"
        case custom
    }
}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Subscription {
    public enum FreePeriodUnit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
        case year
    }
}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Subscription {
    public enum TrialEndAction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case siteDefault = "site_default"
        case planDefault = "plan_default"
        case activateSubscription = "activate_subscription"
        case cancelSubscription = "cancel_subscription"
    }
}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.BillingAddress.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.BillingAddress {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.ShippingAddress.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.ShippingAddress {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Customer.Taxability {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Customer.EntityCode {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Customer.CustomerType {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Customer {
    public enum Taxability: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case taxable
        case exempt
        case zeroRated = "zero_rated"
    }
}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Customer {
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

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Customer {
    public enum CustomerType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case residential
        case business
        case seniorCitizen = "senior_citizen"
        case industrial
    }
}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.ContractTerm.ActionAtTermEnd {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.ContractTerm {
    public enum ActionAtTermEnd: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case renew
        case evergreen
        case cancel
    }
}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.SubscriptionItems.ChargeOnEvent {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.SubscriptionItems.ChargeOnOption {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.SubscriptionItems {
    public enum ChargeOnEvent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case subscriptionCreation = "subscription_creation"
        case subscriptionTrialStart = "subscription_trial_start"
        case planActivation = "plan_activation"
        case subscriptionActivation = "subscription_activation"
        case contractTermination = "contract_termination"
    }
}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.SubscriptionItems {
    public enum ChargeOnOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case immediately
        case onEvent = "on_event"
    }
}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Discounts.ApplyOn {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Discounts.DurationType {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Discounts.PeriodUnit {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Discounts {
    public enum ApplyOn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoiceAmount = "invoice_amount"
        case specificItemPrice = "specific_item_price"
    }
}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Discounts {
    public enum DurationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case oneTime = "one_time"
        case forever
        case limitedPeriod = "limited_period"
    }
}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Discounts {
    public enum PeriodUnit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
        case year
    }
}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.ItemTiers.PricingType {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.ItemTiers {
    public enum PricingType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case perUnit = "per_unit"
        case flatFee = "flat_fee"
        case package
    }
}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create {
    public enum BillingAlignmentMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case immediate
        case delayed
    }
}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create {
    @Form(keys: .snake)
    public struct Subscription: Hashable, Sendable, Form.Coded {
        public var id: String?
        public var trialEnd: Int64?
        public var startDate: Int64?
        public var offlinePaymentMethod: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Subscription.OfflinePaymentMethod?
        public var freePeriod: Int32?
        public var freePeriodUnit: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Subscription.FreePeriodUnit?
        public var contractTermBillingCycleOnRenewal: Int32?
        public var trialEndAction: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Subscription.TrialEndAction?

        public init(
            id: String? = nil,
            trialEnd: Int64? = nil,
            startDate: Int64? = nil,
            offlinePaymentMethod: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Subscription.OfflinePaymentMethod? = nil,
            freePeriod: Int32? = nil,
            freePeriodUnit: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Subscription.FreePeriodUnit? = nil,
            contractTermBillingCycleOnRenewal: Int32? = nil,
            trialEndAction: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Subscription.TrialEndAction? = nil
        ) {
            self.id = id
            self.trialEnd = trialEnd
            self.startDate = startDate
            self.offlinePaymentMethod = offlinePaymentMethod
            self.freePeriod = freePeriod
            self.freePeriodUnit = freePeriodUnit
            self.contractTermBillingCycleOnRenewal = contractTermBillingCycleOnRenewal
            self.trialEndAction = trialEndAction
        }
    }
}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create {
    @Form(keys: .snake)
    public struct BillingAddress: Hashable, Sendable, Form.Coded {
        public var line1: String?
        public var line2: String?
        public var line3: String?
        public var city: String?
        public var stateCode: String?
        public var zip: String?
        public var country: String?
        public var validationStatus: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.BillingAddress.ValidationStatus?

        public init(
            line1: String? = nil,
            line2: String? = nil,
            line3: String? = nil,
            city: String? = nil,
            stateCode: String? = nil,
            zip: String? = nil,
            country: String? = nil,
            validationStatus: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.BillingAddress.ValidationStatus? = nil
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

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create {
    @Form(keys: .snake)
    public struct ShippingAddress: Hashable, Sendable, Form.Coded {
        public var line1: String?
        public var line2: String?
        public var line3: String?
        public var city: String?
        public var stateCode: String?
        public var zip: String?
        public var country: String?
        public var validationStatus: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.ShippingAddress.ValidationStatus?

        public init(
            line1: String? = nil,
            line2: String? = nil,
            line3: String? = nil,
            city: String? = nil,
            stateCode: String? = nil,
            zip: String? = nil,
            country: String? = nil,
            validationStatus: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.ShippingAddress.ValidationStatus? = nil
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

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create {
    @Form(keys: .snake)
    public struct Customer: Hashable, Sendable, Form.Coded {
        public var vatNumber: String?
        public var vatNumberPrefix: String?
        public var registeredForGst: Bool?
        public var taxability: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Customer.Taxability?
        public var entityCode: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Customer.EntityCode?
        public var exemptNumber: String?
        public var exemptionDetails: [String]?
        public var customerType: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Customer.CustomerType?

        public init(
            vatNumber: String? = nil,
            vatNumberPrefix: String? = nil,
            registeredForGst: Bool? = nil,
            taxability: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Customer.Taxability? = nil,
            entityCode: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Customer.EntityCode? = nil,
            exemptNumber: String? = nil,
            exemptionDetails: [String]? = nil,
            customerType: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Customer.CustomerType? = nil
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

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create {
    @Form(keys: .snake)
    public struct ContractTerm: Hashable, Sendable, Form.Coded {
        public var actionAtTermEnd: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.ContractTerm.ActionAtTermEnd?
        public var cancellationCutoffPeriod: Int32?

        public init(actionAtTermEnd: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.ContractTerm.ActionAtTermEnd? = nil, cancellationCutoffPeriod: Int32? = nil) {
            self.actionAtTermEnd = actionAtTermEnd
            self.cancellationCutoffPeriod = cancellationCutoffPeriod
        }
    }
}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create {
    @Form(keys: .snake)
    public struct SubscriptionItems: Hashable, Sendable, Form.Coded {
        public var itemPriceId: [String]
        public var quantity: [Int32]?
        public var quantityInDecimal: [String]?
        public var unitPrice: [Int64]?
        public var unitPriceInDecimal: [String]?
        public var billingCycles: [Int32]?
        public var trialEnd: [Int64]?
        public var servicePeriodDays: [Int32]?
        public var chargeOnEvent: [ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.SubscriptionItems.ChargeOnEvent]?
        public var chargeOnce: [Bool]?
        public var description: [String]?
        public var chargeOnOption: [ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.SubscriptionItems.ChargeOnOption]?

        public init(
            itemPriceId: [String],
            quantity: [Int32]? = nil,
            quantityInDecimal: [String]? = nil,
            unitPrice: [Int64]? = nil,
            unitPriceInDecimal: [String]? = nil,
            billingCycles: [Int32]? = nil,
            trialEnd: [Int64]? = nil,
            servicePeriodDays: [Int32]? = nil,
            chargeOnEvent: [ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.SubscriptionItems.ChargeOnEvent]? = nil,
            chargeOnce: [Bool]? = nil,
            description: [String]? = nil,
            chargeOnOption: [ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.SubscriptionItems.ChargeOnOption]? = nil
        ) {
            self.itemPriceId = itemPriceId
            self.quantity = quantity
            self.quantityInDecimal = quantityInDecimal
            self.unitPrice = unitPrice
            self.unitPriceInDecimal = unitPriceInDecimal
            self.billingCycles = billingCycles
            self.trialEnd = trialEnd
            self.servicePeriodDays = servicePeriodDays
            self.chargeOnEvent = chargeOnEvent
            self.chargeOnce = chargeOnce
            self.description = description
            self.chargeOnOption = chargeOnOption
        }
    }
}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var durationType: [ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Discounts.DurationType]
        public var applyOn: [ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Discounts.ApplyOn]?
        public var percentage: [Double]?
        public var amount: [Int64]?
        public var period: [Int32]?
        public var periodUnit: [ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Discounts.PeriodUnit]?
        public var includedInMrr: [Bool]?
        public var itemPriceId: [String]?
        public var quantity: [Int32]?
        public var description: [String]?

        public init(
            durationType: [ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Discounts.DurationType],
            applyOn: [ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Discounts.ApplyOn]? = nil,
            percentage: [Double]? = nil,
            amount: [Int64]? = nil,
            period: [Int32]? = nil,
            periodUnit: [ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Discounts.PeriodUnit]? = nil,
            includedInMrr: [Bool]? = nil,
            itemPriceId: [String]? = nil,
            quantity: [Int32]? = nil,
            description: [String]? = nil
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
            self.description = description
        }
    }
}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create {
    @Form(keys: .snake)
    public struct ItemTiers: Hashable, Sendable, Form.Coded {
        public var itemPriceId: [String]?
        public var startingUnit: [Int32]?
        public var endingUnit: [Int32]?
        public var price: [Int64]?
        public var startingUnitInDecimal: [String]?
        public var endingUnitInDecimal: [String]?
        public var priceInDecimal: [String]?
        public var pricingType: [ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.ItemTiers.PricingType]?
        public var packageSize: [Int32]?

        public init(
            itemPriceId: [String]? = nil,
            startingUnit: [Int32]? = nil,
            endingUnit: [Int32]? = nil,
            price: [Int64]? = nil,
            startingUnitInDecimal: [String]? = nil,
            endingUnitInDecimal: [String]? = nil,
            priceInDecimal: [String]? = nil,
            pricingType: [ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.ItemTiers.PricingType]? = nil,
            packageSize: [Int32]? = nil
        ) {
            self.itemPriceId = itemPriceId
            self.startingUnit = startingUnit
            self.endingUnit = endingUnit
            self.price = price
            self.startingUnitInDecimal = startingUnitInDecimal
            self.endingUnitInDecimal = endingUnitInDecimal
            self.priceInDecimal = priceInDecimal
            self.pricingType = pricingType
            self.packageSize = packageSize
        }
    }
}

extension ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create {
    @Form(keys: .snake)
    public struct TaxProvidersFields: Hashable, Sendable, Form.Coded {
        public var providerName: [String]?
        public var fieldId: [String]?
        public var fieldValue: [String]?

        public init(providerName: [String]? = nil, fieldId: [String]? = nil, fieldValue: [String]? = nil) {
            self.providerName = providerName
            self.fieldId = fieldId
            self.fieldValue = fieldValue
        }
    }
}
