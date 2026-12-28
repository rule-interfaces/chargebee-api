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

extension ChargebeeContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Quotes: Quotes.Interface, Sendable {
        public protocol Interface {
            var updateSubscriptionQuoteForItems: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems { get }
            var quoteLineGroups: ChargebeeContracts4.Quotes.QuoteLineGroups { get }
            var createForChargeItemsAndCharges: ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges { get }
            var quoteEntitlements: ChargebeeContracts4.Quotes.QuoteEntitlements { get }
            func get(quoteId: String, _ headers: ChargebeeContracts4.Quotes.Request.GetHeaders) async throws(Chargebee.Failure) -> ChargebeeContracts4.Quotes.Reply.Get
            func updateStatus(
                quoteId: String,
                _ headers: ChargebeeContracts4.Quotes.Request.UpdateStatusHeaders,
                _ request: ChargebeeContracts4.Quotes.Request.UpdateStatus
            ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Quotes.Reply.UpdateStatus
            func extendExpiryDate(
                quoteId: String,
                _ headers: ChargebeeContracts4.Quotes.Request.ExtendExpiryDateHeaders,
                _ request: ChargebeeContracts4.Quotes.Request.ExtendExpiryDate
            ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Quotes.Reply.ExtendExpiryDate
            func editUpdateSubscriptionQuoteForItems(
                quoteId: String,
                _ headers: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItemsHeaders,
                _ request: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems
            ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Quotes.Reply.EditUpdateSubscriptionQuoteForItems
            func list(
                _ query: ChargebeeContracts4.Quotes.Request.ListQuery,
                _ headers: ChargebeeContracts4.Quotes.Request.ListHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Quotes.Reply.List
            func convert(
                quoteId: String,
                _ headers: ChargebeeContracts4.Quotes.Request.ConvertHeaders,
                _ request: ChargebeeContracts4.Quotes.Request.Convert
            ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Quotes.Reply.Convert
            func delete(
                quoteId: String,
                _ headers: ChargebeeContracts4.Quotes.Request.DeleteHeaders,
                _ request: ChargebeeContracts4.Quotes.Request.Delete
            ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Quotes.Reply.Delete
            func editCreateSubscriptionQuoteForItems(
                quoteId: String,
                _ headers: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItemsHeaders,
                _ request: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems
            ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Quotes.Reply.EditCreateSubscriptionQuoteForItems
            func editForChargeItemsAndCharges(
                quoteId: String,
                _ headers: ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndChargesHeaders,
                _ request: ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges
            ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Quotes.Reply.EditForChargeItemsAndCharges
            func pdf(
                quoteId: String,
                _ headers: ChargebeeContracts4.Quotes.Request.PdfHeaders,
                _ request: ChargebeeContracts4.Quotes.Request.Pdf
            ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Quotes.Reply.Pdf
        }
    }
}

extension ChargebeeContracts4.Quotes: HTTP.Interface {}

extension ChargebeeContracts4.Quotes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/quotes"
        \.quoteId
        HTTP.Header.record(ChargebeeContracts4.Quotes.Request.GetHeaders.self)
    }
}

extension ChargebeeContracts4.Quotes.UpdateStatus: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/quotes"
        \.quoteId
        "update_status"
        HTTP.Header.record(ChargebeeContracts4.Quotes.Request.UpdateStatusHeaders.self)
        HTTP.Body.form(ChargebeeContracts4.Quotes.Request.UpdateStatus.self)
    }
}

extension ChargebeeContracts4.Quotes.ExtendExpiryDate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/quotes"
        \.quoteId
        "extend_expiry_date"
        HTTP.Header.record(ChargebeeContracts4.Quotes.Request.ExtendExpiryDateHeaders.self)
        HTTP.Body.form(ChargebeeContracts4.Quotes.Request.ExtendExpiryDate.self)
    }
}

extension ChargebeeContracts4.Quotes.EditUpdateSubscriptionQuoteForItems: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/quotes"
        \.quoteId
        "edit_update_subscription_quote_for_items"
        HTTP.Header.record(ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItemsHeaders.self)
        HTTP.Body.form(ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.self)
    }
}

extension ChargebeeContracts4.Quotes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/quotes"
        HTTP.Query.form(ChargebeeContracts4.Quotes.Request.ListQuery.self)
        HTTP.Header.record(ChargebeeContracts4.Quotes.Request.ListHeaders.self)
    }
}

extension ChargebeeContracts4.Quotes.Convert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/quotes"
        \.quoteId
        "convert"
        HTTP.Header.record(ChargebeeContracts4.Quotes.Request.ConvertHeaders.self)
        HTTP.Body.form(ChargebeeContracts4.Quotes.Request.Convert.self)
    }
}

extension ChargebeeContracts4.Quotes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/quotes"
        \.quoteId
        "delete"
        HTTP.Header.record(ChargebeeContracts4.Quotes.Request.DeleteHeaders.self)
        HTTP.Body.form(ChargebeeContracts4.Quotes.Request.Delete.self)
    }
}

extension ChargebeeContracts4.Quotes.EditCreateSubscriptionQuoteForItems: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/quotes"
        \.quoteId
        "edit_create_subscription_quote_for_items"
        HTTP.Header.record(ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItemsHeaders.self)
        HTTP.Body.form(ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.self)
    }
}

extension ChargebeeContracts4.Quotes.EditForChargeItemsAndCharges: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/quotes"
        \.quoteId
        "edit_for_charge_items_and_charges"
        HTTP.Header.record(ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndChargesHeaders.self)
        HTTP.Body.form(ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges.self)
    }
}

extension ChargebeeContracts4.Quotes.Pdf: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/quotes"
        \.quoteId
        "pdf"
        HTTP.Header.record(ChargebeeContracts4.Quotes.Request.PdfHeaders.self)
        HTTP.Body.form(ChargebeeContracts4.Quotes.Request.Pdf.self)
    }
}

extension ChargebeeContracts4.Quotes {
    public enum Request {}
}

extension ChargebeeContracts4.Quotes.Request {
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

extension ChargebeeContracts4.Quotes.Request {
    public struct UpdateStatusHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts4.Quotes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateStatus: Hashable, Sendable, Form.Coded {
        public var status: ChargebeeContracts4.Quotes.Request.UpdateStatus.Status
        public var comment: String?

