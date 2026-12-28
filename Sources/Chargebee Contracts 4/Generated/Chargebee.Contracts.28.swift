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

extension ChargebeeContracts4.Quotes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UpdateSubscriptionQuoteForItems: UpdateSubscriptionQuoteForItems.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.CreateHeaders,
                _ request: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Reply.Create
        }
    }
}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems: HTTP.Interface {}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/quotes/update_subscription_quote_for_items"
        HTTP.Header.record(ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.self)
    }
}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems {
    public enum Request {}
}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request {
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

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var name: String?
        public var notes: String?
        public var expiresAt: Int64?
        public var mandatoryItemsToRemove: [String]?
        public var replaceItemsList: Bool?
        public var billingCycles: Int32?
        public var termsToCharge: Int32?
        public var reactivateFrom: Int64?
        public var billingAlignmentMode: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.BillingAlignmentMode?
        public var couponIds: [String]?
        public var replaceCouponList: Bool?
        public var changeOption: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.ChangeOption?
        public var changesScheduledAt: Int64?
        public var forceTermReset: Bool?
        public var reactivate: Bool?
        public var netTermDays: Int32?
        public var subscription: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.Subscription?
        public var billingAddress: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.BillingAddress?
        public var shippingAddress: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.ShippingAddress?
        public var customer: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.Customer?
        public var contractTerm: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.ContractTerm?
        public var subscriptionItems: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.SubscriptionItems?
        public var discounts: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.Discounts?
        public var itemTiers: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.ItemTiers?
        public var coupons: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.Coupons?
        public var entitlementOverrides: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.EntitlementOverrides?
        @Remaining
        public var additional: [String: String]

        @inline(never)
        public init(
            name: String? = nil,
            notes: String? = nil,
            expiresAt: Int64? = nil,
            mandatoryItemsToRemove: [String]? = nil,
            replaceItemsList: Bool? = nil,
            billingCycles: Int32? = nil,
            termsToCharge: Int32? = nil,
            reactivateFrom: Int64? = nil,
            billingAlignmentMode: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.BillingAlignmentMode? = nil,
            couponIds: [String]? = nil,
            replaceCouponList: Bool? = nil,
            changeOption: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.ChangeOption? = nil,
            changesScheduledAt: Int64? = nil,
            forceTermReset: Bool? = nil,
            reactivate: Bool? = nil,
            netTermDays: Int32? = nil,
            subscription: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.Subscription? = nil,
            billingAddress: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.BillingAddress? = nil,
            shippingAddress: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.ShippingAddress? = nil,
            customer: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.Customer? = nil,
            contractTerm: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.ContractTerm? = nil,
            subscriptionItems: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.SubscriptionItems? = nil,
            discounts: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.Discounts? = nil,
            itemTiers: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.ItemTiers? = nil,
            coupons: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.Coupons? = nil,
            entitlementOverrides: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.EntitlementOverrides? = nil,
            additional: [String: String] = [:]
        ) {
            self.name = name
            self.notes = notes
            self.expiresAt = expiresAt
            self.mandatoryItemsToRemove = mandatoryItemsToRemove
            self.replaceItemsList = replaceItemsList
            self.billingCycles = billingCycles
            self.termsToCharge = termsToCharge
            self.reactivateFrom = reactivateFrom
            self.billingAlignmentMode = billingAlignmentMode
            self.couponIds = couponIds
            self.replaceCouponList = replaceCouponList
            self.changeOption = changeOption
            self.changesScheduledAt = changesScheduledAt
            self.forceTermReset = forceTermReset
            self.reactivate = reactivate
            self.netTermDays = netTermDays
            self.subscription = subscription
            self.billingAddress = billingAddress
            self.shippingAddress = shippingAddress
            self.customer = customer
            self.contractTerm = contractTerm
            self.subscriptionItems = subscriptionItems
            self.discounts = discounts
            self.itemTiers = itemTiers
            self.coupons = coupons
            self.entitlementOverrides = entitlementOverrides
            self.additional = additional
        }
    }
}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems {
    public enum Reply {}
}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var quote: Chargebee.Quote
        public var quotedSubscription: Chargebee.QuotedSubscription?
        public var quotedRamp: Chargebee.QuotedRamp?

        @inline(never)
        public init(quote: Chargebee.Quote, quotedSubscription: Chargebee.QuotedSubscription? = nil, quotedRamp: Chargebee.QuotedRamp? = nil) {
            self.quote = quote
            self.quotedSubscription = quotedSubscription
            self.quotedRamp = quotedRamp
        }
    }
}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.CreateHeaders {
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

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.CreateHeaders {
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

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.BillingAlignmentMode {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.ChangeOption {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.Subscription.AutoCollection {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.Subscription.OfflinePaymentMethod {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.Subscription {
    public enum AutoCollection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case on
        case off
    }
}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.Subscription {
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

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.BillingAddress.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.BillingAddress {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.ShippingAddress.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.ShippingAddress {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.ContractTerm.ActionAtTermEnd {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.ContractTerm {
    public enum ActionAtTermEnd: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case renew
        case evergreen
        case cancel
        case renewOnce = "renew_once"
    }
}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.SubscriptionItems.ChargeOnEvent {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.SubscriptionItems.ChargeOnOption {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.SubscriptionItems {
    public enum ChargeOnEvent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case subscriptionCreation = "subscription_creation"
        case subscriptionTrialStart = "subscription_trial_start"
        case planActivation = "plan_activation"
        case subscriptionActivation = "subscription_activation"
        case contractTermination = "contract_termination"
    }
}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.SubscriptionItems {
    public enum ChargeOnOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case immediately
        case onEvent = "on_event"
    }
}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.Discounts.ApplyOn {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.Discounts.DurationType {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.Discounts.PeriodUnit {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.Discounts.OperationType {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.Discounts {
    public enum ApplyOn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoiceAmount = "invoice_amount"
        case specificItemPrice = "specific_item_price"
    }
}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.Discounts {
    public enum DurationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case oneTime = "one_time"
        case forever
        case limitedPeriod = "limited_period"
    }
}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.Discounts {
    public enum PeriodUnit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
        case year
    }
}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.Discounts {
    public enum OperationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case add
        case remove
    }
}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.ItemTiers.PricingType {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.ItemTiers {
    public enum PricingType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case perUnit = "per_unit"
        case flatFee = "flat_fee"
        case package
    }
}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.EntitlementOverrides.EntityType {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.EntitlementOverrides {
    public enum EntityType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case planPrice = "plan_price"
        case addonPrice = "addon_price"
        case chargePrice = "charge_price"
    }
}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create {
    public enum BillingAlignmentMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case immediate
        case delayed
    }
}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create {
    public enum ChangeOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case immediately
        case specificDate = "specific_date"
    }
}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create {
    @Form(keys: .snake)
    public struct Subscription: Hashable, Sendable, Form.Coded {
        public var id: String
        public var startDate: Int64?
        public var trialEnd: Int64?
        public var autoCollection: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.Subscription.AutoCollection?
        public var offlinePaymentMethod: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.Subscription.OfflinePaymentMethod?
        public var contractTermBillingCycleOnRenewal: Int32?
        @Remaining
        public var additional: [String: String]

        public init(
            id: String,
            startDate: Int64? = nil,
            trialEnd: Int64? = nil,
            autoCollection: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.Subscription.AutoCollection? = nil,
            offlinePaymentMethod: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.Subscription.OfflinePaymentMethod? = nil,
            contractTermBillingCycleOnRenewal: Int32? = nil,
            additional: [String: String] = [:]
        ) {
            self.id = id
            self.startDate = startDate
            self.trialEnd = trialEnd
            self.autoCollection = autoCollection
            self.offlinePaymentMethod = offlinePaymentMethod
            self.contractTermBillingCycleOnRenewal = contractTermBillingCycleOnRenewal
            self.additional = additional
        }
    }
}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create {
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
        public var validationStatus: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.BillingAddress.ValidationStatus?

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
            validationStatus: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.BillingAddress.ValidationStatus? = nil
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

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create {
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
        public var validationStatus: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.ShippingAddress.ValidationStatus?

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
            validationStatus: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.ShippingAddress.ValidationStatus? = nil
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

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create {
    @Form(keys: .snake)
    public struct Customer: Hashable, Sendable, Form.Coded {
        public var vatNumber: String?
        public var vatNumberPrefix: String?
        public var registeredForGst: Bool?

        public init(vatNumber: String? = nil, vatNumberPrefix: String? = nil, registeredForGst: Bool? = nil) {
            self.vatNumber = vatNumber
            self.vatNumberPrefix = vatNumberPrefix
            self.registeredForGst = registeredForGst
        }
    }
}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create {
    @Form(keys: .snake)
    public struct ContractTerm: Hashable, Sendable, Form.Coded {
        public var actionAtTermEnd: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.ContractTerm.ActionAtTermEnd?
        public var cancellationCutoffPeriod: Int32?

        public init(actionAtTermEnd: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.ContractTerm.ActionAtTermEnd? = nil, cancellationCutoffPeriod: Int32? = nil) {
            self.actionAtTermEnd = actionAtTermEnd
            self.cancellationCutoffPeriod = cancellationCutoffPeriod
        }
    }
}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create {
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
        public var chargeOnEvent: [ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.SubscriptionItems.ChargeOnEvent]?
        public var chargeOnce: [Bool]?
        public var chargeOnOption: [ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.SubscriptionItems.ChargeOnOption]?
        public var startDate: [Int64]?
        public var endDate: [Int64]?
        public var description: [String]?
        public var rampTierId: [String]?

        public init(
            itemPriceId: [String],
            quantity: [Int32]? = nil,
            quantityInDecimal: [String]? = nil,
            unitPrice: [Int64]? = nil,
            unitPriceInDecimal: [String]? = nil,
            billingCycles: [Int32]? = nil,
            trialEnd: [Int64]? = nil,
            servicePeriodDays: [Int32]? = nil,
            chargeOnEvent: [ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.SubscriptionItems.ChargeOnEvent]? = nil,
            chargeOnce: [Bool]? = nil,
            chargeOnOption: [ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.SubscriptionItems.ChargeOnOption]? = nil,
            startDate: [Int64]? = nil,
            endDate: [Int64]? = nil,
            description: [String]? = nil,
            rampTierId: [String]? = nil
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
            self.chargeOnOption = chargeOnOption
            self.startDate = startDate
            self.endDate = endDate
            self.description = description
            self.rampTierId = rampTierId
        }
    }
}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var durationType: [ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.Discounts.DurationType]
        public var operationType: [ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.Discounts.OperationType]
        public var applyOn: [ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.Discounts.ApplyOn]?
        public var percentage: [Double]?
        public var amount: [Int64]?
        public var period: [Int32]?
        public var periodUnit: [ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.Discounts.PeriodUnit]?
        public var includedInMrr: [Bool]?
        public var itemPriceId: [String]?
        public var quantity: [Int32]?
        public var id: [String]?
        public var startDate: [Int64]?
        public var endDate: [Int64]?

        public init(
            durationType: [ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.Discounts.DurationType],
            operationType: [ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.Discounts.OperationType],
            applyOn: [ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.Discounts.ApplyOn]? = nil,
            percentage: [Double]? = nil,
            amount: [Int64]? = nil,
            period: [Int32]? = nil,
            periodUnit: [ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.Discounts.PeriodUnit]? = nil,
            includedInMrr: [Bool]? = nil,
            itemPriceId: [String]? = nil,
            quantity: [Int32]? = nil,
            id: [String]? = nil,
            startDate: [Int64]? = nil,
            endDate: [Int64]? = nil
        ) {
            self.durationType = durationType
            self.operationType = operationType
            self.applyOn = applyOn
            self.percentage = percentage
            self.amount = amount
            self.period = period
            self.periodUnit = periodUnit
            self.includedInMrr = includedInMrr
            self.itemPriceId = itemPriceId
            self.quantity = quantity
            self.id = id
            self.startDate = startDate
            self.endDate = endDate
        }
    }
}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create {
    @Form(keys: .snake)
    public struct ItemTiers: Hashable, Sendable, Form.Coded {
        public var itemPriceId: [String]?
        public var startingUnit: [Int32]?
        public var endingUnit: [Int32]?
        public var price: [Int64]?
        public var startingUnitInDecimal: [String]?
        public var endingUnitInDecimal: [String]?
        public var priceInDecimal: [String]?
        public var pricingType: [ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.ItemTiers.PricingType]?
        public var packageSize: [Int32]?
        public var rampTierId: [String]?

        public init(
            itemPriceId: [String]? = nil,
            startingUnit: [Int32]? = nil,
            endingUnit: [Int32]? = nil,
            price: [Int64]? = nil,
            startingUnitInDecimal: [String]? = nil,
            endingUnitInDecimal: [String]? = nil,
            priceInDecimal: [String]? = nil,
            pricingType: [ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.ItemTiers.PricingType]? = nil,
            packageSize: [Int32]? = nil,
            rampTierId: [String]? = nil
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
            self.rampTierId = rampTierId
        }
    }
}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create {
    @Form(keys: .snake)
    public struct Coupons: Hashable, Sendable, Form.Coded {
        public var id: [String]?
        public var startDate: [Int64]?
        public var endDate: [Int64]?

        public init(id: [String]? = nil, startDate: [Int64]? = nil, endDate: [Int64]? = nil) {
            self.id = id
            self.startDate = startDate
            self.endDate = endDate
        }
    }
}

extension ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create {
    @Form(keys: .snake)
    public struct EntitlementOverrides: Hashable, Sendable, Form.Coded {
        public var featureId: [String]?
        public var entityId: [String]?
        public var entityType: [ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.EntitlementOverrides.EntityType]?
        public var value: [String]?
        public var isEnabled: [Bool]?
        public var startDate: [Int64]?
        public var endDate: [Int64]?

        public init(
            featureId: [String]? = nil,
            entityId: [String]? = nil,
            entityType: [ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.EntitlementOverrides.EntityType]? = nil,
            value: [String]? = nil,
            isEnabled: [Bool]? = nil,
            startDate: [Int64]? = nil,
            endDate: [Int64]? = nil
        ) {
            self.featureId = featureId
            self.entityId = entityId
            self.entityType = entityType
            self.value = value
            self.isEnabled = isEnabled
            self.startDate = startDate
            self.endDate = endDate
        }
    }
}
