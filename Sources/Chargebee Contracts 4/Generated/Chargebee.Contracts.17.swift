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

extension ChargebeeContracts4.HostedPages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CheckoutExistingForItems: CheckoutExistingForItems.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.CreateHeaders,
                _ request: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Reply.Create
        }
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems: HTTP.Interface {}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/hosted_pages/checkout_existing_for_items"
        HTTP.Header.record(ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.self)
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems {
    public enum Request {}
}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request {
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

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var layout: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.Layout?
        public var brandId: String?
        public var mandatoryItemsToRemove: [String]?
        public var replaceItemsList: Bool?
        public var invoiceDate: Int64?
        public var billingCycles: Int32?
        public var termsToCharge: Int32?
        public var reactivateFrom: Int64?
        public var billingAlignmentMode: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.BillingAlignmentMode?
        public var couponIds: [String]?
        public var replaceCouponList: Bool?
        public var reactivate: Bool?
        public var forceTermReset: Bool?
        public var changeOption: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.ChangeOption?
        public var changesScheduledAt: Int64?
        public var invoiceUsages: Bool?
        public var redirectUrl: String?
        public var cancelUrl: String?
        public var passThruContent: String?
        public var showBillingFrequencySelector: Bool?
        public var checkoutControls: Chargebee.Encoded<JSON>?
        public var allowOfflinePaymentMethods: Bool?
        public var subscription: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.Subscription?
        public var customer: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.Customer?
        public var card: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.Card?
        public var contractTerm: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.ContractTerm?
        public var subscriptionItems: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.SubscriptionItems?
        public var discounts: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.Discounts?
        public var itemTiers: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.ItemTiers?
        public var entityIdentifiers: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.EntityIdentifiers?
        public var allowedBillingFrequencies: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.AllowedBillingFrequencies?

        @inline(never)
        public init(
            layout: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.Layout? = nil,
            brandId: String? = nil,
            mandatoryItemsToRemove: [String]? = nil,
            replaceItemsList: Bool? = nil,
            invoiceDate: Int64? = nil,
            billingCycles: Int32? = nil,
            termsToCharge: Int32? = nil,
            reactivateFrom: Int64? = nil,
            billingAlignmentMode: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.BillingAlignmentMode? = nil,
            couponIds: [String]? = nil,
            replaceCouponList: Bool? = nil,
            reactivate: Bool? = nil,
            forceTermReset: Bool? = nil,
            changeOption: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.ChangeOption? = nil,
            changesScheduledAt: Int64? = nil,
            invoiceUsages: Bool? = nil,
            redirectUrl: String? = nil,
            cancelUrl: String? = nil,
            passThruContent: String? = nil,
            showBillingFrequencySelector: Bool? = nil,
            checkoutControls: Chargebee.Encoded<JSON>? = nil,
            allowOfflinePaymentMethods: Bool? = nil,
            subscription: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.Subscription? = nil,
            customer: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.Customer? = nil,
            card: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.Card? = nil,
            contractTerm: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.ContractTerm? = nil,
            subscriptionItems: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.SubscriptionItems? = nil,
            discounts: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.Discounts? = nil,
            itemTiers: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.ItemTiers? = nil,
            entityIdentifiers: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.EntityIdentifiers? = nil,
            allowedBillingFrequencies: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.AllowedBillingFrequencies? = nil
        ) {
            self.layout = layout
            self.brandId = brandId
            self.mandatoryItemsToRemove = mandatoryItemsToRemove
            self.replaceItemsList = replaceItemsList
            self.invoiceDate = invoiceDate
            self.billingCycles = billingCycles
            self.termsToCharge = termsToCharge
            self.reactivateFrom = reactivateFrom
            self.billingAlignmentMode = billingAlignmentMode
            self.couponIds = couponIds
            self.replaceCouponList = replaceCouponList
            self.reactivate = reactivate
            self.forceTermReset = forceTermReset
            self.changeOption = changeOption
            self.changesScheduledAt = changesScheduledAt
            self.invoiceUsages = invoiceUsages
            self.redirectUrl = redirectUrl
            self.cancelUrl = cancelUrl
            self.passThruContent = passThruContent
            self.showBillingFrequencySelector = showBillingFrequencySelector
            self.checkoutControls = checkoutControls
            self.allowOfflinePaymentMethods = allowOfflinePaymentMethods
            self.subscription = subscription
            self.customer = customer
            self.card = card
            self.contractTerm = contractTerm
            self.subscriptionItems = subscriptionItems
            self.discounts = discounts
            self.itemTiers = itemTiers
            self.entityIdentifiers = entityIdentifiers
            self.allowedBillingFrequencies = allowedBillingFrequencies
        }
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems {
    public enum Reply {}
}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var hostedPage: Chargebee.HostedPage

        public init(hostedPage: Chargebee.HostedPage) {
            self.hostedPage = hostedPage
        }
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.CreateHeaders {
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

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.CreateHeaders {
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

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.Layout {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.BillingAlignmentMode {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.ChangeOption {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.Subscription.AutoCollection {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.Subscription.OfflinePaymentMethod {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.Subscription {
    public enum AutoCollection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case on
        case off
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.Subscription {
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

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.ContractTerm.ActionAtTermEnd {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.ContractTerm {
    public enum ActionAtTermEnd: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case renew
        case evergreen
        case cancel
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.SubscriptionItems.ChargeOnEvent {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.SubscriptionItems.ChargeOnOption {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.SubscriptionItems {
    public enum ChargeOnEvent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case subscriptionCreation = "subscription_creation"
        case subscriptionTrialStart = "subscription_trial_start"
        case planActivation = "plan_activation"
        case subscriptionActivation = "subscription_activation"
        case contractTermination = "contract_termination"
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.SubscriptionItems {
    public enum ChargeOnOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case immediately
        case onEvent = "on_event"
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.Discounts.ApplyOn {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.Discounts.DurationType {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.Discounts.PeriodUnit {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.Discounts.OperationType {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.Discounts {
    public enum ApplyOn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoiceAmount = "invoice_amount"
        case specificItemPrice = "specific_item_price"
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.Discounts {
    public enum DurationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case oneTime = "one_time"
        case forever
        case limitedPeriod = "limited_period"
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.Discounts {
    public enum PeriodUnit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
        case year
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.Discounts {
    public enum OperationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case add
        case remove
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.ItemTiers.PricingType {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.ItemTiers {
    public enum PricingType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case perUnit = "per_unit"
        case flatFee = "flat_fee"
        case package
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.EntityIdentifiers.Operation {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.EntityIdentifiers {
    public enum Operation: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case create
        case update
        case delete
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.AllowedBillingFrequencies.PeriodUnit {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.AllowedBillingFrequencies {
    public enum PeriodUnit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
        case year
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create {
    public enum Layout: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inApp = "in_app"
        case fullPage = "full_page"
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create {
    public enum BillingAlignmentMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case immediate
        case delayed
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create {
    public enum ChangeOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case immediately
        case endOfTerm = "end_of_term"
        case specificDate = "specific_date"
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create {
    @Form(keys: .snake)
    public struct Subscription: Hashable, Sendable, Form.Coded {
        public var id: String
        public var startDate: Int64?
        public var trialEnd: Int64?
        public var autoCollection: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.Subscription.AutoCollection?
        public var offlinePaymentMethod: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.Subscription.OfflinePaymentMethod?
        public var invoiceNotes: String?
        public var contractTermBillingCycleOnRenewal: Int32?
        @Remaining
        public var additional: [String: String]

        public init(
            id: String,
            startDate: Int64? = nil,
            trialEnd: Int64? = nil,
            autoCollection: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.Subscription.AutoCollection? = nil,
            offlinePaymentMethod: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.Subscription.OfflinePaymentMethod? = nil,
            invoiceNotes: String? = nil,
            contractTermBillingCycleOnRenewal: Int32? = nil,
            additional: [String: String] = [:]
        ) {
            self.id = id
            self.startDate = startDate
            self.trialEnd = trialEnd
            self.autoCollection = autoCollection
            self.offlinePaymentMethod = offlinePaymentMethod
            self.invoiceNotes = invoiceNotes
            self.contractTermBillingCycleOnRenewal = contractTermBillingCycleOnRenewal
            self.additional = additional
        }
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create {
    @Form(keys: .snake)
    public struct Customer: Hashable, Sendable, Form.Coded {
        public var vatNumber: String?
        public var vatNumberPrefix: String?
        public var isEinvoiceEnabled: Bool?
        public var entityIdentifierScheme: String?
        public var entityIdentifierStandard: String?
        @Remaining
        public var additional: [String: String]

        public init(
            vatNumber: String? = nil,
            vatNumberPrefix: String? = nil,
            isEinvoiceEnabled: Bool? = nil,
            entityIdentifierScheme: String? = nil,
            entityIdentifierStandard: String? = nil,
            additional: [String: String] = [:]
        ) {
            self.vatNumber = vatNumber
            self.vatNumberPrefix = vatNumberPrefix
            self.isEinvoiceEnabled = isEinvoiceEnabled
            self.entityIdentifierScheme = entityIdentifierScheme
            self.entityIdentifierStandard = entityIdentifierStandard
            self.additional = additional
        }
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create {
    @Form(keys: .snake)
    public struct Card: Hashable, Sendable, Form.Coded {
        public var gatewayAccountId: String?

        public init(gatewayAccountId: String? = nil) {
            self.gatewayAccountId = gatewayAccountId
        }
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create {
    @Form(keys: .snake)
    public struct ContractTerm: Hashable, Sendable, Form.Coded {
        public var actionAtTermEnd: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.ContractTerm.ActionAtTermEnd?
        public var cancellationCutoffPeriod: Int32?

        public init(actionAtTermEnd: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.ContractTerm.ActionAtTermEnd? = nil, cancellationCutoffPeriod: Int32? = nil) {
            self.actionAtTermEnd = actionAtTermEnd
            self.cancellationCutoffPeriod = cancellationCutoffPeriod
        }
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create {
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
        public var chargeOnEvent: [ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.SubscriptionItems.ChargeOnEvent]?
        public var chargeOnce: [Bool]?
        public var chargeOnOption: [ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.SubscriptionItems.ChargeOnOption]?

        public init(
            itemPriceId: [String],
            quantity: [Int32]? = nil,
            quantityInDecimal: [String]? = nil,
            unitPrice: [Int64]? = nil,
            unitPriceInDecimal: [String]? = nil,
            billingCycles: [Int32]? = nil,
            trialEnd: [Int64]? = nil,
            servicePeriodDays: [Int32]? = nil,
            chargeOnEvent: [ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.SubscriptionItems.ChargeOnEvent]? = nil,
            chargeOnce: [Bool]? = nil,
            chargeOnOption: [ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.SubscriptionItems.ChargeOnOption]? = nil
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
        }
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var durationType: [ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.Discounts.DurationType]
        public var operationType: [ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.Discounts.OperationType]
        public var applyOn: [ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.Discounts.ApplyOn]?
        public var percentage: [Double]?
        public var amount: [Int64]?
        public var period: [Int32]?
        public var periodUnit: [ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.Discounts.PeriodUnit]?
        public var includedInMrr: [Bool]?
        public var itemPriceId: [String]?
        public var quantity: [Int32]?
        public var id: [String]?

        public init(
            durationType: [ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.Discounts.DurationType],
            operationType: [ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.Discounts.OperationType],
            applyOn: [ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.Discounts.ApplyOn]? = nil,
            percentage: [Double]? = nil,
            amount: [Int64]? = nil,
            period: [Int32]? = nil,
            periodUnit: [ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.Discounts.PeriodUnit]? = nil,
            includedInMrr: [Bool]? = nil,
            itemPriceId: [String]? = nil,
            quantity: [Int32]? = nil,
            id: [String]? = nil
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
        }
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create {
    @Form(keys: .snake)
    public struct ItemTiers: Hashable, Sendable, Form.Coded {
        public var itemPriceId: [String]?
        public var startingUnit: [Int32]?
        public var endingUnit: [Int32]?
        public var price: [Int64]?
        public var startingUnitInDecimal: [String]?
        public var endingUnitInDecimal: [String]?
        public var priceInDecimal: [String]?
        public var pricingType: [ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.ItemTiers.PricingType]?
        public var packageSize: [Int32]?

        public init(
            itemPriceId: [String]? = nil,
            startingUnit: [Int32]? = nil,
            endingUnit: [Int32]? = nil,
            price: [Int64]? = nil,
            startingUnitInDecimal: [String]? = nil,
            endingUnitInDecimal: [String]? = nil,
            priceInDecimal: [String]? = nil,
            pricingType: [ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.ItemTiers.PricingType]? = nil,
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

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create {
    @Form(keys: .snake)
    public struct EntityIdentifiers: Hashable, Sendable, Form.Coded {
        public var id: [String]?
        public var scheme: [String]?
        public var value: [String]?
        public var operation: [ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.EntityIdentifiers.Operation]?
        public var standard: [String]?

        public init(
            id: [String]? = nil,
            scheme: [String]? = nil,
            value: [String]? = nil,
            operation: [ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.EntityIdentifiers.Operation]? = nil,
            standard: [String]? = nil
        ) {
            self.id = id
            self.scheme = scheme
            self.value = value
            self.operation = operation
            self.standard = standard
        }
    }
}

extension ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create {
    @Form(keys: .snake)
    public struct AllowedBillingFrequencies: Hashable, Sendable, Form.Coded {
        public var period: [Int32]?
        public var periodUnit: [ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.AllowedBillingFrequencies.PeriodUnit]?

        public init(period: [Int32]? = nil, periodUnit: [ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.AllowedBillingFrequencies.PeriodUnit]? = nil) {
            self.period = period
            self.periodUnit = periodUnit
        }
    }
}