        public init(status: ChargebeeContracts4.Quotes.Request.UpdateStatus.Status, comment: String? = nil) {
            self.status = status
            self.comment = comment
        }
    }
}

extension ChargebeeContracts4.Quotes.Request {
    public struct ExtendExpiryDateHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts4.Quotes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ExtendExpiryDate: Hashable, Sendable, Form.Coded {
        public var validTill: Int64

        public init(validTill: Int64) {
            self.validTill = validTill
        }
    }
}

extension ChargebeeContracts4.Quotes.Request {
    public struct EditUpdateSubscriptionQuoteForItemsHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts4.Quotes.Request {
    @Form(keys: .snake)
    public struct EditUpdateSubscriptionQuoteForItems: Hashable, Sendable, Form.Coded {
        public var notes: String?
        public var expiresAt: Int64?
        public var mandatoryItemsToRemove: [String]?
        public var replaceItemsList: Bool?
        public var billingCycles: Int32?
        public var termsToCharge: Int32?
        public var reactivateFrom: Int64?
        public var billingAlignmentMode: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.BillingAlignmentMode?
        public var couponIds: [String]?
        public var replaceCouponList: Bool?
        public var changeOption: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.ChangeOption?
        public var changesScheduledAt: Int64?
        public var forceTermReset: Bool?
        public var reactivate: Bool?
        public var netTermDays: Int32?
        public var subscription: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.Subscription?
        public var billingAddress: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.BillingAddress?
        public var shippingAddress: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.ShippingAddress?
        public var customer: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.Customer?
        public var contractTerm: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.ContractTerm?
        public var subscriptionItems: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.SubscriptionItems?
        public var discounts: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.Discounts?
        public var itemTiers: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.ItemTiers?
        public var coupons: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.Coupons?
        public var entitlementOverrides: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.EntitlementOverrides?
        @Remaining
        public var additional: [String: String]

        @inline(never)
        public init(
            notes: String? = nil,
            expiresAt: Int64? = nil,
            mandatoryItemsToRemove: [String]? = nil,
            replaceItemsList: Bool? = nil,
            billingCycles: Int32? = nil,
            termsToCharge: Int32? = nil,
            reactivateFrom: Int64? = nil,
            billingAlignmentMode: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.BillingAlignmentMode? = nil,
            couponIds: [String]? = nil,
            replaceCouponList: Bool? = nil,
            changeOption: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.ChangeOption? = nil,
            changesScheduledAt: Int64? = nil,
            forceTermReset: Bool? = nil,
            reactivate: Bool? = nil,
            netTermDays: Int32? = nil,
            subscription: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.Subscription? = nil,
            billingAddress: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.BillingAddress? = nil,
            shippingAddress: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.ShippingAddress? = nil,
            customer: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.Customer? = nil,
            contractTerm: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.ContractTerm? = nil,
            subscriptionItems: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.SubscriptionItems? = nil,
            discounts: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.Discounts? = nil,
            itemTiers: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.ItemTiers? = nil,
            coupons: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.Coupons? = nil,
            entitlementOverrides: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.EntitlementOverrides? = nil,
            additional: [String: String] = [:]
        ) {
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

extension ChargebeeContracts4.Quotes.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var offset: String?
        public var includeDeleted: Bool?
        public var id: ChargebeeContracts4.Quotes.Request.ListQuery.Id?
        public var customerId: ChargebeeContracts4.Quotes.Request.ListQuery.CustomerId?
        public var subscriptionId: ChargebeeContracts4.Quotes.Request.ListQuery.SubscriptionId?
        public var status: ChargebeeContracts4.Quotes.Request.ListQuery.Status?
        public var date: ChargebeeContracts4.Quotes.Request.ListQuery.Date?
        public var updatedAt: ChargebeeContracts4.Quotes.Request.ListQuery.UpdatedAt?
        public var sortBy: ChargebeeContracts4.Quotes.Request.ListQuery.SortBy?

        public init(
            limit: Int32? = nil,
            offset: String? = nil,
            includeDeleted: Bool? = nil,
            id: ChargebeeContracts4.Quotes.Request.ListQuery.Id? = nil,
            customerId: ChargebeeContracts4.Quotes.Request.ListQuery.CustomerId? = nil,
            subscriptionId: ChargebeeContracts4.Quotes.Request.ListQuery.SubscriptionId? = nil,
            status: ChargebeeContracts4.Quotes.Request.ListQuery.Status? = nil,
            date: ChargebeeContracts4.Quotes.Request.ListQuery.Date? = nil,
            updatedAt: ChargebeeContracts4.Quotes.Request.ListQuery.UpdatedAt? = nil,
            sortBy: ChargebeeContracts4.Quotes.Request.ListQuery.SortBy? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.includeDeleted = includeDeleted
            self.id = id
            self.customerId = customerId
            self.subscriptionId = subscriptionId
            self.status = status
            self.date = date
            self.updatedAt = updatedAt
            self.sortBy = sortBy
        }
    }
}

extension ChargebeeContracts4.Quotes.Request {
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

extension ChargebeeContracts4.Quotes.Request {
    public struct ConvertHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts4.Quotes.Request {
    @Form(keys: .snake)
    public struct Convert: Hashable, Sendable, Form.Coded {
        public var invoiceDate: Int64?
        public var invoiceImmediately: Bool?
        public var createPendingInvoices: Bool?
        public var firstInvoicePending: Bool?
        public var subscription: ChargebeeContracts4.Quotes.Request.Convert.Subscription?

        public init(
            invoiceDate: Int64? = nil,
            invoiceImmediately: Bool? = nil,
            createPendingInvoices: Bool? = nil,
            firstInvoicePending: Bool? = nil,
            subscription: ChargebeeContracts4.Quotes.Request.Convert.Subscription? = nil
        ) {
            self.invoiceDate = invoiceDate
            self.invoiceImmediately = invoiceImmediately
            self.createPendingInvoices = createPendingInvoices
            self.firstInvoicePending = firstInvoicePending
            self.subscription = subscription
        }
    }
}

extension ChargebeeContracts4.Quotes.Request {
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

extension ChargebeeContracts4.Quotes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Delete: Hashable, Sendable, Form.Coded {
        public var comment: String?

        public init(comment: String? = nil) {
            self.comment = comment
        }
    }
}

extension ChargebeeContracts4.Quotes.Request {
    public struct EditCreateSubscriptionQuoteForItemsHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts4.Quotes.Request {
    @Form(keys: .snake)
    public struct EditCreateSubscriptionQuoteForItems: Hashable, Sendable, Form.Coded {
        public var notes: String?
        public var expiresAt: Int64?
        public var billingCycles: Int32?
        public var mandatoryItemsToRemove: [String]?
        public var termsToCharge: Int32?
        public var billingAlignmentMode: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.BillingAlignmentMode?
        public var couponIds: [String]?
        public var billingStartOption: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.BillingStartOption?
        public var netTermDays: Int32?
        public var subscription: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.Subscription?
        public var shippingAddress: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.ShippingAddress?
        public var contractTerm: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.ContractTerm?
        public var billingAddress: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.BillingAddress?
        public var subscriptionItems: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.SubscriptionItems?
        public var discounts: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.Discounts?
        public var itemTiers: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.ItemTiers?
        public var coupons: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.Coupons?
        public var entitlementOverrides: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.EntitlementOverrides?
        @Remaining
        public var additional: [String: String]

        @inline(never)
        public init(
            notes: String? = nil,
            expiresAt: Int64? = nil,
            billingCycles: Int32? = nil,
            mandatoryItemsToRemove: [String]? = nil,
            termsToCharge: Int32? = nil,
            billingAlignmentMode: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.BillingAlignmentMode? = nil,
            couponIds: [String]? = nil,
            billingStartOption: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.BillingStartOption? = nil,
            netTermDays: Int32? = nil,
            subscription: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.Subscription? = nil,
            shippingAddress: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.ShippingAddress? = nil,
            contractTerm: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.ContractTerm? = nil,
            billingAddress: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.BillingAddress? = nil,
            subscriptionItems: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.SubscriptionItems? = nil,
            discounts: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.Discounts? = nil,
            itemTiers: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.ItemTiers? = nil,
            coupons: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.Coupons? = nil,
            entitlementOverrides: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.EntitlementOverrides? = nil,
            additional: [String: String] = [:]
        ) {
            self.notes = notes
            self.expiresAt = expiresAt
            self.billingCycles = billingCycles
            self.mandatoryItemsToRemove = mandatoryItemsToRemove
            self.termsToCharge = termsToCharge
            self.billingAlignmentMode = billingAlignmentMode
            self.couponIds = couponIds
            self.billingStartOption = billingStartOption
            self.netTermDays = netTermDays
            self.subscription = subscription
            self.shippingAddress = shippingAddress
            self.contractTerm = contractTerm
            self.billingAddress = billingAddress
            self.subscriptionItems = subscriptionItems
            self.discounts = discounts
            self.itemTiers = itemTiers
            self.coupons = coupons
            self.entitlementOverrides = entitlementOverrides
            self.additional = additional
        }
    }
}

extension ChargebeeContracts4.Quotes.Request {
    public struct EditForChargeItemsAndChargesHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts4.Quotes.Request {
    @Form(keys: .snake)
    public struct EditForChargeItemsAndCharges: Hashable, Sendable, Form.Coded {
        public var poNumber: String?
        public var notes: String?
        public var expiresAt: Int64?
        public var currencyCode: String?
        public var coupon: String?
        public var couponIds: [String]?
        public var netTermDays: Int32?
        public var billingAddress: ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges.BillingAddress?
        public var shippingAddress: ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges.ShippingAddress?
        public var itemPrices: ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges.ItemPrices?
        public var itemTiers: ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges.ItemTiers?
        public var charges: ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges.Charges?
        public var discounts: ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges.Discounts?
        public var taxProvidersFields: ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges.TaxProvidersFields?

        @inline(never)
        public init(
            poNumber: String? = nil,
            notes: String? = nil,
            expiresAt: Int64? = nil,
            currencyCode: String? = nil,
            coupon: String? = nil,
            couponIds: [String]? = nil,
            netTermDays: Int32? = nil,
            billingAddress: ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges.BillingAddress? = nil,
            shippingAddress: ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges.ShippingAddress? = nil,
            itemPrices: ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges.ItemPrices? = nil,
            itemTiers: ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges.ItemTiers? = nil,
            charges: ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges.Charges? = nil,
            discounts: ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges.Discounts? = nil,
            taxProvidersFields: ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges.TaxProvidersFields? = nil
        ) {
            self.poNumber = poNumber
            self.notes = notes
            self.expiresAt = expiresAt
            self.currencyCode = currencyCode
            self.coupon = coupon
            self.couponIds = couponIds
            self.netTermDays = netTermDays
            self.billingAddress = billingAddress
            self.shippingAddress = shippingAddress
            self.itemPrices = itemPrices
            self.itemTiers = itemTiers
            self.charges = charges
            self.discounts = discounts
            self.taxProvidersFields = taxProvidersFields
        }
    }
}

extension ChargebeeContracts4.Quotes.Request {
    public struct PdfHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts4.Quotes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Pdf: Hashable, Sendable, Form.Coded {
        public var consolidatedView: Bool?
        public var dispositionType: ChargebeeContracts4.Quotes.Request.Pdf.DispositionType?

        public init(consolidatedView: Bool? = nil, dispositionType: ChargebeeContracts4.Quotes.Request.Pdf.DispositionType? = nil) {
            self.consolidatedView = consolidatedView
            self.dispositionType = dispositionType
        }
    }
}

extension ChargebeeContracts4.Quotes {
    public enum Reply {}
}

extension ChargebeeContracts4.Quotes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var quote: Chargebee.Quote
        public var quotedSubscription: Chargebee.QuotedSubscription?
        public var quotedCharge: Chargebee.QuotedCharge?
        public var quotedRamp: Chargebee.QuotedRamp?

        @inline(never)
        public init(quote: Chargebee.Quote, quotedSubscription: Chargebee.QuotedSubscription? = nil, quotedCharge: Chargebee.QuotedCharge? = nil, quotedRamp: Chargebee.QuotedRamp? = nil) {
            self.quote = quote
            self.quotedSubscription = quotedSubscription
            self.quotedCharge = quotedCharge
            self.quotedRamp = quotedRamp
        }
    }
}

extension ChargebeeContracts4.Quotes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateStatus: Hashable, Sendable, JSON.Coded {
        public var quote: Chargebee.Quote
        public var quotedSubscription: Chargebee.QuotedSubscription?
        public var quotedCharge: Chargebee.QuotedCharge?
        public var quotedRamp: Chargebee.QuotedRamp?

        @inline(never)
        public init(quote: Chargebee.Quote, quotedSubscription: Chargebee.QuotedSubscription? = nil, quotedCharge: Chargebee.QuotedCharge? = nil, quotedRamp: Chargebee.QuotedRamp? = nil) {
            self.quote = quote
            self.quotedSubscription = quotedSubscription
            self.quotedCharge = quotedCharge
            self.quotedRamp = quotedRamp
        }
    }
}

extension ChargebeeContracts4.Quotes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExtendExpiryDate: Hashable, Sendable, JSON.Coded {
        public var quote: Chargebee.Quote
        public var quotedSubscription: Chargebee.QuotedSubscription?
        public var quotedCharge: Chargebee.QuotedCharge?
        public var quotedRamp: Chargebee.QuotedRamp?

        @inline(never)
        public init(quote: Chargebee.Quote, quotedSubscription: Chargebee.QuotedSubscription? = nil, quotedCharge: Chargebee.QuotedCharge? = nil, quotedRamp: Chargebee.QuotedRamp? = nil) {
            self.quote = quote
            self.quotedSubscription = quotedSubscription
            self.quotedCharge = quotedCharge
            self.quotedRamp = quotedRamp
        }
    }
}

extension ChargebeeContracts4.Quotes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EditUpdateSubscriptionQuoteForItems: Hashable, Sendable, JSON.Coded {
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

extension ChargebeeContracts4.Quotes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts4.Quotes.Reply.List.ListValue]
        public var nextOffset: String?

        public init(list: [ChargebeeContracts4.Quotes.Reply.List.ListValue], nextOffset: String? = nil) {
            self.list = list
            self.nextOffset = nextOffset
        }
    }
}

extension ChargebeeContracts4.Quotes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Convert: Hashable, Sendable, JSON.Coded {
        public var quote: Chargebee.Quote
        public var customer: Chargebee.Customer
        public var quotedSubscription: Chargebee.QuotedSubscription?
        public var quotedCharge: Chargebee.QuotedCharge?
        public var quotedRamp: Chargebee.QuotedRamp?
        public var subscription: Chargebee.Subscription?
        public var invoice: Chargebee.Invoice?
        public var creditNote: Chargebee.CreditNote?
        public var unbilledCharges: [Chargebee.UnbilledCharge]?

        @inline(never)
        public init(
            quote: Chargebee.Quote,
            customer: Chargebee.Customer,
            quotedSubscription: Chargebee.QuotedSubscription? = nil,
            quotedCharge: Chargebee.QuotedCharge? = nil,
            quotedRamp: Chargebee.QuotedRamp? = nil,
            subscription: Chargebee.Subscription? = nil,
            invoice: Chargebee.Invoice? = nil,
            creditNote: Chargebee.CreditNote? = nil,
            unbilledCharges: [Chargebee.UnbilledCharge]? = nil
        ) {
            self.quote = quote
            self.customer = customer
            self.quotedSubscription = quotedSubscription
            self.quotedCharge = quotedCharge
            self.quotedRamp = quotedRamp
            self.subscription = subscription
            self.invoice = invoice
            self.creditNote = creditNote
            self.unbilledCharges = unbilledCharges
        }
    }
}

extension ChargebeeContracts4.Quotes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var quote: Chargebee.Quote
        public var quotedSubscription: Chargebee.QuotedSubscription?
        public var quotedCharge: Chargebee.QuotedCharge?
        public var quotedRamp: Chargebee.QuotedRamp?

        @inline(never)
        public init(quote: Chargebee.Quote, quotedSubscription: Chargebee.QuotedSubscription? = nil, quotedCharge: Chargebee.QuotedCharge? = nil, quotedRamp: Chargebee.QuotedRamp? = nil) {
            self.quote = quote
            self.quotedSubscription = quotedSubscription
            self.quotedCharge = quotedCharge
            self.quotedRamp = quotedRamp
        }
    }
}

extension ChargebeeContracts4.Quotes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EditCreateSubscriptionQuoteForItems: Hashable, Sendable, JSON.Coded {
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

extension ChargebeeContracts4.Quotes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EditForChargeItemsAndCharges: Hashable, Sendable, JSON.Coded {
        public var quote: Chargebee.Quote
        public var quotedCharge: Chargebee.QuotedCharge?

        @inline(never)
        public init(quote: Chargebee.Quote, quotedCharge: Chargebee.QuotedCharge? = nil) {
            self.quote = quote
            self.quotedCharge = quotedCharge
        }
    }
}

extension ChargebeeContracts4.Quotes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pdf: Hashable, Sendable, JSON.Coded {
        public var download: Chargebee.Download

        public init(download: Chargebee.Download) {
            self.download = download
        }
    }
}

extension ChargebeeContracts4.Quotes.Request.GetHeaders {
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

extension ChargebeeContracts4.Quotes.Request.GetHeaders {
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

extension ChargebeeContracts4.Quotes.Request.UpdateStatusHeaders {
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

extension ChargebeeContracts4.Quotes.Request.UpdateStatusHeaders {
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

extension ChargebeeContracts4.Quotes.Request.UpdateStatus.Status {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.Request.UpdateStatus {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accepted
        case declined
        case proposed
        case voided
        case closed
    }
}

extension ChargebeeContracts4.Quotes.Request.ExtendExpiryDateHeaders {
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

extension ChargebeeContracts4.Quotes.Request.ExtendExpiryDateHeaders {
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

extension ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItemsHeaders {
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

extension ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItemsHeaders {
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

extension ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.BillingAlignmentMode {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.ChangeOption {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.Subscription.AutoCollection {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.Subscription.OfflinePaymentMethod {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.Subscription {
    public enum AutoCollection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case on
        case off
    }
}

extension ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.Subscription {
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

extension ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.BillingAddress.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.BillingAddress {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.ShippingAddress.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.ShippingAddress {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.ContractTerm.ActionAtTermEnd {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.ContractTerm {
    public enum ActionAtTermEnd: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case renew
        case evergreen
        case cancel
        case renewOnce = "renew_once"
    }
}

extension ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.SubscriptionItems.ChargeOnEvent {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.SubscriptionItems.ChargeOnOption {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.SubscriptionItems {
    public enum ChargeOnEvent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case subscriptionCreation = "subscription_creation"
        case subscriptionTrialStart = "subscription_trial_start"
        case planActivation = "plan_activation"
        case subscriptionActivation = "subscription_activation"
        case contractTermination = "contract_termination"
    }
}

extension ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.SubscriptionItems {
    public enum ChargeOnOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case immediately
        case onEvent = "on_event"
    }
}

extension ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.Discounts.ApplyOn {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.Discounts.DurationType {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.Discounts.PeriodUnit {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.Discounts.OperationType {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.Discounts {
    public enum ApplyOn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoiceAmount = "invoice_amount"
        case specificItemPrice = "specific_item_price"
    }
}

extension ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.Discounts {
    public enum DurationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case oneTime = "one_time"
        case forever
        case limitedPeriod = "limited_period"
    }
}

extension ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.Discounts {
    public enum PeriodUnit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
        case year
    }
}

extension ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.Discounts {
    public enum OperationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case add
        case remove
    }
}

extension ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.ItemTiers.PricingType {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.ItemTiers {
    public enum PricingType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case perUnit = "per_unit"
        case flatFee = "flat_fee"
        case package
    }
}

extension ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.EntitlementOverrides.EntityType {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.EntitlementOverrides {
    public enum EntityType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case planPrice = "plan_price"
        case addonPrice = "addon_price"
        case chargePrice = "charge_price"
    }
}

extension ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems {
    public enum BillingAlignmentMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case immediate
        case delayed
    }
}

extension ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems {
    public enum ChangeOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case immediately
        case specificDate = "specific_date"
    }
}

extension ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems {
    @Form(keys: .snake)
    public struct Subscription: Hashable, Sendable, Form.Coded {
        public var startDate: Int64?
        public var trialEnd: Int64?
        public var autoCollection: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.Subscription.AutoCollection?
        public var offlinePaymentMethod: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.Subscription.OfflinePaymentMethod?
        public var contractTermBillingCycleOnRenewal: Int32?
        @Remaining
        public var additional: [String: String]

        public init(
            startDate: Int64? = nil,
            trialEnd: Int64? = nil,
            autoCollection: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.Subscription.AutoCollection? = nil,
            offlinePaymentMethod: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.Subscription.OfflinePaymentMethod? = nil,
            contractTermBillingCycleOnRenewal: Int32? = nil,
            additional: [String: String] = [:]
        ) {
            self.startDate = startDate
            self.trialEnd = trialEnd
            self.autoCollection = autoCollection
            self.offlinePaymentMethod = offlinePaymentMethod
            self.contractTermBillingCycleOnRenewal = contractTermBillingCycleOnRenewal
            self.additional = additional
        }
    }
}

extension ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems {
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
        public var validationStatus: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.BillingAddress.ValidationStatus?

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
            validationStatus: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.BillingAddress.ValidationStatus? = nil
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

extension ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems {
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
        public var validationStatus: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.ShippingAddress.ValidationStatus?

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
            validationStatus: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.ShippingAddress.ValidationStatus? = nil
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

extension ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems {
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

extension ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems {
    @Form(keys: .snake)
    public struct ContractTerm: Hashable, Sendable, Form.Coded {
        public var actionAtTermEnd: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.ContractTerm.ActionAtTermEnd?
        public var cancellationCutoffPeriod: Int32?

        public init(actionAtTermEnd: ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.ContractTerm.ActionAtTermEnd? = nil, cancellationCutoffPeriod: Int32? = nil) {
            self.actionAtTermEnd = actionAtTermEnd
            self.cancellationCutoffPeriod = cancellationCutoffPeriod
        }
    }
}

extension ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems {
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
        public var chargeOnEvent: [ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.SubscriptionItems.ChargeOnEvent]?
        public var chargeOnce: [Bool]?
        public var chargeOnOption: [ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.SubscriptionItems.ChargeOnOption]?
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
            chargeOnEvent: [ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.SubscriptionItems.ChargeOnEvent]? = nil,
            chargeOnce: [Bool]? = nil,
            chargeOnOption: [ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.SubscriptionItems.ChargeOnOption]? = nil,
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

extension ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var durationType: [ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.Discounts.DurationType]
        public var operationType: [ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.Discounts.OperationType]
        public var applyOn: [ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.Discounts.ApplyOn]?
        public var percentage: [Double]?
        public var amount: [Int64]?
        public var period: [Int32]?
        public var periodUnit: [ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.Discounts.PeriodUnit]?
        public var includedInMrr: [Bool]?
        public var itemPriceId: [String]?
        public var quantity: [Int32]?
        public var id: [String]?
        public var startDate: [Int64]?
        public var endDate: [Int64]?

        public init(
            durationType: [ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.Discounts.DurationType],
            operationType: [ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.Discounts.OperationType],
            applyOn: [ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.Discounts.ApplyOn]? = nil,
            percentage: [Double]? = nil,
            amount: [Int64]? = nil,
            period: [Int32]? = nil,
            periodUnit: [ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.Discounts.PeriodUnit]? = nil,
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

extension ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems {
    @Form(keys: .snake)
    public struct ItemTiers: Hashable, Sendable, Form.Coded {
        public var itemPriceId: [String]?
        public var startingUnit: [Int32]?
        public var endingUnit: [Int32]?
        public var price: [Int64]?
        public var startingUnitInDecimal: [String]?
        public var endingUnitInDecimal: [String]?
        public var priceInDecimal: [String]?
        public var pricingType: [ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.ItemTiers.PricingType]?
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
            pricingType: [ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.ItemTiers.PricingType]? = nil,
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

extension ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems {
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

extension ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems {
    @Form(keys: .snake)
    public struct EntitlementOverrides: Hashable, Sendable, Form.Coded {
        public var featureId: [String]?
        public var entityId: [String]?
        public var entityType: [ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.EntitlementOverrides.EntityType]?
        public var value: [String]?
        public var isEnabled: [Bool]?
        public var startDate: [Int64]?
        public var endDate: [Int64]?

        public init(
            featureId: [String]? = nil,
            entityId: [String]? = nil,
            entityType: [ChargebeeContracts4.Quotes.Request.EditUpdateSubscriptionQuoteForItems.EntitlementOverrides.EntityType]? = nil,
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

extension ChargebeeContracts4.Quotes.Request.ListQuery.SubscriptionId.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.Request.ListQuery.SubscriptionId {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts4.Quotes.Request.ListQuery.Status.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.Request.ListQuery.Status.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.Request.ListQuery.Status.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.Request.ListQuery.Status.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.Request.ListQuery.Status {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case open
        case accepted
        case declined
        case invoiced
        case closed
        case pendingApproval = "pending_approval"
        case approvalRejected = "approval_rejected"
        case proposed
        case voided
        case expired
    }
}

extension ChargebeeContracts4.Quotes.Request.ListQuery.Status {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case open
        case accepted
        case declined
        case invoiced
        case closed
        case pendingApproval = "pending_approval"
        case approvalRejected = "approval_rejected"
        case proposed
        case voided
        case expired
    }
}

extension ChargebeeContracts4.Quotes.Request.ListQuery.Status {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case open
        case accepted
        case declined
        case invoiced
        case closed
        case pendingApproval = "pending_approval"
        case approvalRejected = "approval_rejected"
        case proposed
        case voided
        case expired
    }
}

extension ChargebeeContracts4.Quotes.Request.ListQuery.Status {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case open
        case accepted
        case declined
        case invoiced
        case closed
        case pendingApproval = "pending_approval"
        case approvalRejected = "approval_rejected"
        case proposed
        case voided
        case expired
    }
}

extension ChargebeeContracts4.Quotes.Request.ListQuery {
    @Form(keys: .snake)
    public struct Id: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var `in`: String?
        public var notIn: String?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil, in: String? = nil, notIn: String? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts4.Quotes.Request.ListQuery {
    @Form(keys: .snake)
    public struct CustomerId: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var `in`: String?
        public var notIn: String?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil, in: String? = nil, notIn: String? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts4.Quotes.Request.ListQuery {
    @Form(keys: .snake)
    public struct SubscriptionId: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var isPresent: ChargebeeContracts4.Quotes.Request.ListQuery.SubscriptionId.IsPresent?
        public var `in`: String?
        public var notIn: String?

        public init(
            is: String? = nil,
            isNot: String? = nil,
            startsWith: String? = nil,
            isPresent: ChargebeeContracts4.Quotes.Request.ListQuery.SubscriptionId.IsPresent? = nil,
            in: String? = nil,
            notIn: String? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
            self.isPresent = isPresent
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts4.Quotes.Request.ListQuery {
    @Form(keys: .snake)
    public struct Status: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts4.Quotes.Request.ListQuery.Status.Is?
        public var isNot: ChargebeeContracts4.Quotes.Request.ListQuery.Status.IsNot?
        public var `in`: ChargebeeContracts4.Quotes.Request.ListQuery.Status.In?
        public var notIn: ChargebeeContracts4.Quotes.Request.ListQuery.Status.NotIn?

        public init(
            is: ChargebeeContracts4.Quotes.Request.ListQuery.Status.Is? = nil,
            isNot: ChargebeeContracts4.Quotes.Request.ListQuery.Status.IsNot? = nil,
            in: ChargebeeContracts4.Quotes.Request.ListQuery.Status.In? = nil,
            notIn: ChargebeeContracts4.Quotes.Request.ListQuery.Status.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts4.Quotes.Request.ListQuery {
    @Form(keys: .snake)
    public struct Date: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var before: String?
        public var on: String?
        public var between: String?

        public init(after: String? = nil, before: String? = nil, on: String? = nil, between: String? = nil) {
            self.after = after
            self.before = before
            self.on = on
            self.between = between
        }
    }
}

extension ChargebeeContracts4.Quotes.Request.ListQuery {
    @Form(keys: .snake)
    public struct UpdatedAt: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var before: String?
        public var on: String?
        public var between: String?

        public init(after: String? = nil, before: String? = nil, on: String? = nil, between: String? = nil) {
            self.after = after
            self.before = before
            self.on = on
            self.between = between
        }
    }
}

extension ChargebeeContracts4.Quotes.Request.ListQuery {
    @Form(keys: .snake)
    public struct SortBy: Hashable, Sendable, Form.Coded {
        public var asc: String?
        public var desc: String?
        @Remaining
        public var additional: [String: String]

        public init(asc: String? = nil, desc: String? = nil, additional: [String: String] = [:]) {
            self.asc = asc
            self.desc = desc
            self.additional = additional
        }
    }
}

extension ChargebeeContracts4.Quotes.Request.ListHeaders {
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

extension ChargebeeContracts4.Quotes.Request.ListHeaders {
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

extension ChargebeeContracts4.Quotes.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListValue: Hashable, Sendable, JSON.Coded {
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

extension ChargebeeContracts4.Quotes.Request.ConvertHeaders {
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

extension ChargebeeContracts4.Quotes.Request.ConvertHeaders {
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

extension ChargebeeContracts4.Quotes.Request.Convert.Subscription.AutoCollection {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.Request.Convert.Subscription {
    public enum AutoCollection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case on
        case off
    }
}

extension ChargebeeContracts4.Quotes.Request.Convert {
    @Form(keys: .snake)
    public struct Subscription: Hashable, Sendable, Form.Coded {
        public var id: String?
        public var autoCollection: ChargebeeContracts4.Quotes.Request.Convert.Subscription.AutoCollection?
        public var poNumber: String?
        public var autoCloseInvoices: Bool?

        public init(id: String? = nil, autoCollection: ChargebeeContracts4.Quotes.Request.Convert.Subscription.AutoCollection? = nil, poNumber: String? = nil, autoCloseInvoices: Bool? = nil) {
            self.id = id
            self.autoCollection = autoCollection
            self.poNumber = poNumber
            self.autoCloseInvoices = autoCloseInvoices
        }
    }
}

extension ChargebeeContracts4.Quotes.Request.DeleteHeaders {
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

extension ChargebeeContracts4.Quotes.Request.DeleteHeaders {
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

extension ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItemsHeaders {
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

extension ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItemsHeaders {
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

extension ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.BillingAlignmentMode {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.BillingStartOption {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.Subscription.OfflinePaymentMethod {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.Subscription.FreePeriodUnit {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.Subscription {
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

extension ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.Subscription {
    public enum FreePeriodUnit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
        case year
    }
}

extension ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.ShippingAddress.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.ShippingAddress {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.ContractTerm.ActionAtTermEnd {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.ContractTerm {
    public enum ActionAtTermEnd: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case renew
        case evergreen
        case cancel
    }
}

extension ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.BillingAddress.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.BillingAddress {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.SubscriptionItems.ChargeOnEvent {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.SubscriptionItems.ChargeOnOption {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.SubscriptionItems {
    public enum ChargeOnEvent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case subscriptionCreation = "subscription_creation"
        case subscriptionTrialStart = "subscription_trial_start"
        case planActivation = "plan_activation"
        case subscriptionActivation = "subscription_activation"
        case contractTermination = "contract_termination"
    }
}

extension ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.SubscriptionItems {
    public enum ChargeOnOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case immediately
        case onEvent = "on_event"
    }
}

extension ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.Discounts.ApplyOn {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.Discounts.DurationType {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.Discounts.PeriodUnit {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.Discounts {
    public enum ApplyOn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoiceAmount = "invoice_amount"
        case specificItemPrice = "specific_item_price"
    }
}

extension ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.Discounts {
    public enum DurationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case oneTime = "one_time"
        case forever
        case limitedPeriod = "limited_period"
    }
}

extension ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.Discounts {
    public enum PeriodUnit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
        case year
    }
}

extension ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.ItemTiers.PricingType {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.ItemTiers {
    public enum PricingType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case perUnit = "per_unit"
        case flatFee = "flat_fee"
        case package
    }
}

extension ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.EntitlementOverrides.EntityType {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.EntitlementOverrides {
    public enum EntityType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case planPrice = "plan_price"
        case addonPrice = "addon_price"
        case chargePrice = "charge_price"
    }
}

extension ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems {
    public enum BillingAlignmentMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case immediate
        case delayed
    }
}

extension ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems {
    public enum BillingStartOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case immediately
        case onSpecificDate = "on_specific_date"
    }
}

extension ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems {
    @Form(keys: .snake)
    public struct Subscription: Hashable, Sendable, Form.Coded {
        public var id: String?
        public var poNumber: String?
        public var trialEnd: Int64?
        public var startDate: Int64?
        public var offlinePaymentMethod: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.Subscription.OfflinePaymentMethod?
        public var contractTermBillingCycleOnRenewal: Int32?
        public var freePeriod: Int32?
        public var freePeriodUnit: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.Subscription.FreePeriodUnit?
        @Remaining
        public var additional: [String: String]

        public init(
            id: String? = nil,
            poNumber: String? = nil,
            trialEnd: Int64? = nil,
            startDate: Int64? = nil,
            offlinePaymentMethod: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.Subscription.OfflinePaymentMethod? = nil,
            contractTermBillingCycleOnRenewal: Int32? = nil,
            freePeriod: Int32? = nil,
            freePeriodUnit: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.Subscription.FreePeriodUnit? = nil,
            additional: [String: String] = [:]
        ) {
            self.id = id
            self.poNumber = poNumber
            self.trialEnd = trialEnd
            self.startDate = startDate
            self.offlinePaymentMethod = offlinePaymentMethod
            self.contractTermBillingCycleOnRenewal = contractTermBillingCycleOnRenewal
            self.freePeriod = freePeriod
            self.freePeriodUnit = freePeriodUnit
            self.additional = additional
        }
    }
}

extension ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems {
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
        public var validationStatus: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.ShippingAddress.ValidationStatus?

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
            validationStatus: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.ShippingAddress.ValidationStatus? = nil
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

extension ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems {
    @Form(keys: .snake)
    public struct ContractTerm: Hashable, Sendable, Form.Coded {
        public var actionAtTermEnd: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.ContractTerm.ActionAtTermEnd?
        public var cancellationCutoffPeriod: Int32?

        public init(actionAtTermEnd: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.ContractTerm.ActionAtTermEnd? = nil, cancellationCutoffPeriod: Int32? = nil) {
            self.actionAtTermEnd = actionAtTermEnd
            self.cancellationCutoffPeriod = cancellationCutoffPeriod
        }
    }
}

extension ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems {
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
        public var validationStatus: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.BillingAddress.ValidationStatus?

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
            validationStatus: ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.BillingAddress.ValidationStatus? = nil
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

extension ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems {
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
        public var chargeOnEvent: [ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.SubscriptionItems.ChargeOnEvent]?
        public var chargeOnce: [Bool]?
        public var chargeOnOption: [ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.SubscriptionItems.ChargeOnOption]?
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
            chargeOnEvent: [ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.SubscriptionItems.ChargeOnEvent]? = nil,
            chargeOnce: [Bool]? = nil,
            chargeOnOption: [ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.SubscriptionItems.ChargeOnOption]? = nil,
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

extension ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var durationType: [ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.Discounts.DurationType]
        public var applyOn: [ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.Discounts.ApplyOn]?
        public var percentage: [Double]?
        public var amount: [Int64]?
        public var period: [Int32]?
        public var periodUnit: [ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.Discounts.PeriodUnit]?
        public var includedInMrr: [Bool]?
        public var itemPriceId: [String]?
        public var quantity: [Int32]?
        public var startDate: [Int64]?
        public var endDate: [Int64]?

        public init(
            durationType: [ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.Discounts.DurationType],
            applyOn: [ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.Discounts.ApplyOn]? = nil,
            percentage: [Double]? = nil,
            amount: [Int64]? = nil,
            period: [Int32]? = nil,
            periodUnit: [ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.Discounts.PeriodUnit]? = nil,
            includedInMrr: [Bool]? = nil,
            itemPriceId: [String]? = nil,
            quantity: [Int32]? = nil,
            startDate: [Int64]? = nil,
            endDate: [Int64]? = nil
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
            self.startDate = startDate
            self.endDate = endDate
        }
    }
}

extension ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems {
    @Form(keys: .snake)
    public struct ItemTiers: Hashable, Sendable, Form.Coded {
        public var itemPriceId: [String]?
        public var startingUnit: [Int32]?
        public var endingUnit: [Int32]?
        public var price: [Int64]?
        public var startingUnitInDecimal: [String]?
        public var endingUnitInDecimal: [String]?
        public var priceInDecimal: [String]?
        public var pricingType: [ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.ItemTiers.PricingType]?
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
            pricingType: [ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.ItemTiers.PricingType]? = nil,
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

extension ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems {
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

extension ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems {
    @Form(keys: .snake)
    public struct EntitlementOverrides: Hashable, Sendable, Form.Coded {
        public var featureId: [String]?
        public var entityId: [String]?
        public var entityType: [ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.EntitlementOverrides.EntityType]?
        public var value: [String]?
        public var isEnabled: [Bool]?
        public var startDate: [Int64]?
        public var endDate: [Int64]?

        public init(
            featureId: [String]? = nil,
            entityId: [String]? = nil,
            entityType: [ChargebeeContracts4.Quotes.Request.EditCreateSubscriptionQuoteForItems.EntitlementOverrides.EntityType]? = nil,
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

extension ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndChargesHeaders {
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

extension ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndChargesHeaders {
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

extension ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges.BillingAddress.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges.BillingAddress {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges.ShippingAddress.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges.ShippingAddress {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges.ItemTiers.PricingType {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges.ItemTiers {
    public enum PricingType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case perUnit = "per_unit"
        case flatFee = "flat_fee"
        case package
    }
}

extension ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges.Charges.AvalaraSaleType {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges.Charges {
    public enum AvalaraSaleType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case wholesale
        case retail
        case consumed
        case vendorUse = "vendor_use"
    }
}

extension ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges.Discounts.ApplyOn {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges.Discounts {
    public enum ApplyOn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoiceAmount = "invoice_amount"
        case specificItemPrice = "specific_item_price"
    }
}

extension ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges {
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
        public var validationStatus: ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges.BillingAddress.ValidationStatus?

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
            validationStatus: ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges.BillingAddress.ValidationStatus? = nil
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

extension ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges {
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
        public var validationStatus: ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges.ShippingAddress.ValidationStatus?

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
            validationStatus: ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges.ShippingAddress.ValidationStatus? = nil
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

extension ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges {
    @Form(keys: .snake)
    public struct ItemPrices: Hashable, Sendable, Form.Coded {
        public var itemPriceId: [String]?
        public var quantity: [Int32]?
        public var quantityInDecimal: [String]?
        public var unitPrice: [Int64]?
        public var unitPriceInDecimal: [String]?
        public var servicePeriodDays: [Int32]?

        public init(
            itemPriceId: [String]? = nil,
            quantity: [Int32]? = nil,
            quantityInDecimal: [String]? = nil,
            unitPrice: [Int64]? = nil,
            unitPriceInDecimal: [String]? = nil,
            servicePeriodDays: [Int32]? = nil
        ) {
            self.itemPriceId = itemPriceId
            self.quantity = quantity
            self.quantityInDecimal = quantityInDecimal
            self.unitPrice = unitPrice
            self.unitPriceInDecimal = unitPriceInDecimal
            self.servicePeriodDays = servicePeriodDays
        }
    }
}

extension ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges {
    @Form(keys: .snake)
    public struct ItemTiers: Hashable, Sendable, Form.Coded {
        public var itemPriceId: [String]?
        public var startingUnit: [Int32]?
        public var endingUnit: [Int32]?
        public var price: [Int64]?
        public var startingUnitInDecimal: [String]?
        public var endingUnitInDecimal: [String]?
        public var priceInDecimal: [String]?
        public var pricingType: [ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges.ItemTiers.PricingType]?
        public var packageSize: [Int32]?

        public init(
            itemPriceId: [String]? = nil,
            startingUnit: [Int32]? = nil,
            endingUnit: [Int32]? = nil,
            price: [Int64]? = nil,
            startingUnitInDecimal: [String]? = nil,
            endingUnitInDecimal: [String]? = nil,
            priceInDecimal: [String]? = nil,
            pricingType: [ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges.ItemTiers.PricingType]? = nil,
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

extension ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges {
    @Form(keys: .snake)
    public struct Charges: Hashable, Sendable, Form.Coded {
        public var amount: [Int64]?
        public var amountInDecimal: [String]?
        public var description: [String]?
        public var avalaraSaleType: [ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges.Charges.AvalaraSaleType]?
        public var avalaraTransactionType: [Int32]?
        public var avalaraServiceType: [Int32]?
        public var servicePeriod: [Int32]?

        public init(
            amount: [Int64]? = nil,
            amountInDecimal: [String]? = nil,
            description: [String]? = nil,
            avalaraSaleType: [ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges.Charges.AvalaraSaleType]? = nil,
            avalaraTransactionType: [Int32]? = nil,
            avalaraServiceType: [Int32]? = nil,
            servicePeriod: [Int32]? = nil
        ) {
            self.amount = amount
            self.amountInDecimal = amountInDecimal
            self.description = description
            self.avalaraSaleType = avalaraSaleType
            self.avalaraTransactionType = avalaraTransactionType
            self.avalaraServiceType = avalaraServiceType
            self.servicePeriod = servicePeriod
        }
    }
}

extension ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var applyOn: [ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges.Discounts.ApplyOn]
        public var percentage: [Double]?
        public var quantity: [Int32]?
        public var amount: [Int64]?
        public var itemPriceId: [String]?

        public init(
            applyOn: [ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges.Discounts.ApplyOn],
            percentage: [Double]? = nil,
            quantity: [Int32]? = nil,
            amount: [Int64]? = nil,
            itemPriceId: [String]? = nil
        ) {
            self.applyOn = applyOn
            self.percentage = percentage
            self.quantity = quantity
            self.amount = amount
            self.itemPriceId = itemPriceId
        }
    }
}

extension ChargebeeContracts4.Quotes.Request.EditForChargeItemsAndCharges {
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

extension ChargebeeContracts4.Quotes.Request.PdfHeaders {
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

extension ChargebeeContracts4.Quotes.Request.PdfHeaders {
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

extension ChargebeeContracts4.Quotes.Request.Pdf.DispositionType {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Quotes.Request.Pdf {
    public enum DispositionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case attachment
        case inline
    }
}
