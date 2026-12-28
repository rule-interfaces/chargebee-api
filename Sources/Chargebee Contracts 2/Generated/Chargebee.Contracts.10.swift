public import Chargebee_Types
public import Chargebee_Types_1
public import Chargebee_Types_2
public import Coder
import Coder_Macros
public import Email
import Email_Form
import Email_JSON
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension ChargebeeContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Customers: Customers.Interface, Sendable {
        public protocol Interface {
            var move: ChargebeeContracts2.Customers.Move { get }
            var contacts: ChargebeeContracts2.Customers.Contacts { get }
            var hierarchy: ChargebeeContracts2.Customers.Hierarchy { get }
            var hierarchyDetail: ChargebeeContracts2.Customers.HierarchyDetail { get }
            var merge: ChargebeeContracts2.Customers.Merge { get }
            var emailLogs: ChargebeeContracts2.Customers.EmailLogs { get }
            var upcomingInvoicesEstimate: ChargebeeContracts2.Customers.UpcomingInvoicesEstimate { get }
            var customerEntitlements: ChargebeeContracts2.Customers.CustomerEntitlements { get }
            var paymentVouchers: ChargebeeContracts2.Customers.PaymentVouchers { get }
            func importForItems(
                customerId: String,
                _ headers: ChargebeeContracts2.Customers.Request.ImportForItemsHeaders,
                _ request: ChargebeeContracts2.Customers.Request.ImportForItems
            ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.ImportForItems
            func subscriptionForItems(
                customerId: String,
                _ headers: ChargebeeContracts2.Customers.Request.SubscriptionForItemsHeaders,
                _ request: ChargebeeContracts2.Customers.Request.SubscriptionForItems
            ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.SubscriptionForItems
            func relationships(
                customerId: String,
                _ headers: ChargebeeContracts2.Customers.Request.RelationshipsHeaders,
                _ request: ChargebeeContracts2.Customers.Request.Relationships
            ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.Relationships
            func deleteRelationship(
                customerId: String,
                _ headers: ChargebeeContracts2.Customers.Request.DeleteRelationshipHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.DeleteRelationship
            func deleteContact(
                customerId: String,
                _ headers: ChargebeeContracts2.Customers.Request.DeleteContactHeaders,
                _ request: ChargebeeContracts2.Customers.Request.DeleteContact
            ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.DeleteContact
            func assignPaymentRole(
                customerId: String,
                _ headers: ChargebeeContracts2.Customers.Request.AssignPaymentRoleHeaders,
                _ request: ChargebeeContracts2.Customers.Request.AssignPaymentRole
            ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.AssignPaymentRole
            func updatePaymentMethod(
                customerId: String,
                _ headers: ChargebeeContracts2.Customers.Request.UpdatePaymentMethodHeaders,
                _ request: ChargebeeContracts2.Customers.Request.UpdatePaymentMethod
            ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.UpdatePaymentMethod
            func list(
                _ query: ChargebeeContracts2.Customers.Request.ListQuery,
                _ headers: ChargebeeContracts2.Customers.Request.ListHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.List
            func create(
                _ headers: ChargebeeContracts2.Customers.Request.CreateHeaders,
                _ request: ChargebeeContracts2.Customers.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.Create
            func clearPersonalData(
                customerId: String,
                _ headers: ChargebeeContracts2.Customers.Request.ClearPersonalDataHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.ClearPersonalData
            func recordExcessPayment(
                customerId: String,
                _ headers: ChargebeeContracts2.Customers.Request.RecordExcessPaymentHeaders,
                _ request: ChargebeeContracts2.Customers.Request.RecordExcessPayment
            ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.RecordExcessPayment
            func sendPaymentRequest(
                customerId: String,
                _ headers: ChargebeeContracts2.Customers.Request.SendPaymentRequestHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.SendPaymentRequest
            func updateHierarchySettings(
                customerId: String,
                _ headers: ChargebeeContracts2.Customers.Request.UpdateHierarchySettingsHeaders,
                _ request: ChargebeeContracts2.Customers.Request.UpdateHierarchySettings
            ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.UpdateHierarchySettings
            func updateBillingInfo(
                customerId: String,
                _ headers: ChargebeeContracts2.Customers.Request.UpdateBillingInfoHeaders,
                _ request: ChargebeeContracts2.Customers.Request.UpdateBillingInfo
            ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.UpdateBillingInfo
            func delete(
                customerId: String,
                _ headers: ChargebeeContracts2.Customers.Request.DeleteHeaders,
                _ request: ChargebeeContracts2.Customers.Request.Delete
            ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.Delete
            func get(customerId: String, _ headers: ChargebeeContracts2.Customers.Request.GetHeaders) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.Get
            func update(
                customerId: String,
                _ headers: ChargebeeContracts2.Customers.Request.UpdateHeaders,
                _ request: ChargebeeContracts2.Customers.Request.Update
            ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.Update
            func changeBillingDate(
                customerId: String,
                _ headers: ChargebeeContracts2.Customers.Request.ChangeBillingDateHeaders,
                _ request: ChargebeeContracts2.Customers.Request.ChangeBillingDate
            ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.ChangeBillingDate
            func addContact(
                customerId: String,
                _ headers: ChargebeeContracts2.Customers.Request.AddContactHeaders,
                _ request: ChargebeeContracts2.Customers.Request.AddContact
            ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.AddContact
            func collectPayment(
                customerId: String,
                _ headers: ChargebeeContracts2.Customers.Request.CollectPaymentHeaders,
                _ request: ChargebeeContracts2.Customers.Request.CollectPayment
            ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.CollectPayment
            func updateContact(
                customerId: String,
                _ headers: ChargebeeContracts2.Customers.Request.UpdateContactHeaders,
                _ request: ChargebeeContracts2.Customers.Request.UpdateContact
            ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.UpdateContact
            func copyCard(
                customerId: String,
                _ headers: ChargebeeContracts2.Customers.Request.CopyCardHeaders,
                _ request: ChargebeeContracts2.Customers.Request.CopyCard
            ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.CopyCard
            func switchGateway(
                customerId: String,
                _ headers: ChargebeeContracts2.Customers.Request.SwitchGatewayHeaders,
                _ request: ChargebeeContracts2.Customers.Request.SwitchGateway
            ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.SwitchGateway
            func deleteCard(customerId: String, _ headers: ChargebeeContracts2.Customers.Request.DeleteCardHeaders) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.DeleteCard
            func creditCard(
                customerId: String,
                _ headers: ChargebeeContracts2.Customers.Request.CreditCardHeaders,
                _ request: ChargebeeContracts2.Customers.Request.CreditCard
            ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.CreditCard
            func createSubscriptionForItemsEstimate(
                customerId: String,
                _ headers: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimateHeaders,
                _ request: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate
            ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.CreateSubscriptionForItemsEstimate
            func createSubscriptionQuoteForItems(
                customerId: String,
                _ headers: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItemsHeaders,
                _ request: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems
            ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.CreateSubscriptionQuoteForItems
        }
    }
}

extension ChargebeeContracts2.Customers: HTTP.Interface {}

extension ChargebeeContracts2.Customers.ImportForItems: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/customers"
        \.customerId
        "import_for_items"
        HTTP.Header.record(ChargebeeContracts2.Customers.Request.ImportForItemsHeaders.self)
        HTTP.Body.form(ChargebeeContracts2.Customers.Request.ImportForItems.self)
    }
}

extension ChargebeeContracts2.Customers.SubscriptionForItems: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/customers"
        \.customerId
        "subscription_for_items"
        HTTP.Header.record(ChargebeeContracts2.Customers.Request.SubscriptionForItemsHeaders.self)
        HTTP.Body.form(ChargebeeContracts2.Customers.Request.SubscriptionForItems.self)
    }
}

extension ChargebeeContracts2.Customers.Relationships: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/customers"
        \.customerId
        "relationships"
        HTTP.Header.record(ChargebeeContracts2.Customers.Request.RelationshipsHeaders.self)
        HTTP.Body.form(ChargebeeContracts2.Customers.Request.Relationships.self)
    }
}

extension ChargebeeContracts2.Customers.DeleteRelationship: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/customers"
        \.customerId
        "delete_relationship"
        HTTP.Header.record(ChargebeeContracts2.Customers.Request.DeleteRelationshipHeaders.self)
    }
}

extension ChargebeeContracts2.Customers.DeleteContact: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/customers"
        \.customerId
        "delete_contact"
        HTTP.Header.record(ChargebeeContracts2.Customers.Request.DeleteContactHeaders.self)
        HTTP.Body.form(ChargebeeContracts2.Customers.Request.DeleteContact.self)
    }
}

extension ChargebeeContracts2.Customers.AssignPaymentRole: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/customers"
        \.customerId
        "assign_payment_role"
        HTTP.Header.record(ChargebeeContracts2.Customers.Request.AssignPaymentRoleHeaders.self)
        HTTP.Body.form(ChargebeeContracts2.Customers.Request.AssignPaymentRole.self)
    }
}

extension ChargebeeContracts2.Customers.UpdatePaymentMethod: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/customers"
        \.customerId
        "update_payment_method"
        HTTP.Header.record(ChargebeeContracts2.Customers.Request.UpdatePaymentMethodHeaders.self)
        HTTP.Body.form(ChargebeeContracts2.Customers.Request.UpdatePaymentMethod.self)
    }
}

extension ChargebeeContracts2.Customers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/customers"
        HTTP.Query.form(ChargebeeContracts2.Customers.Request.ListQuery.self)
        HTTP.Header.record(ChargebeeContracts2.Customers.Request.ListHeaders.self)
    }
}

extension ChargebeeContracts2.Customers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/customers"
        HTTP.Header.record(ChargebeeContracts2.Customers.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts2.Customers.Request.Create.self)
    }
}

extension ChargebeeContracts2.Customers.ClearPersonalData: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/customers"
        \.customerId
        "clear_personal_data"
        HTTP.Header.record(ChargebeeContracts2.Customers.Request.ClearPersonalDataHeaders.self)
    }
}

extension ChargebeeContracts2.Customers.RecordExcessPayment: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/customers"
        \.customerId
        "record_excess_payment"
        HTTP.Header.record(ChargebeeContracts2.Customers.Request.RecordExcessPaymentHeaders.self)
        HTTP.Body.form(ChargebeeContracts2.Customers.Request.RecordExcessPayment.self)
    }
}

extension ChargebeeContracts2.Customers.SendPaymentRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/customers"
        \.customerId
        "send_payment_request"
        HTTP.Header.record(ChargebeeContracts2.Customers.Request.SendPaymentRequestHeaders.self)
    }
}

extension ChargebeeContracts2.Customers.UpdateHierarchySettings: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/customers"
        \.customerId
        "update_hierarchy_settings"
        HTTP.Header.record(ChargebeeContracts2.Customers.Request.UpdateHierarchySettingsHeaders.self)
        HTTP.Body.form(ChargebeeContracts2.Customers.Request.UpdateHierarchySettings.self)
    }
}

extension ChargebeeContracts2.Customers.UpdateBillingInfo: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/customers"
        \.customerId
        "update_billing_info"
        HTTP.Header.record(ChargebeeContracts2.Customers.Request.UpdateBillingInfoHeaders.self)
        HTTP.Body.form(ChargebeeContracts2.Customers.Request.UpdateBillingInfo.self)
    }
}

extension ChargebeeContracts2.Customers.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/customers"
        \.customerId
        "delete"
        HTTP.Header.record(ChargebeeContracts2.Customers.Request.DeleteHeaders.self)
        HTTP.Body.form(ChargebeeContracts2.Customers.Request.Delete.self)
    }
}

extension ChargebeeContracts2.Customers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/customers"
        \.customerId
        HTTP.Header.record(ChargebeeContracts2.Customers.Request.GetHeaders.self)
    }
}

extension ChargebeeContracts2.Customers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("api/v2/customers/merge", "api/v2/customers/move")
        "api/v2/customers"
        \.customerId
        HTTP.Header.record(ChargebeeContracts2.Customers.Request.UpdateHeaders.self)
        HTTP.Body.form(ChargebeeContracts2.Customers.Request.Update.self)
    }
}

extension ChargebeeContracts2.Customers.ChangeBillingDate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/customers"
        \.customerId
        "change_billing_date"
        HTTP.Header.record(ChargebeeContracts2.Customers.Request.ChangeBillingDateHeaders.self)
        HTTP.Body.form(ChargebeeContracts2.Customers.Request.ChangeBillingDate.self)
    }
}

extension ChargebeeContracts2.Customers.AddContact: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/customers"
        \.customerId
        "add_contact"
        HTTP.Header.record(ChargebeeContracts2.Customers.Request.AddContactHeaders.self)
        HTTP.Body.form(ChargebeeContracts2.Customers.Request.AddContact.self)
    }
}

extension ChargebeeContracts2.Customers.CollectPayment: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/customers"
        \.customerId
        "collect_payment"
        HTTP.Header.record(ChargebeeContracts2.Customers.Request.CollectPaymentHeaders.self)
        HTTP.Body.form(ChargebeeContracts2.Customers.Request.CollectPayment.self)
    }
}

extension ChargebeeContracts2.Customers.UpdateContact: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/customers"
        \.customerId
        "update_contact"
        HTTP.Header.record(ChargebeeContracts2.Customers.Request.UpdateContactHeaders.self)
        HTTP.Body.form(ChargebeeContracts2.Customers.Request.UpdateContact.self)
    }
}

extension ChargebeeContracts2.Customers.CopyCard: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/customers"
        \.customerId
        "copy_card"
        HTTP.Header.record(ChargebeeContracts2.Customers.Request.CopyCardHeaders.self)
        HTTP.Body.form(ChargebeeContracts2.Customers.Request.CopyCard.self)
    }
}

extension ChargebeeContracts2.Customers.SwitchGateway: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/customers"
        \.customerId
        "switch_gateway"
        HTTP.Header.record(ChargebeeContracts2.Customers.Request.SwitchGatewayHeaders.self)
        HTTP.Body.form(ChargebeeContracts2.Customers.Request.SwitchGateway.self)
    }
}

extension ChargebeeContracts2.Customers.DeleteCard: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/customers"
        \.customerId
        "delete_card"
        HTTP.Header.record(ChargebeeContracts2.Customers.Request.DeleteCardHeaders.self)
    }
}

extension ChargebeeContracts2.Customers.CreditCard: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/customers"
        \.customerId
        "credit_card"
        HTTP.Header.record(ChargebeeContracts2.Customers.Request.CreditCardHeaders.self)
        HTTP.Body.form(ChargebeeContracts2.Customers.Request.CreditCard.self)
    }
}

extension ChargebeeContracts2.Customers.CreateSubscriptionForItemsEstimate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/customers"
        \.customerId
        "create_subscription_for_items_estimate"
        HTTP.Header.record(ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimateHeaders.self)
        HTTP.Body.form(ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.self)
    }
}

extension ChargebeeContracts2.Customers.CreateSubscriptionQuoteForItems: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/customers"
        \.customerId
        "create_subscription_quote_for_items"
        HTTP.Header.record(ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItemsHeaders.self)
        HTTP.Body.form(ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.self)
    }
}

extension ChargebeeContracts2.Customers {
    public enum Request {}
}

extension ChargebeeContracts2.Customers.Request {
    public struct ImportForItemsHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts2.Customers.Request {
    @Form(keys: .snake)
    public struct ImportForItems: Hashable, Sendable, Form.Coded {
        public var status: ChargebeeContracts2.Customers.Request.ImportForItems.Status
        public var exhaustedCouponIds: [String]?
        public var id: String?
        public var trialEnd: Int64?
        public var billingCycles: Int32?
        public var netTermDays: Int32?
        public var startDate: Int64?
        public var autoCollection: ChargebeeContracts2.Customers.Request.ImportForItems.AutoCollection?
        public var poNumber: String?
        public var couponIds: [String]?
        public var paymentSourceId: String?
        public var currentTermEnd: Int64?
        public var currentTermStart: Int64?
        public var trialStart: Int64?
        public var cancelledAt: Int64?
        public var startedAt: Int64?
        public var activatedAt: Int64?
        public var pauseDate: Int64?
        public var resumeDate: Int64?
        public var contractTermBillingCycleOnRenewal: Int32?
        public var createCurrentTermInvoice: Bool?
        public var invoiceNotes: String?
        public var metaData: Chargebee.Encoded<JSON>?
        public var cancelReasonCode: String?
        public var createPendingInvoices: Bool?
        public var autoCloseInvoices: Bool?
        public var contractTerm: ChargebeeContracts2.Customers.Request.ImportForItems.ContractTerm?
        public var transaction: ChargebeeContracts2.Customers.Request.ImportForItems.Transaction?
        public var shippingAddress: ChargebeeContracts2.Customers.Request.ImportForItems.ShippingAddress?
        public var subscriptionItems: ChargebeeContracts2.Customers.Request.ImportForItems.SubscriptionItems?
        public var discounts: ChargebeeContracts2.Customers.Request.ImportForItems.Discounts?
        public var chargedItems: ChargebeeContracts2.Customers.Request.ImportForItems.ChargedItems?
        public var itemTiers: ChargebeeContracts2.Customers.Request.ImportForItems.ItemTiers?
        @Remaining
        public var additional: [String: String]

        @inline(never)
        public init(
            status: ChargebeeContracts2.Customers.Request.ImportForItems.Status,
            exhaustedCouponIds: [String]? = nil,
            id: String? = nil,
            trialEnd: Int64? = nil,
            billingCycles: Int32? = nil,
            netTermDays: Int32? = nil,
            startDate: Int64? = nil,
            autoCollection: ChargebeeContracts2.Customers.Request.ImportForItems.AutoCollection? = nil,
            poNumber: String? = nil,
            couponIds: [String]? = nil,
            paymentSourceId: String? = nil,
            currentTermEnd: Int64? = nil,
            currentTermStart: Int64? = nil,
            trialStart: Int64? = nil,
            cancelledAt: Int64? = nil,
            startedAt: Int64? = nil,
            activatedAt: Int64? = nil,
            pauseDate: Int64? = nil,
            resumeDate: Int64? = nil,
            contractTermBillingCycleOnRenewal: Int32? = nil,
            createCurrentTermInvoice: Bool? = nil,
            invoiceNotes: String? = nil,
            metaData: Chargebee.Encoded<JSON>? = nil,
            cancelReasonCode: String? = nil,
            createPendingInvoices: Bool? = nil,
            autoCloseInvoices: Bool? = nil,
            contractTerm: ChargebeeContracts2.Customers.Request.ImportForItems.ContractTerm? = nil,
            transaction: ChargebeeContracts2.Customers.Request.ImportForItems.Transaction? = nil,
            shippingAddress: ChargebeeContracts2.Customers.Request.ImportForItems.ShippingAddress? = nil,
            subscriptionItems: ChargebeeContracts2.Customers.Request.ImportForItems.SubscriptionItems? = nil,
            discounts: ChargebeeContracts2.Customers.Request.ImportForItems.Discounts? = nil,
            chargedItems: ChargebeeContracts2.Customers.Request.ImportForItems.ChargedItems? = nil,
            itemTiers: ChargebeeContracts2.Customers.Request.ImportForItems.ItemTiers? = nil,
            additional: [String: String] = [:]
        ) {
            self.status = status
            self.exhaustedCouponIds = exhaustedCouponIds
            self.id = id
            self.trialEnd = trialEnd
            self.billingCycles = billingCycles
            self.netTermDays = netTermDays
            self.startDate = startDate
            self.autoCollection = autoCollection
            self.poNumber = poNumber
            self.couponIds = couponIds
            self.paymentSourceId = paymentSourceId
            self.currentTermEnd = currentTermEnd
            self.currentTermStart = currentTermStart
            self.trialStart = trialStart
            self.cancelledAt = cancelledAt
            self.startedAt = startedAt
            self.activatedAt = activatedAt
            self.pauseDate = pauseDate
            self.resumeDate = resumeDate
            self.contractTermBillingCycleOnRenewal = contractTermBillingCycleOnRenewal
            self.createCurrentTermInvoice = createCurrentTermInvoice
            self.invoiceNotes = invoiceNotes
            self.metaData = metaData
            self.cancelReasonCode = cancelReasonCode
            self.createPendingInvoices = createPendingInvoices
            self.autoCloseInvoices = autoCloseInvoices
            self.contractTerm = contractTerm
            self.transaction = transaction
            self.shippingAddress = shippingAddress
            self.subscriptionItems = subscriptionItems
            self.discounts = discounts
            self.chargedItems = chargedItems
            self.itemTiers = itemTiers
            self.additional = additional
        }
    }
}

extension ChargebeeContracts2.Customers.Request {
    public struct SubscriptionForItemsHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts2.Customers.Request {
    @Form(keys: .snake)
    public struct SubscriptionForItems: Hashable, Sendable, Form.Coded {
        public var id: String?
        public var businessEntityId: String?
        public var brandId: String?
        public var trialEnd: Int64?
        public var billingCycles: Int32?
        public var mandatoryItemsToRemove: [String]?
        public var netTermDays: Int32?
        public var startDate: Int64?
        public var autoCollection: ChargebeeContracts2.Customers.Request.SubscriptionForItems.AutoCollection?
        public var termsToCharge: Int32?
        public var billingAlignmentMode: ChargebeeContracts2.Customers.Request.SubscriptionForItems.BillingAlignmentMode?
        public var offlinePaymentMethod: ChargebeeContracts2.Customers.Request.SubscriptionForItems.OfflinePaymentMethod?
        public var poNumber: String?
        public var couponIds: [String]?
        public var paymentSourceId: String?
        public var overrideRelationship: Bool?
        public var invoiceNotes: String?
        public var invoiceDate: Int64?
        public var metaData: Chargebee.Encoded<JSON>?
        public var invoiceImmediately: Bool?
        public var replacePrimaryPaymentSource: Bool?
        public var freePeriod: Int32?
        public var freePeriodUnit: ChargebeeContracts2.Customers.Request.SubscriptionForItems.FreePeriodUnit?
        public var contractTermBillingCycleOnRenewal: Int32?
        public var createPendingInvoices: Bool?
        public var autoCloseInvoices: Bool?
        public var firstInvoicePending: Bool?
        public var trialEndAction: ChargebeeContracts2.Customers.Request.SubscriptionForItems.TrialEndAction?
        public var paymentInitiator: ChargebeeContracts2.Customers.Request.SubscriptionForItems.PaymentInitiator?
        public var shippingAddress: ChargebeeContracts2.Customers.Request.SubscriptionForItems.ShippingAddress?
        public var statementDescriptor: ChargebeeContracts2.Customers.Request.SubscriptionForItems.StatementDescriptor?
        public var paymentIntent: ChargebeeContracts2.Customers.Request.SubscriptionForItems.PaymentIntent?
        public var contractTerm: ChargebeeContracts2.Customers.Request.SubscriptionForItems.ContractTerm?
        public var billingOverride: ChargebeeContracts2.Customers.Request.SubscriptionForItems.BillingOverride?
        public var subscriptionItems: ChargebeeContracts2.Customers.Request.SubscriptionForItems.SubscriptionItems?
        public var discounts: ChargebeeContracts2.Customers.Request.SubscriptionForItems.Discounts?
        public var itemTiers: ChargebeeContracts2.Customers.Request.SubscriptionForItems.ItemTiers?
        @Remaining
        public var additional: [String: String]

        @inline(never)
        public init(
            id: String? = nil,
            businessEntityId: String? = nil,
            brandId: String? = nil,
            trialEnd: Int64? = nil,
            billingCycles: Int32? = nil,
            mandatoryItemsToRemove: [String]? = nil,
            netTermDays: Int32? = nil,
            startDate: Int64? = nil,
            autoCollection: ChargebeeContracts2.Customers.Request.SubscriptionForItems.AutoCollection? = nil,
            termsToCharge: Int32? = nil,
            billingAlignmentMode: ChargebeeContracts2.Customers.Request.SubscriptionForItems.BillingAlignmentMode? = nil,
            offlinePaymentMethod: ChargebeeContracts2.Customers.Request.SubscriptionForItems.OfflinePaymentMethod? = nil,
            poNumber: String? = nil,
            couponIds: [String]? = nil,
            paymentSourceId: String? = nil,
            overrideRelationship: Bool? = nil,
            invoiceNotes: String? = nil,
            invoiceDate: Int64? = nil,
            metaData: Chargebee.Encoded<JSON>? = nil,
            invoiceImmediately: Bool? = nil,
            replacePrimaryPaymentSource: Bool? = nil,
            freePeriod: Int32? = nil,
            freePeriodUnit: ChargebeeContracts2.Customers.Request.SubscriptionForItems.FreePeriodUnit? = nil,
            contractTermBillingCycleOnRenewal: Int32? = nil,
            createPendingInvoices: Bool? = nil,
            autoCloseInvoices: Bool? = nil,
            firstInvoicePending: Bool? = nil,
            trialEndAction: ChargebeeContracts2.Customers.Request.SubscriptionForItems.TrialEndAction? = nil,
            paymentInitiator: ChargebeeContracts2.Customers.Request.SubscriptionForItems.PaymentInitiator? = nil,
            shippingAddress: ChargebeeContracts2.Customers.Request.SubscriptionForItems.ShippingAddress? = nil,
            statementDescriptor: ChargebeeContracts2.Customers.Request.SubscriptionForItems.StatementDescriptor? = nil,
            paymentIntent: ChargebeeContracts2.Customers.Request.SubscriptionForItems.PaymentIntent? = nil,
            contractTerm: ChargebeeContracts2.Customers.Request.SubscriptionForItems.ContractTerm? = nil,
            billingOverride: ChargebeeContracts2.Customers.Request.SubscriptionForItems.BillingOverride? = nil,
            subscriptionItems: ChargebeeContracts2.Customers.Request.SubscriptionForItems.SubscriptionItems? = nil,
            discounts: ChargebeeContracts2.Customers.Request.SubscriptionForItems.Discounts? = nil,
            itemTiers: ChargebeeContracts2.Customers.Request.SubscriptionForItems.ItemTiers? = nil,
            additional: [String: String] = [:]
        ) {
            self.id = id
            self.businessEntityId = businessEntityId
            self.brandId = brandId
            self.trialEnd = trialEnd
            self.billingCycles = billingCycles
            self.mandatoryItemsToRemove = mandatoryItemsToRemove
            self.netTermDays = netTermDays
            self.startDate = startDate
            self.autoCollection = autoCollection
            self.termsToCharge = termsToCharge
            self.billingAlignmentMode = billingAlignmentMode
            self.offlinePaymentMethod = offlinePaymentMethod
            self.poNumber = poNumber
            self.couponIds = couponIds
            self.paymentSourceId = paymentSourceId
            self.overrideRelationship = overrideRelationship
            self.invoiceNotes = invoiceNotes
            self.invoiceDate = invoiceDate
            self.metaData = metaData
            self.invoiceImmediately = invoiceImmediately
            self.replacePrimaryPaymentSource = replacePrimaryPaymentSource
            self.freePeriod = freePeriod
            self.freePeriodUnit = freePeriodUnit
            self.contractTermBillingCycleOnRenewal = contractTermBillingCycleOnRenewal
            self.createPendingInvoices = createPendingInvoices
            self.autoCloseInvoices = autoCloseInvoices
            self.firstInvoicePending = firstInvoicePending
            self.trialEndAction = trialEndAction
            self.paymentInitiator = paymentInitiator
            self.shippingAddress = shippingAddress
            self.statementDescriptor = statementDescriptor
            self.paymentIntent = paymentIntent
            self.contractTerm = contractTerm
            self.billingOverride = billingOverride
            self.subscriptionItems = subscriptionItems
            self.discounts = discounts
            self.itemTiers = itemTiers
            self.additional = additional
        }
    }
}

extension ChargebeeContracts2.Customers.Request {
    public struct RelationshipsHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts2.Customers.Request {
    @Form(keys: .snake)
    public struct Relationships: Hashable, Sendable, Form.Coded {
        public var parentId: String?
        public var paymentOwnerId: String?
        public var invoiceOwnerId: String?
        public var useDefaultHierarchySettings: Bool?
        public var parentAccountAccess: ChargebeeContracts2.Customers.Request.Relationships.ParentAccountAccess?
        public var childAccountAccess: ChargebeeContracts2.Customers.Request.Relationships.ChildAccountAccess?

        public init(
            parentId: String? = nil,
            paymentOwnerId: String? = nil,
            invoiceOwnerId: String? = nil,
            useDefaultHierarchySettings: Bool? = nil,
            parentAccountAccess: ChargebeeContracts2.Customers.Request.Relationships.ParentAccountAccess? = nil,
            childAccountAccess: ChargebeeContracts2.Customers.Request.Relationships.ChildAccountAccess? = nil
        ) {
            self.parentId = parentId
            self.paymentOwnerId = paymentOwnerId
            self.invoiceOwnerId = invoiceOwnerId
            self.useDefaultHierarchySettings = useDefaultHierarchySettings
            self.parentAccountAccess = parentAccountAccess
            self.childAccountAccess = childAccountAccess
        }
    }
}

extension ChargebeeContracts2.Customers.Request {
    public struct DeleteRelationshipHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts2.Customers.Request {
    public struct DeleteContactHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts2.Customers.Request {
    @Form(keys: .snake)
    public struct DeleteContact: Hashable, Sendable, Form.Coded {
        public var contact: ChargebeeContracts2.Customers.Request.DeleteContact.Contact?

        public init(contact: ChargebeeContracts2.Customers.Request.DeleteContact.Contact? = nil) {
            self.contact = contact
        }
    }
}

extension ChargebeeContracts2.Customers.Request {
    public struct AssignPaymentRoleHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts2.Customers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AssignPaymentRole: Hashable, Sendable, Form.Coded {
        public var paymentSourceId: String
        public var role: ChargebeeContracts2.Customers.Request.AssignPaymentRole.Role

        public init(paymentSourceId: String, role: ChargebeeContracts2.Customers.Request.AssignPaymentRole.Role) {
            self.paymentSourceId = paymentSourceId
            self.role = role
        }
    }
}

extension ChargebeeContracts2.Customers.Request {
    public struct UpdatePaymentMethodHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts2.Customers.Request {
    @Form(keys: .snake)
    public struct UpdatePaymentMethod: Hashable, Sendable, Form.Coded {
        public var paymentMethod: ChargebeeContracts2.Customers.Request.UpdatePaymentMethod.PaymentMethod?

        public init(paymentMethod: ChargebeeContracts2.Customers.Request.UpdatePaymentMethod.PaymentMethod? = nil) {
            self.paymentMethod = paymentMethod
        }
    }
}

extension ChargebeeContracts2.Customers.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var offset: String?
        public var includeDeleted: Bool?
        public var id: ChargebeeContracts2.Customers.Request.ListQuery.Id?
        public var firstName: ChargebeeContracts2.Customers.Request.ListQuery.FirstName?
        public var lastName: ChargebeeContracts2.Customers.Request.ListQuery.LastName?
        public var email: ChargebeeContracts2.Customers.Request.ListQuery.Email?
        public var company: ChargebeeContracts2.Customers.Request.ListQuery.Company?
        public var phone: ChargebeeContracts2.Customers.Request.ListQuery.Phone?
        public var autoCollection: ChargebeeContracts2.Customers.Request.ListQuery.AutoCollection?
        public var taxability: ChargebeeContracts2.Customers.Request.ListQuery.Taxability?
        public var createdAt: ChargebeeContracts2.Customers.Request.ListQuery.CreatedAt?
        public var updatedAt: ChargebeeContracts2.Customers.Request.ListQuery.UpdatedAt?
        public var offlinePaymentMethod: ChargebeeContracts2.Customers.Request.ListQuery.OfflinePaymentMethod?
        public var autoCloseInvoices: ChargebeeContracts2.Customers.Request.ListQuery.AutoCloseInvoices?
        public var channel: ChargebeeContracts2.Customers.Request.ListQuery.Channel?
        public var businessEntityId: ChargebeeContracts2.Customers.Request.ListQuery.BusinessEntityId?
        public var sortBy: ChargebeeContracts2.Customers.Request.ListQuery.SortBy?
        public var relationship: ChargebeeContracts2.Customers.Request.ListQuery.Relationship?

        @inline(never)
        public init(
            limit: Int32? = nil,
            offset: String? = nil,
            includeDeleted: Bool? = nil,
            id: ChargebeeContracts2.Customers.Request.ListQuery.Id? = nil,
            firstName: ChargebeeContracts2.Customers.Request.ListQuery.FirstName? = nil,
            lastName: ChargebeeContracts2.Customers.Request.ListQuery.LastName? = nil,
            email: ChargebeeContracts2.Customers.Request.ListQuery.Email? = nil,
            company: ChargebeeContracts2.Customers.Request.ListQuery.Company? = nil,
            phone: ChargebeeContracts2.Customers.Request.ListQuery.Phone? = nil,
            autoCollection: ChargebeeContracts2.Customers.Request.ListQuery.AutoCollection? = nil,
            taxability: ChargebeeContracts2.Customers.Request.ListQuery.Taxability? = nil,
            createdAt: ChargebeeContracts2.Customers.Request.ListQuery.CreatedAt? = nil,
            updatedAt: ChargebeeContracts2.Customers.Request.ListQuery.UpdatedAt? = nil,
            offlinePaymentMethod: ChargebeeContracts2.Customers.Request.ListQuery.OfflinePaymentMethod? = nil,
            autoCloseInvoices: ChargebeeContracts2.Customers.Request.ListQuery.AutoCloseInvoices? = nil,
            channel: ChargebeeContracts2.Customers.Request.ListQuery.Channel? = nil,
            businessEntityId: ChargebeeContracts2.Customers.Request.ListQuery.BusinessEntityId? = nil,
            sortBy: ChargebeeContracts2.Customers.Request.ListQuery.SortBy? = nil,
            relationship: ChargebeeContracts2.Customers.Request.ListQuery.Relationship? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.includeDeleted = includeDeleted
            self.id = id
            self.firstName = firstName
            self.lastName = lastName
            self.email = email
            self.company = company
            self.phone = phone
            self.autoCollection = autoCollection
            self.taxability = taxability
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.offlinePaymentMethod = offlinePaymentMethod
            self.autoCloseInvoices = autoCloseInvoices
            self.channel = channel
            self.businessEntityId = businessEntityId
            self.sortBy = sortBy
            self.relationship = relationship
        }
    }
}

extension ChargebeeContracts2.Customers.Request {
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

extension ChargebeeContracts2.Customers.Request {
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

extension ChargebeeContracts2.Customers.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var id: String?
        public var firstName: String?
        public var lastName: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var preferredCurrencyCode: String?
        public var phone: String?
        public var company: String?
        public var autoCollection: ChargebeeContracts2.Customers.Request.Create.AutoCollection?
        public var netTermDays: Int32?
        public var allowDirectDebit: Bool?
        public var vatNumber: String?
        public var vatNumberPrefix: String?
        public var entityIdentifierScheme: String?
        public var entityIdentifierStandard: String?
        public var registeredForGst: Bool?
        public var isEinvoiceEnabled: Bool?
        public var einvoicingMethod: ChargebeeContracts2.Customers.Request.Create.EinvoicingMethod?
        public var taxability: ChargebeeContracts2.Customers.Request.Create.Taxability?
        public var exemptionDetails: Chargebee.Encoded<[JSON]>?
        public var customerType: ChargebeeContracts2.Customers.Request.Create.CustomerType?
        public var clientProfileId: String?
        public var taxjarExemptionCategory: ChargebeeContracts2.Customers.Request.Create.TaxjarExemptionCategory?
        public var businessCustomerWithoutVatNumber: Bool?
        public var locale: String?
        public var entityCode: ChargebeeContracts2.Customers.Request.Create.EntityCode?
        public var exemptNumber: String?
        public var metaData: Chargebee.Encoded<JSON>?
        public var offlinePaymentMethod: ChargebeeContracts2.Customers.Request.Create.OfflinePaymentMethod?
        public var autoCloseInvoices: Bool?
        public var consolidatedInvoicing: Bool?
        public var tokenId: String?
        public var businessEntityId: String?
        public var brandId: String?
        public var invoiceNotes: String?
        public var card: ChargebeeContracts2.Customers.Request.Create.Card?
        public var bankAccount: ChargebeeContracts2.Customers.Request.Create.BankAccount?
        public var paymentMethod: ChargebeeContracts2.Customers.Request.Create.PaymentMethod?
        public var paymentIntent: ChargebeeContracts2.Customers.Request.Create.PaymentIntent?
        public var billingAddress: ChargebeeContracts2.Customers.Request.Create.BillingAddress?
        public var entityIdentifiers: ChargebeeContracts2.Customers.Request.Create.EntityIdentifiers?
        public var taxProvidersFields: ChargebeeContracts2.Customers.Request.Create.TaxProvidersFields?
        @Remaining
        public var additional: [String: String]

        @inline(never)
        public init(
            id: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            preferredCurrencyCode: String? = nil,
            phone: String? = nil,
            company: String? = nil,
            autoCollection: ChargebeeContracts2.Customers.Request.Create.AutoCollection? = nil,
            netTermDays: Int32? = nil,
            allowDirectDebit: Bool? = nil,
            vatNumber: String? = nil,
            vatNumberPrefix: String? = nil,
            entityIdentifierScheme: String? = nil,
            entityIdentifierStandard: String? = nil,
            registeredForGst: Bool? = nil,
            isEinvoiceEnabled: Bool? = nil,
            einvoicingMethod: ChargebeeContracts2.Customers.Request.Create.EinvoicingMethod? = nil,
            taxability: ChargebeeContracts2.Customers.Request.Create.Taxability? = nil,
            exemptionDetails: Chargebee.Encoded<[JSON]>? = nil,
            customerType: ChargebeeContracts2.Customers.Request.Create.CustomerType? = nil,
            clientProfileId: String? = nil,
            taxjarExemptionCategory: ChargebeeContracts2.Customers.Request.Create.TaxjarExemptionCategory? = nil,
            businessCustomerWithoutVatNumber: Bool? = nil,
            locale: String? = nil,
            entityCode: ChargebeeContracts2.Customers.Request.Create.EntityCode? = nil,
            exemptNumber: String? = nil,
            metaData: Chargebee.Encoded<JSON>? = nil,
            offlinePaymentMethod: ChargebeeContracts2.Customers.Request.Create.OfflinePaymentMethod? = nil,
            autoCloseInvoices: Bool? = nil,
            consolidatedInvoicing: Bool? = nil,
            tokenId: String? = nil,
            businessEntityId: String? = nil,
            brandId: String? = nil,
            invoiceNotes: String? = nil,
            card: ChargebeeContracts2.Customers.Request.Create.Card? = nil,
            bankAccount: ChargebeeContracts2.Customers.Request.Create.BankAccount? = nil,
            paymentMethod: ChargebeeContracts2.Customers.Request.Create.PaymentMethod? = nil,
            paymentIntent: ChargebeeContracts2.Customers.Request.Create.PaymentIntent? = nil,
            billingAddress: ChargebeeContracts2.Customers.Request.Create.BillingAddress? = nil,
            entityIdentifiers: ChargebeeContracts2.Customers.Request.Create.EntityIdentifiers? = nil,
            taxProvidersFields: ChargebeeContracts2.Customers.Request.Create.TaxProvidersFields? = nil,
            additional: [String: String] = [:]
        ) {
            self.id = id
            self.firstName = firstName
            self.lastName = lastName
            self.email = email
            self.preferredCurrencyCode = preferredCurrencyCode
            self.phone = phone
            self.company = company
            self.autoCollection = autoCollection
            self.netTermDays = netTermDays
            self.allowDirectDebit = allowDirectDebit
            self.vatNumber = vatNumber
            self.vatNumberPrefix = vatNumberPrefix
            self.entityIdentifierScheme = entityIdentifierScheme
            self.entityIdentifierStandard = entityIdentifierStandard
            self.registeredForGst = registeredForGst
            self.isEinvoiceEnabled = isEinvoiceEnabled
            self.einvoicingMethod = einvoicingMethod
            self.taxability = taxability
            self.exemptionDetails = exemptionDetails
            self.customerType = customerType
            self.clientProfileId = clientProfileId
            self.taxjarExemptionCategory = taxjarExemptionCategory
            self.businessCustomerWithoutVatNumber = businessCustomerWithoutVatNumber
            self.locale = locale
            self.entityCode = entityCode
            self.exemptNumber = exemptNumber
            self.metaData = metaData
            self.offlinePaymentMethod = offlinePaymentMethod
            self.autoCloseInvoices = autoCloseInvoices
            self.consolidatedInvoicing = consolidatedInvoicing
            self.tokenId = tokenId
            self.businessEntityId = businessEntityId
            self.brandId = brandId
            self.invoiceNotes = invoiceNotes
            self.card = card
            self.bankAccount = bankAccount
            self.paymentMethod = paymentMethod
            self.paymentIntent = paymentIntent
            self.billingAddress = billingAddress
            self.entityIdentifiers = entityIdentifiers
            self.taxProvidersFields = taxProvidersFields
            self.additional = additional
        }
    }
}

extension ChargebeeContracts2.Customers.Request {
    public struct ClearPersonalDataHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts2.Customers.Request {
    public struct RecordExcessPaymentHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts2.Customers.Request {
    @Form(keys: .snake)
    public struct RecordExcessPayment: Hashable, Sendable, Form.Coded {
        public var comment: String?
        public var transaction: ChargebeeContracts2.Customers.Request.RecordExcessPayment.Transaction?

        public init(comment: String? = nil, transaction: ChargebeeContracts2.Customers.Request.RecordExcessPayment.Transaction? = nil) {
            self.comment = comment
            self.transaction = transaction
        }
    }
}

extension ChargebeeContracts2.Customers.Request {
    public struct SendPaymentRequestHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var prefer: String
        public var chargebeeRequestId: String
        public var chargebeeAsyncCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var chargebeeRequestOriginDevice: String?
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginIp: String?
        public var chargebeeEventActions: String?
        public var chargebeeEventEmail: String?
        public var chargebeeEventWebhook: String?
        public var chargebeeBusinessEntityId: String?

        public init(
            prefer: String,
            chargebeeRequestId: String,
            chargebeeAsyncCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.prefer = prefer
            self.chargebeeRequestId = chargebeeRequestId
            self.chargebeeAsyncCallbackUrl = chargebeeAsyncCallbackUrl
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

extension ChargebeeContracts2.Customers.Request {
    public struct UpdateHierarchySettingsHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts2.Customers.Request {
    @Form(keys: .snake)
    public struct UpdateHierarchySettings: Hashable, Sendable, Form.Coded {
        public var useDefaultHierarchySettings: Bool?
        public var parentAccountAccess: ChargebeeContracts2.Customers.Request.UpdateHierarchySettings.ParentAccountAccess?
        public var childAccountAccess: ChargebeeContracts2.Customers.Request.UpdateHierarchySettings.ChildAccountAccess?

        public init(
            useDefaultHierarchySettings: Bool? = nil,
            parentAccountAccess: ChargebeeContracts2.Customers.Request.UpdateHierarchySettings.ParentAccountAccess? = nil,
            childAccountAccess: ChargebeeContracts2.Customers.Request.UpdateHierarchySettings.ChildAccountAccess? = nil
        ) {
            self.useDefaultHierarchySettings = useDefaultHierarchySettings
            self.parentAccountAccess = parentAccountAccess
            self.childAccountAccess = childAccountAccess
        }
    }
}

extension ChargebeeContracts2.Customers.Request {
    public struct UpdateBillingInfoHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts2.Customers.Request {
    @Form(keys: .snake)
    public struct UpdateBillingInfo: Hashable, Sendable, Form.Coded {
        public var vatNumber: String?
        public var vatNumberPrefix: String?
        public var entityIdentifierScheme: String?
        public var entityIdentifierStandard: String?
        public var registeredForGst: Bool?
        public var businessCustomerWithoutVatNumber: Bool?
        public var isEinvoiceEnabled: Bool?
        public var einvoicingMethod: ChargebeeContracts2.Customers.Request.UpdateBillingInfo.EinvoicingMethod?
        public var billingAddress: ChargebeeContracts2.Customers.Request.UpdateBillingInfo.BillingAddress?
        public var entityIdentifiers: ChargebeeContracts2.Customers.Request.UpdateBillingInfo.EntityIdentifiers?
        public var taxProvidersFields: ChargebeeContracts2.Customers.Request.UpdateBillingInfo.TaxProvidersFields?

        public init(
            vatNumber: String? = nil,
            vatNumberPrefix: String? = nil,
            entityIdentifierScheme: String? = nil,
            entityIdentifierStandard: String? = nil,
            registeredForGst: Bool? = nil,
            businessCustomerWithoutVatNumber: Bool? = nil,
            isEinvoiceEnabled: Bool? = nil,
            einvoicingMethod: ChargebeeContracts2.Customers.Request.UpdateBillingInfo.EinvoicingMethod? = nil,
            billingAddress: ChargebeeContracts2.Customers.Request.UpdateBillingInfo.BillingAddress? = nil,
            entityIdentifiers: ChargebeeContracts2.Customers.Request.UpdateBillingInfo.EntityIdentifiers? = nil,
            taxProvidersFields: ChargebeeContracts2.Customers.Request.UpdateBillingInfo.TaxProvidersFields? = nil
        ) {
            self.vatNumber = vatNumber
            self.vatNumberPrefix = vatNumberPrefix
            self.entityIdentifierScheme = entityIdentifierScheme
            self.entityIdentifierStandard = entityIdentifierStandard
            self.registeredForGst = registeredForGst
            self.businessCustomerWithoutVatNumber = businessCustomerWithoutVatNumber
            self.isEinvoiceEnabled = isEinvoiceEnabled
            self.einvoicingMethod = einvoicingMethod
            self.billingAddress = billingAddress
            self.entityIdentifiers = entityIdentifiers
            self.taxProvidersFields = taxProvidersFields
        }
    }
}

extension ChargebeeContracts2.Customers.Request {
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

extension ChargebeeContracts2.Customers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Delete: Hashable, Sendable, Form.Coded {
        public var deletePaymentMethod: Bool?

        public init(deletePaymentMethod: Bool? = nil) {
            self.deletePaymentMethod = deletePaymentMethod
        }
    }
}

extension ChargebeeContracts2.Customers.Request {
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

extension ChargebeeContracts2.Customers.Request {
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

extension ChargebeeContracts2.Customers.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var firstName: String?
        public var lastName: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var preferredCurrencyCode: String?
        public var phone: String?
        public var company: String?
        public var autoCollection: ChargebeeContracts2.Customers.Request.Update.AutoCollection?
        public var allowDirectDebit: Bool?
        public var netTermDays: Int32?
        public var taxability: ChargebeeContracts2.Customers.Request.Update.Taxability?
        public var exemptionDetails: Chargebee.Encoded<[JSON]>?
        public var customerType: ChargebeeContracts2.Customers.Request.Update.CustomerType?
        public var clientProfileId: String?
        public var taxjarExemptionCategory: ChargebeeContracts2.Customers.Request.Update.TaxjarExemptionCategory?
        public var locale: String?
        public var entityCode: ChargebeeContracts2.Customers.Request.Update.EntityCode?
        public var exemptNumber: String?
        public var offlinePaymentMethod: ChargebeeContracts2.Customers.Request.Update.OfflinePaymentMethod?
        public var invoiceNotes: String?
        public var autoCloseInvoices: Bool?
        public var metaData: Chargebee.Encoded<JSON>?
        public var fraudFlag: ChargebeeContracts2.Customers.Request.Update.FraudFlag?
        public var consolidatedInvoicing: Bool?
        public var taxProvidersFields: ChargebeeContracts2.Customers.Request.Update.TaxProvidersFields?
        @Remaining
        public var additional: [String: String]

        public init(
            firstName: String? = nil,
            lastName: String? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            preferredCurrencyCode: String? = nil,
            phone: String? = nil,
            company: String? = nil,
            autoCollection: ChargebeeContracts2.Customers.Request.Update.AutoCollection? = nil,
            allowDirectDebit: Bool? = nil,
            netTermDays: Int32? = nil,
            taxability: ChargebeeContracts2.Customers.Request.Update.Taxability? = nil,
            exemptionDetails: Chargebee.Encoded<[JSON]>? = nil,
            customerType: ChargebeeContracts2.Customers.Request.Update.CustomerType? = nil,
            clientProfileId: String? = nil,
            taxjarExemptionCategory: ChargebeeContracts2.Customers.Request.Update.TaxjarExemptionCategory? = nil,
            locale: String? = nil,
            entityCode: ChargebeeContracts2.Customers.Request.Update.EntityCode? = nil,
            exemptNumber: String? = nil,
            offlinePaymentMethod: ChargebeeContracts2.Customers.Request.Update.OfflinePaymentMethod? = nil,
            invoiceNotes: String? = nil,
            autoCloseInvoices: Bool? = nil,
            metaData: Chargebee.Encoded<JSON>? = nil,
            fraudFlag: ChargebeeContracts2.Customers.Request.Update.FraudFlag? = nil,
            consolidatedInvoicing: Bool? = nil,
            taxProvidersFields: ChargebeeContracts2.Customers.Request.Update.TaxProvidersFields? = nil,
            additional: [String: String] = [:]
        ) {
            self.firstName = firstName
            self.lastName = lastName
            self.email = email
            self.preferredCurrencyCode = preferredCurrencyCode
            self.phone = phone
            self.company = company
            self.autoCollection = autoCollection
            self.allowDirectDebit = allowDirectDebit
            self.netTermDays = netTermDays
            self.taxability = taxability
            self.exemptionDetails = exemptionDetails
            self.customerType = customerType
            self.clientProfileId = clientProfileId
            self.taxjarExemptionCategory = taxjarExemptionCategory
            self.locale = locale
            self.entityCode = entityCode
            self.exemptNumber = exemptNumber
            self.offlinePaymentMethod = offlinePaymentMethod
            self.invoiceNotes = invoiceNotes
            self.autoCloseInvoices = autoCloseInvoices
            self.metaData = metaData
            self.fraudFlag = fraudFlag
            self.consolidatedInvoicing = consolidatedInvoicing
            self.taxProvidersFields = taxProvidersFields
            self.additional = additional
        }
    }
}

extension ChargebeeContracts2.Customers.Request {
    public struct ChangeBillingDateHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts2.Customers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ChangeBillingDate: Hashable, Sendable, Form.Coded {
        public var billingDate: Int32?
        public var billingMonth: Int32?
        public var billingDateMode: ChargebeeContracts2.Customers.Request.ChangeBillingDate.BillingDateMode?
        public var billingDayOfWeek: ChargebeeContracts2.Customers.Request.ChangeBillingDate.BillingDayOfWeek?
        public var billingDayOfWeekMode: ChargebeeContracts2.Customers.Request.ChangeBillingDate.BillingDayOfWeekMode?

        public init(
            billingDate: Int32? = nil,
            billingMonth: Int32? = nil,
            billingDateMode: ChargebeeContracts2.Customers.Request.ChangeBillingDate.BillingDateMode? = nil,
            billingDayOfWeek: ChargebeeContracts2.Customers.Request.ChangeBillingDate.BillingDayOfWeek? = nil,
            billingDayOfWeekMode: ChargebeeContracts2.Customers.Request.ChangeBillingDate.BillingDayOfWeekMode? = nil
        ) {
            self.billingDate = billingDate
            self.billingMonth = billingMonth
            self.billingDateMode = billingDateMode
            self.billingDayOfWeek = billingDayOfWeek
            self.billingDayOfWeekMode = billingDayOfWeekMode
        }
    }
}

extension ChargebeeContracts2.Customers.Request {
    public struct AddContactHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts2.Customers.Request {
    @Form(keys: .snake)
    public struct AddContact: Hashable, Sendable, Form.Coded {
        public var contact: ChargebeeContracts2.Customers.Request.AddContact.Contact?

        public init(contact: ChargebeeContracts2.Customers.Request.AddContact.Contact? = nil) {
            self.contact = contact
        }
    }
}

extension ChargebeeContracts2.Customers.Request {
    public struct CollectPaymentHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts2.Customers.Request {
    @Form(keys: .snake)
    public struct CollectPayment: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var paymentSourceId: String?
        public var tokenId: String?
        public var replacePrimaryPaymentSource: Bool?
        public var retainPaymentSource: Bool?
        public var paymentInitiator: ChargebeeContracts2.Customers.Request.CollectPayment.PaymentInitiator?
        public var paymentMethod: ChargebeeContracts2.Customers.Request.CollectPayment.PaymentMethod?
        public var card: ChargebeeContracts2.Customers.Request.CollectPayment.Card?
        public var paymentIntent: ChargebeeContracts2.Customers.Request.CollectPayment.PaymentIntent?
        public var invoiceAllocations: ChargebeeContracts2.Customers.Request.CollectPayment.InvoiceAllocations?

        public init(
            amount: Int64? = nil,
            paymentSourceId: String? = nil,
            tokenId: String? = nil,
            replacePrimaryPaymentSource: Bool? = nil,
            retainPaymentSource: Bool? = nil,
            paymentInitiator: ChargebeeContracts2.Customers.Request.CollectPayment.PaymentInitiator? = nil,
            paymentMethod: ChargebeeContracts2.Customers.Request.CollectPayment.PaymentMethod? = nil,
            card: ChargebeeContracts2.Customers.Request.CollectPayment.Card? = nil,
            paymentIntent: ChargebeeContracts2.Customers.Request.CollectPayment.PaymentIntent? = nil,
            invoiceAllocations: ChargebeeContracts2.Customers.Request.CollectPayment.InvoiceAllocations? = nil
        ) {
            self.amount = amount
            self.paymentSourceId = paymentSourceId
            self.tokenId = tokenId
            self.replacePrimaryPaymentSource = replacePrimaryPaymentSource
            self.retainPaymentSource = retainPaymentSource
            self.paymentInitiator = paymentInitiator
            self.paymentMethod = paymentMethod
            self.card = card
            self.paymentIntent = paymentIntent
            self.invoiceAllocations = invoiceAllocations
        }
    }
}

extension ChargebeeContracts2.Customers.Request {
    public struct UpdateContactHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts2.Customers.Request {
    @Form(keys: .snake)
    public struct UpdateContact: Hashable, Sendable, Form.Coded {
        public var contact: ChargebeeContracts2.Customers.Request.UpdateContact.Contact?

        public init(contact: ChargebeeContracts2.Customers.Request.UpdateContact.Contact? = nil) {
            self.contact = contact
        }
    }
}

extension ChargebeeContracts2.Customers.Request {
    public struct CopyCardHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts2.Customers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CopyCard: Hashable, Sendable, Form.Coded {
        public var gatewayAccountId: String

        public init(gatewayAccountId: String) {
            self.gatewayAccountId = gatewayAccountId
        }
    }
}

extension ChargebeeContracts2.Customers.Request {
    public struct SwitchGatewayHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts2.Customers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SwitchGateway: Hashable, Sendable, Form.Coded {
        public var gatewayAccountId: String

        public init(gatewayAccountId: String) {
            self.gatewayAccountId = gatewayAccountId
        }
    }
}

extension ChargebeeContracts2.Customers.Request {
    public struct DeleteCardHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts2.Customers.Request {
    public struct CreditCardHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts2.Customers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreditCard: Hashable, Sendable, Form.Coded {
        public var number: String
        public var expiryMonth: Int32
        public var expiryYear: Int32
        public var gatewayAccountId: String?
        public var tmpToken: String?
        public var firstName: String?
        public var lastName: String?
        public var cvv: String?
        public var preferredScheme: ChargebeeContracts2.Customers.Request.CreditCard.PreferredScheme?
        public var billingAddr1: String?
        public var billingAddr2: String?
        public var billingCity: String?
        public var billingStateCode: String?
        public var billingState: String?
        public var billingZip: String?
        public var billingCountry: String?

        public init(
            number: String,
            expiryMonth: Int32,
            expiryYear: Int32,
            gatewayAccountId: String? = nil,
            tmpToken: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            cvv: String? = nil,
            preferredScheme: ChargebeeContracts2.Customers.Request.CreditCard.PreferredScheme? = nil,
            billingAddr1: String? = nil,
            billingAddr2: String? = nil,
            billingCity: String? = nil,
            billingStateCode: String? = nil,
            billingState: String? = nil,
            billingZip: String? = nil,
            billingCountry: String? = nil
        ) {
            self.number = number
            self.expiryMonth = expiryMonth
            self.expiryYear = expiryYear
            self.gatewayAccountId = gatewayAccountId
            self.tmpToken = tmpToken
            self.firstName = firstName
            self.lastName = lastName
            self.cvv = cvv
            self.preferredScheme = preferredScheme
            self.billingAddr1 = billingAddr1
            self.billingAddr2 = billingAddr2
            self.billingCity = billingCity
            self.billingStateCode = billingStateCode
            self.billingState = billingState
            self.billingZip = billingZip
            self.billingCountry = billingCountry
        }
    }
}

extension ChargebeeContracts2.Customers.Request {
    public struct CreateSubscriptionForItemsEstimateHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts2.Customers.Request {
    @Form(keys: .snake)
    public struct CreateSubscriptionForItemsEstimate: Hashable, Sendable, Form.Coded {
        public var useExistingBalances: Bool?
        public var invoiceImmediately: Bool?
        public var billingCycles: Int32?
        public var mandatoryItemsToRemove: [String]?
        public var termsToCharge: Int32?
        public var billingAlignmentMode: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.BillingAlignmentMode?
        public var invoiceDate: Int64?
        public var couponIds: [String]?
        public var subscription: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.Subscription?
        public var shippingAddress: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.ShippingAddress?
        public var billingAddress: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.BillingAddress?
        public var contractTerm: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.ContractTerm?
        public var billingOverride: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.BillingOverride?
        public var subscriptionItems: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.SubscriptionItems?
        public var discounts: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.Discounts?
        public var itemTiers: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.ItemTiers?

        @inline(never)
        public init(
            useExistingBalances: Bool? = nil,
            invoiceImmediately: Bool? = nil,
            billingCycles: Int32? = nil,
            mandatoryItemsToRemove: [String]? = nil,
            termsToCharge: Int32? = nil,
            billingAlignmentMode: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.BillingAlignmentMode? = nil,
            invoiceDate: Int64? = nil,
            couponIds: [String]? = nil,
            subscription: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.Subscription? = nil,
            shippingAddress: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.ShippingAddress? = nil,
            billingAddress: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.BillingAddress? = nil,
            contractTerm: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.ContractTerm? = nil,
            billingOverride: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.BillingOverride? = nil,
            subscriptionItems: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.SubscriptionItems? = nil,
            discounts: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.Discounts? = nil,
            itemTiers: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.ItemTiers? = nil
        ) {
            self.useExistingBalances = useExistingBalances
            self.invoiceImmediately = invoiceImmediately
            self.billingCycles = billingCycles
            self.mandatoryItemsToRemove = mandatoryItemsToRemove
            self.termsToCharge = termsToCharge
            self.billingAlignmentMode = billingAlignmentMode
            self.invoiceDate = invoiceDate
            self.couponIds = couponIds
            self.subscription = subscription
            self.shippingAddress = shippingAddress
            self.billingAddress = billingAddress
            self.contractTerm = contractTerm
            self.billingOverride = billingOverride
            self.subscriptionItems = subscriptionItems
            self.discounts = discounts
            self.itemTiers = itemTiers
        }
    }
}

extension ChargebeeContracts2.Customers.Request {
    public struct CreateSubscriptionQuoteForItemsHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts2.Customers.Request {
    @Form(keys: .snake)
    public struct CreateSubscriptionQuoteForItems: Hashable, Sendable, Form.Coded {
        public var name: String?
        public var notes: String?
        public var expiresAt: Int64?
        public var billingCycles: Int32?
        public var mandatoryItemsToRemove: [String]?
        public var termsToCharge: Int32?
        public var billingAlignmentMode: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.BillingAlignmentMode?
        public var couponIds: [String]?
        public var billingStartOption: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.BillingStartOption?
        public var netTermDays: Int32?
        public var subscription: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.Subscription?
        public var shippingAddress: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.ShippingAddress?
        public var contractTerm: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.ContractTerm?
        public var billingAddress: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.BillingAddress?
        public var subscriptionItems: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.SubscriptionItems?
        public var discounts: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.Discounts?
        public var itemTiers: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.ItemTiers?
        public var coupons: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.Coupons?
        public var entitlementOverrides: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.EntitlementOverrides?
        @Remaining
        public var additional: [String: String]

        @inline(never)
        public init(
            name: String? = nil,
            notes: String? = nil,
            expiresAt: Int64? = nil,
            billingCycles: Int32? = nil,
            mandatoryItemsToRemove: [String]? = nil,
            termsToCharge: Int32? = nil,
            billingAlignmentMode: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.BillingAlignmentMode? = nil,
            couponIds: [String]? = nil,
            billingStartOption: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.BillingStartOption? = nil,
            netTermDays: Int32? = nil,
            subscription: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.Subscription? = nil,
            shippingAddress: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.ShippingAddress? = nil,
            contractTerm: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.ContractTerm? = nil,
            billingAddress: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.BillingAddress? = nil,
            subscriptionItems: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.SubscriptionItems? = nil,
            discounts: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.Discounts? = nil,
            itemTiers: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.ItemTiers? = nil,
            coupons: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.Coupons? = nil,
            entitlementOverrides: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.EntitlementOverrides? = nil,
            additional: [String: String] = [:]
        ) {
            self.name = name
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

extension ChargebeeContracts2.Customers {
    public enum Reply {}
}

extension ChargebeeContracts2.Customers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportForItems: Hashable, Sendable, JSON.Coded {
        public var subscription: Chargebee.Subscription
        public var customer: Chargebee.Customer
        public var card: Chargebee.Card?
        public var invoice: Chargebee.Invoice?

        @inline(never)
        public init(subscription: Chargebee.Subscription, customer: Chargebee.Customer, card: Chargebee.Card? = nil, invoice: Chargebee.Invoice? = nil) {
            self.subscription = subscription
            self.customer = customer
            self.card = card
            self.invoice = invoice
        }
    }
}

extension ChargebeeContracts2.Customers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionForItems: Hashable, Sendable, JSON.Coded {
        public var subscription: Chargebee.Subscription
        public var customer: Chargebee.Customer
        public var card: Chargebee.Card?
        public var invoice: Chargebee.Invoice?
        public var unbilledCharges: [Chargebee.UnbilledCharge]?

        @inline(never)
        public init(
            subscription: Chargebee.Subscription,
            customer: Chargebee.Customer,
            card: Chargebee.Card? = nil,
            invoice: Chargebee.Invoice? = nil,
            unbilledCharges: [Chargebee.UnbilledCharge]? = nil
        ) {
            self.subscription = subscription
            self.customer = customer
            self.card = card
            self.invoice = invoice
            self.unbilledCharges = unbilledCharges
        }
    }
}

extension ChargebeeContracts2.Customers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Relationships: Hashable, Sendable, JSON.Coded {
        public var customer: Chargebee.Customer

        @inline(never)
        public init(customer: Chargebee.Customer) {
            self.customer = customer
        }
    }
}

extension ChargebeeContracts2.Customers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteRelationship: Hashable, Sendable, JSON.Coded {
        public var customer: Chargebee.Customer

        @inline(never)
        public init(customer: Chargebee.Customer) {
            self.customer = customer
        }
    }
}

extension ChargebeeContracts2.Customers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteContact: Hashable, Sendable, JSON.Coded {
        public var customer: Chargebee.Customer
        public var card: Chargebee.Card?

        @inline(never)
        public init(customer: Chargebee.Customer, card: Chargebee.Card? = nil) {
            self.customer = customer
            self.card = card
        }
    }
}

extension ChargebeeContracts2.Customers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssignPaymentRole: Hashable, Sendable, JSON.Coded {
        public var customer: Chargebee.Customer
        public var paymentSource: Chargebee.PaymentSource

        @inline(never)
        public init(customer: Chargebee.Customer, paymentSource: Chargebee.PaymentSource) {
            self.customer = customer
            self.paymentSource = paymentSource
        }
    }
}

extension ChargebeeContracts2.Customers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdatePaymentMethod: Hashable, Sendable, JSON.Coded {
        public var customer: Chargebee.Customer
        public var card: Chargebee.Card?

        @inline(never)
        public init(customer: Chargebee.Customer, card: Chargebee.Card? = nil) {
            self.customer = customer
            self.card = card
        }
    }
}

extension ChargebeeContracts2.Customers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts2.Customers.Reply.List.ListValue]
        public var nextOffset: String?

        public init(list: [ChargebeeContracts2.Customers.Reply.List.ListValue], nextOffset: String? = nil) {
            self.list = list
            self.nextOffset = nextOffset
        }
    }
}

extension ChargebeeContracts2.Customers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var customer: Chargebee.Customer
        public var card: Chargebee.Card?

        @inline(never)
        public init(customer: Chargebee.Customer, card: Chargebee.Card? = nil) {
            self.customer = customer
            self.card = card
        }
    }
}

extension ChargebeeContracts2.Customers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClearPersonalData: Hashable, Sendable, JSON.Coded {
        public var customer: Chargebee.Customer

        @inline(never)
        public init(customer: Chargebee.Customer) {
            self.customer = customer
        }
    }
}

extension ChargebeeContracts2.Customers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecordExcessPayment: Hashable, Sendable, JSON.Coded {
        public var customer: Chargebee.Customer
        public var transaction: Chargebee.Transaction

        @inline(never)
        public init(customer: Chargebee.Customer, transaction: Chargebee.Transaction) {
            self.customer = customer
            self.transaction = transaction
        }
    }
}

extension ChargebeeContracts2.Customers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendPaymentRequest: Hashable, Sendable, JSON.Coded {
        public var emailLogs: [Chargebee.EmailLog]

        public init(emailLogs: [Chargebee.EmailLog]) {
            self.emailLogs = emailLogs
        }
    }
}

extension ChargebeeContracts2.Customers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateHierarchySettings: Hashable, Sendable, JSON.Coded {
        public var customer: Chargebee.Customer

        @inline(never)
        public init(customer: Chargebee.Customer) {
            self.customer = customer
        }
    }
}

extension ChargebeeContracts2.Customers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateBillingInfo: Hashable, Sendable, JSON.Coded {
        public var customer: Chargebee.Customer
        public var card: Chargebee.Card?

        @inline(never)
        public init(customer: Chargebee.Customer, card: Chargebee.Card? = nil) {
            self.customer = customer
            self.card = card
        }
    }
}

extension ChargebeeContracts2.Customers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var customer: Chargebee.Customer
        public var card: Chargebee.Card?

        @inline(never)
        public init(customer: Chargebee.Customer, card: Chargebee.Card? = nil) {
            self.customer = customer
            self.card = card
        }
    }
}

extension ChargebeeContracts2.Customers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var customer: Chargebee.Customer
        public var card: Chargebee.Card?

        @inline(never)
        public init(customer: Chargebee.Customer, card: Chargebee.Card? = nil) {
            self.customer = customer
            self.card = card
        }
    }
}

extension ChargebeeContracts2.Customers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var customer: Chargebee.Customer
        public var card: Chargebee.Card?

        @inline(never)
        public init(customer: Chargebee.Customer, card: Chargebee.Card? = nil) {
            self.customer = customer
            self.card = card
        }
    }
}

extension ChargebeeContracts2.Customers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChangeBillingDate: Hashable, Sendable, JSON.Coded {
        public var customer: Chargebee.Customer

        @inline(never)
        public init(customer: Chargebee.Customer) {
            self.customer = customer
        }
    }
}

extension ChargebeeContracts2.Customers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddContact: Hashable, Sendable, JSON.Coded {
        public var customer: Chargebee.Customer
        public var card: Chargebee.Card?

        @inline(never)
        public init(customer: Chargebee.Customer, card: Chargebee.Card? = nil) {
            self.customer = customer
            self.card = card
        }
    }
}

extension ChargebeeContracts2.Customers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollectPayment: Hashable, Sendable, JSON.Coded {
        public var customer: Chargebee.Customer
        public var transaction: Chargebee.Transaction

        @inline(never)
        public init(customer: Chargebee.Customer, transaction: Chargebee.Transaction) {
            self.customer = customer
            self.transaction = transaction
        }
    }
}

extension ChargebeeContracts2.Customers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateContact: Hashable, Sendable, JSON.Coded {
        public var customer: Chargebee.Customer
        public var card: Chargebee.Card?

        @inline(never)
        public init(customer: Chargebee.Customer, card: Chargebee.Card? = nil) {
            self.customer = customer
            self.card = card
        }
    }
}

extension ChargebeeContracts2.Customers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CopyCard: Hashable, Sendable, JSON.Coded {
        public var thirdPartyPaymentMethod: Chargebee.ThirdPartyPaymentMethod

        public init(thirdPartyPaymentMethod: Chargebee.ThirdPartyPaymentMethod) {
            self.thirdPartyPaymentMethod = thirdPartyPaymentMethod
        }
    }
}

extension ChargebeeContracts2.Customers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SwitchGateway: Hashable, Sendable, JSON.Coded {
        public var customer: Chargebee.Customer
        public var card: Chargebee.Card

        @inline(never)
        public init(customer: Chargebee.Customer, card: Chargebee.Card) {
            self.customer = customer
            self.card = card
        }
    }
}

extension ChargebeeContracts2.Customers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteCard: Hashable, Sendable, JSON.Coded {
        public var customer: Chargebee.Customer

        @inline(never)
        public init(customer: Chargebee.Customer) {
            self.customer = customer
        }
    }
}

extension ChargebeeContracts2.Customers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreditCard: Hashable, Sendable, JSON.Coded {
        public var customer: Chargebee.Customer
        public var card: Chargebee.Card

        @inline(never)
        public init(customer: Chargebee.Customer, card: Chargebee.Card) {
            self.customer = customer
            self.card = card
        }
    }
}

extension ChargebeeContracts2.Customers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSubscriptionForItemsEstimate: Hashable, Sendable, JSON.Coded {
        public var estimate: Chargebee.Estimate

        @inline(never)
        public init(estimate: Chargebee.Estimate) {
            self.estimate = estimate
        }
    }
}

extension ChargebeeContracts2.Customers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSubscriptionQuoteForItems: Hashable, Sendable, JSON.Coded {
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

extension ChargebeeContracts2.Customers.Request.ImportForItemsHeaders {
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

extension ChargebeeContracts2.Customers.Request.ImportForItemsHeaders {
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

extension ChargebeeContracts2.Customers.Request.ImportForItems.AutoCollection {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.ImportForItems.Status {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.ImportForItems.ContractTerm.ActionAtTermEnd {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.ImportForItems.ContractTerm {
    public enum ActionAtTermEnd: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case renew
        case evergreen
        case cancel
        case renewOnce = "renew_once"
    }
}

extension ChargebeeContracts2.Customers.Request.ImportForItems.Transaction.PaymentMethod {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.ImportForItems.Transaction {
    public enum PaymentMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cash
        case check
        case bankTransfer = "bank_transfer"
        case other
        case custom
    }
}

extension ChargebeeContracts2.Customers.Request.ImportForItems.ShippingAddress.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.ImportForItems.ShippingAddress {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts2.Customers.Request.ImportForItems.SubscriptionItems.ChargeOnEvent {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.ImportForItems.SubscriptionItems {
    public enum ChargeOnEvent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case subscriptionCreation = "subscription_creation"
        case subscriptionTrialStart = "subscription_trial_start"
        case planActivation = "plan_activation"
        case subscriptionActivation = "subscription_activation"
        case contractTermination = "contract_termination"
    }
}

extension ChargebeeContracts2.Customers.Request.ImportForItems.Discounts.ApplyOn {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.ImportForItems.Discounts.DurationType {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.ImportForItems.Discounts.PeriodUnit {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.ImportForItems.Discounts {
    public enum ApplyOn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoiceAmount = "invoice_amount"
        case specificItemPrice = "specific_item_price"
    }
}

extension ChargebeeContracts2.Customers.Request.ImportForItems.Discounts {
    public enum DurationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case oneTime = "one_time"
        case forever
        case limitedPeriod = "limited_period"
    }
}

extension ChargebeeContracts2.Customers.Request.ImportForItems.Discounts {
    public enum PeriodUnit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
        case year
    }
}

extension ChargebeeContracts2.Customers.Request.ImportForItems.ItemTiers.PricingType {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.ImportForItems.ItemTiers {
    public enum PricingType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case perUnit = "per_unit"
        case flatFee = "flat_fee"
        case package
    }
}

extension ChargebeeContracts2.Customers.Request.ImportForItems {
    public enum AutoCollection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case on
        case off
    }
}

extension ChargebeeContracts2.Customers.Request.ImportForItems {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case future
        case inTrial = "in_trial"
        case active
        case nonRenewing = "non_renewing"
        case paused
        case cancelled
        case transferred
    }
}

extension ChargebeeContracts2.Customers.Request.ImportForItems {
    @Form(keys: .snake)
    public struct ContractTerm: Hashable, Sendable, Form.Coded {
        public var id: String?
        public var createdAt: Int64?
        public var contractStart: Int64?
        public var billingCycle: Int32?
        public var totalAmountRaised: Int64?
        public var totalAmountRaisedBeforeTax: Int64?
        public var actionAtTermEnd: ChargebeeContracts2.Customers.Request.ImportForItems.ContractTerm.ActionAtTermEnd?
        public var cancellationCutoffPeriod: Int32?

        public init(
            id: String? = nil,
            createdAt: Int64? = nil,
            contractStart: Int64? = nil,
            billingCycle: Int32? = nil,
            totalAmountRaised: Int64? = nil,
            totalAmountRaisedBeforeTax: Int64? = nil,
            actionAtTermEnd: ChargebeeContracts2.Customers.Request.ImportForItems.ContractTerm.ActionAtTermEnd? = nil,
            cancellationCutoffPeriod: Int32? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.contractStart = contractStart
            self.billingCycle = billingCycle
            self.totalAmountRaised = totalAmountRaised
            self.totalAmountRaisedBeforeTax = totalAmountRaisedBeforeTax
            self.actionAtTermEnd = actionAtTermEnd
            self.cancellationCutoffPeriod = cancellationCutoffPeriod
        }
    }
}

extension ChargebeeContracts2.Customers.Request.ImportForItems {
    @Form(keys: .snake)
    public struct Transaction: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var paymentMethod: ChargebeeContracts2.Customers.Request.ImportForItems.Transaction.PaymentMethod?
        public var referenceNumber: String?
        public var date: Int64?

        public init(amount: Int64? = nil, paymentMethod: ChargebeeContracts2.Customers.Request.ImportForItems.Transaction.PaymentMethod? = nil, referenceNumber: String? = nil, date: Int64? = nil) {
            self.amount = amount
            self.paymentMethod = paymentMethod
            self.referenceNumber = referenceNumber
            self.date = date
        }
    }
}

extension ChargebeeContracts2.Customers.Request.ImportForItems {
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
        public var validationStatus: ChargebeeContracts2.Customers.Request.ImportForItems.ShippingAddress.ValidationStatus?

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
            validationStatus: ChargebeeContracts2.Customers.Request.ImportForItems.ShippingAddress.ValidationStatus? = nil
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

extension ChargebeeContracts2.Customers.Request.ImportForItems {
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
        public var chargeOnEvent: [ChargebeeContracts2.Customers.Request.ImportForItems.SubscriptionItems.ChargeOnEvent]?
        public var chargeOnce: [Bool]?
        public var description: [String]?

        public init(
            itemPriceId: [String],
            quantity: [Int32]? = nil,
            quantityInDecimal: [String]? = nil,
            unitPrice: [Int64]? = nil,
            unitPriceInDecimal: [String]? = nil,
            billingCycles: [Int32]? = nil,
            trialEnd: [Int64]? = nil,
            servicePeriodDays: [Int32]? = nil,
            chargeOnEvent: [ChargebeeContracts2.Customers.Request.ImportForItems.SubscriptionItems.ChargeOnEvent]? = nil,
            chargeOnce: [Bool]? = nil,
            description: [String]? = nil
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
        }
    }
}

extension ChargebeeContracts2.Customers.Request.ImportForItems {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var durationType: [ChargebeeContracts2.Customers.Request.ImportForItems.Discounts.DurationType]
        public var applyOn: [ChargebeeContracts2.Customers.Request.ImportForItems.Discounts.ApplyOn]?
        public var percentage: [Double]?
        public var amount: [Int64]?
        public var period: [Int32]?
        public var periodUnit: [ChargebeeContracts2.Customers.Request.ImportForItems.Discounts.PeriodUnit]?
        public var includedInMrr: [Bool]?
        public var itemPriceId: [String]?
        public var quantity: [Int32]?
        public var description: [String]?

        public init(
            durationType: [ChargebeeContracts2.Customers.Request.ImportForItems.Discounts.DurationType],
            applyOn: [ChargebeeContracts2.Customers.Request.ImportForItems.Discounts.ApplyOn]? = nil,
            percentage: [Double]? = nil,
            amount: [Int64]? = nil,
            period: [Int32]? = nil,
            periodUnit: [ChargebeeContracts2.Customers.Request.ImportForItems.Discounts.PeriodUnit]? = nil,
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

extension ChargebeeContracts2.Customers.Request.ImportForItems {
    @Form(keys: .snake)
    public struct ChargedItems: Hashable, Sendable, Form.Coded {
        public var itemPriceId: [String]?
        public var lastChargedAt: [Int64]?

        public init(itemPriceId: [String]? = nil, lastChargedAt: [Int64]? = nil) {
            self.itemPriceId = itemPriceId
            self.lastChargedAt = lastChargedAt
        }
    }
}

extension ChargebeeContracts2.Customers.Request.ImportForItems {
    @Form(keys: .snake)
    public struct ItemTiers: Hashable, Sendable, Form.Coded {
        public var itemPriceId: [String]?
        public var startingUnit: [Int32]?
        public var endingUnit: [Int32]?
        public var price: [Int64]?
        public var startingUnitInDecimal: [String]?
        public var endingUnitInDecimal: [String]?
        public var priceInDecimal: [String]?
        public var pricingType: [ChargebeeContracts2.Customers.Request.ImportForItems.ItemTiers.PricingType]?
        public var packageSize: [Int32]?

        public init(
            itemPriceId: [String]? = nil,
            startingUnit: [Int32]? = nil,
            endingUnit: [Int32]? = nil,
            price: [Int64]? = nil,
            startingUnitInDecimal: [String]? = nil,
            endingUnitInDecimal: [String]? = nil,
            priceInDecimal: [String]? = nil,
            pricingType: [ChargebeeContracts2.Customers.Request.ImportForItems.ItemTiers.PricingType]? = nil,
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

extension ChargebeeContracts2.Customers.Request.SubscriptionForItemsHeaders {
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

extension ChargebeeContracts2.Customers.Request.SubscriptionForItemsHeaders {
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

extension ChargebeeContracts2.Customers.Request.SubscriptionForItems.AutoCollection {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.SubscriptionForItems.BillingAlignmentMode {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.SubscriptionForItems.OfflinePaymentMethod {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.SubscriptionForItems.FreePeriodUnit {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.SubscriptionForItems.TrialEndAction {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.SubscriptionForItems.PaymentInitiator {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.SubscriptionForItems.ShippingAddress.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.SubscriptionForItems.ShippingAddress {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts2.Customers.Request.SubscriptionForItems.PaymentIntent.PaymentMethodType {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.SubscriptionForItems.PaymentIntent {
    public enum PaymentMethodType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case card
        case ideal
        case sofort
        case bancontact
        case googlePay = "google_pay"
        case dotpay
        case giropay
        case applePay = "apple_pay"
        case upi
        case netbankingEmandates = "netbanking_emandates"
        case paypalExpressCheckout = "paypal_express_checkout"
        case directDebit = "direct_debit"
        case boleto
        case venmo
        case amazonPayments = "amazon_payments"
        case payTo = "pay_to"
        case fasterPayments = "faster_payments"
        case sepaInstantTransfer = "sepa_instant_transfer"
        case klarnaPayNow = "klarna_pay_now"
        case onlineBankingPoland = "online_banking_poland"
        case payconiqByBancontact = "payconiq_by_bancontact"
        case electronicPaymentStandard = "electronic_payment_standard"
        case kbcPaymentButton = "kbc_payment_button"
        case payByBank = "pay_by_bank"
        case trustly
        case stablecoin
        case kakaoPay = "kakao_pay"
        case naverPay = "naver_pay"
        case revolutPay = "revolut_pay"
        case cashAppPay = "cash_app_pay"
        case wechatPay = "wechat_pay"
        case alipay
        case twint
        case goPay = "go_pay"
        case grabPay = "grab_pay"
        case payCo = "pay_co"
        case afterPay = "after_pay"
        case swish
        case payme
        case pix
        case klarna
        case alipayHk = "alipay_hk"
        case paypay
        case gcash
        case southKoreanCards = "south_korean_cards"
        case paynow
        case bizum
        case promptpay
        case dana
        case touchNGo = "touch_n_go"
        case tamara
        case qpay
        case ovo
        case momo
        case mercadoPago = "mercado_pago"
        case nequi
        case nupay
        case picpay
        case thaiQr = "thai_qr"
        case blik
        case fpx
        case wero
        case p24
        case affirmPay = "affirm_pay"
        case rakutenPay = "rakuten_pay"
    }
}

extension ChargebeeContracts2.Customers.Request.SubscriptionForItems.ContractTerm.ActionAtTermEnd {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.SubscriptionForItems.ContractTerm {
    public enum ActionAtTermEnd: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case renew
        case evergreen
        case cancel
    }
}

extension ChargebeeContracts2.Customers.Request.SubscriptionForItems.SubscriptionItems.ChargeOnEvent {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.SubscriptionForItems.SubscriptionItems.ChargeOnOption {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.SubscriptionForItems.SubscriptionItems.UsageAccumulationResetFrequency {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.SubscriptionForItems.SubscriptionItems {
    public enum ChargeOnEvent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case subscriptionCreation = "subscription_creation"
        case subscriptionTrialStart = "subscription_trial_start"
        case planActivation = "plan_activation"
        case subscriptionActivation = "subscription_activation"
        case contractTermination = "contract_termination"
    }
}

extension ChargebeeContracts2.Customers.Request.SubscriptionForItems.SubscriptionItems {
    public enum ChargeOnOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case immediately
        case onEvent = "on_event"
    }
}

extension ChargebeeContracts2.Customers.Request.SubscriptionForItems.SubscriptionItems {
    public enum UsageAccumulationResetFrequency: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case never
        case subscriptionBillingFrequency = "subscription_billing_frequency"
    }
}

extension ChargebeeContracts2.Customers.Request.SubscriptionForItems.Discounts.ApplyOn {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.SubscriptionForItems.Discounts.DurationType {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.SubscriptionForItems.Discounts.PeriodUnit {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.SubscriptionForItems.Discounts {
    public enum ApplyOn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoiceAmount = "invoice_amount"
        case specificItemPrice = "specific_item_price"
    }
}

extension ChargebeeContracts2.Customers.Request.SubscriptionForItems.Discounts {
    public enum DurationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case oneTime = "one_time"
        case forever
        case limitedPeriod = "limited_period"
    }
}

extension ChargebeeContracts2.Customers.Request.SubscriptionForItems.Discounts {
    public enum PeriodUnit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
        case year
    }
}

extension ChargebeeContracts2.Customers.Request.SubscriptionForItems.ItemTiers.PricingType {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.SubscriptionForItems.ItemTiers {
    public enum PricingType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case perUnit = "per_unit"
        case flatFee = "flat_fee"
        case package
    }
}

extension ChargebeeContracts2.Customers.Request.SubscriptionForItems {
    public enum AutoCollection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case on
        case off
    }
}

extension ChargebeeContracts2.Customers.Request.SubscriptionForItems {
    public enum BillingAlignmentMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case immediate
        case delayed
    }
}

extension ChargebeeContracts2.Customers.Request.SubscriptionForItems {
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

extension ChargebeeContracts2.Customers.Request.SubscriptionForItems {
    public enum FreePeriodUnit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
        case year
    }
}

extension ChargebeeContracts2.Customers.Request.SubscriptionForItems {
    public enum TrialEndAction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case siteDefault = "site_default"
        case planDefault = "plan_default"
        case activateSubscription = "activate_subscription"
        case cancelSubscription = "cancel_subscription"
    }
}

extension ChargebeeContracts2.Customers.Request.SubscriptionForItems {
    public enum PaymentInitiator: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case customer
        case merchant
    }
}

extension ChargebeeContracts2.Customers.Request.SubscriptionForItems {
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
        public var validationStatus: ChargebeeContracts2.Customers.Request.SubscriptionForItems.ShippingAddress.ValidationStatus?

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
            validationStatus: ChargebeeContracts2.Customers.Request.SubscriptionForItems.ShippingAddress.ValidationStatus? = nil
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

extension ChargebeeContracts2.Customers.Request.SubscriptionForItems {
    @Form(keys: .snake)
    public struct StatementDescriptor: Hashable, Sendable, Form.Coded {
        public var descriptor: String?

        public init(descriptor: String? = nil) {
            self.descriptor = descriptor
        }
    }
}

extension ChargebeeContracts2.Customers.Request.SubscriptionForItems {
    @Form(keys: .snake)
    public struct PaymentIntent: Hashable, Sendable, Form.Coded {
        public var id: String?
        public var gatewayAccountId: String?
        public var gwToken: String?
        public var paymentMethodType: ChargebeeContracts2.Customers.Request.SubscriptionForItems.PaymentIntent.PaymentMethodType?
        public var referenceId: String?
        public var additionalInformation: String?

        public init(
            id: String? = nil,
            gatewayAccountId: String? = nil,
            gwToken: String? = nil,
            paymentMethodType: ChargebeeContracts2.Customers.Request.SubscriptionForItems.PaymentIntent.PaymentMethodType? = nil,
            referenceId: String? = nil,
            additionalInformation: String? = nil
        ) {
            self.id = id
            self.gatewayAccountId = gatewayAccountId
            self.gwToken = gwToken
            self.paymentMethodType = paymentMethodType
            self.referenceId = referenceId
            self.additionalInformation = additionalInformation
        }
    }
}

extension ChargebeeContracts2.Customers.Request.SubscriptionForItems {
    @Form(keys: .snake)
    public struct ContractTerm: Hashable, Sendable, Form.Coded {
        public var actionAtTermEnd: ChargebeeContracts2.Customers.Request.SubscriptionForItems.ContractTerm.ActionAtTermEnd?
        public var cancellationCutoffPeriod: Int32?

        public init(actionAtTermEnd: ChargebeeContracts2.Customers.Request.SubscriptionForItems.ContractTerm.ActionAtTermEnd? = nil, cancellationCutoffPeriod: Int32? = nil) {
            self.actionAtTermEnd = actionAtTermEnd
            self.cancellationCutoffPeriod = cancellationCutoffPeriod
        }
    }
}

extension ChargebeeContracts2.Customers.Request.SubscriptionForItems {
    @Form(keys: .snake)
    public struct BillingOverride: Hashable, Sendable, Form.Coded {
        public var maxExcessPaymentUsage: Int64?
        public var maxRefundableCreditsUsage: Int64?

        public init(maxExcessPaymentUsage: Int64? = nil, maxRefundableCreditsUsage: Int64? = nil) {
            self.maxExcessPaymentUsage = maxExcessPaymentUsage
            self.maxRefundableCreditsUsage = maxRefundableCreditsUsage
        }
    }
}

extension ChargebeeContracts2.Customers.Request.SubscriptionForItems {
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
        public var chargeOnEvent: [ChargebeeContracts2.Customers.Request.SubscriptionForItems.SubscriptionItems.ChargeOnEvent]?
        public var chargeOnce: [Bool]?
        public var description: [String]?
        public var chargeOnOption: [ChargebeeContracts2.Customers.Request.SubscriptionForItems.SubscriptionItems.ChargeOnOption]?
        public var usageAccumulationResetFrequency: [ChargebeeContracts2.Customers.Request.SubscriptionForItems.SubscriptionItems.UsageAccumulationResetFrequency]?

        public init(
            itemPriceId: [String],
            quantity: [Int32]? = nil,
            quantityInDecimal: [String]? = nil,
            unitPrice: [Int64]? = nil,
            unitPriceInDecimal: [String]? = nil,
            billingCycles: [Int32]? = nil,
            trialEnd: [Int64]? = nil,
            servicePeriodDays: [Int32]? = nil,
            chargeOnEvent: [ChargebeeContracts2.Customers.Request.SubscriptionForItems.SubscriptionItems.ChargeOnEvent]? = nil,
            chargeOnce: [Bool]? = nil,
            description: [String]? = nil,
            chargeOnOption: [ChargebeeContracts2.Customers.Request.SubscriptionForItems.SubscriptionItems.ChargeOnOption]? = nil,
            usageAccumulationResetFrequency: [ChargebeeContracts2.Customers.Request.SubscriptionForItems.SubscriptionItems.UsageAccumulationResetFrequency]? = nil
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
            self.usageAccumulationResetFrequency = usageAccumulationResetFrequency
        }
    }
}

extension ChargebeeContracts2.Customers.Request.SubscriptionForItems {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var durationType: [ChargebeeContracts2.Customers.Request.SubscriptionForItems.Discounts.DurationType]
        public var applyOn: [ChargebeeContracts2.Customers.Request.SubscriptionForItems.Discounts.ApplyOn]?
        public var percentage: [Double]?
        public var amount: [Int64]?
        public var period: [Int32]?
        public var periodUnit: [ChargebeeContracts2.Customers.Request.SubscriptionForItems.Discounts.PeriodUnit]?
        public var includedInMrr: [Bool]?
        public var itemPriceId: [String]?
        public var quantity: [Int32]?
        public var description: [String]?

        public init(
            durationType: [ChargebeeContracts2.Customers.Request.SubscriptionForItems.Discounts.DurationType],
            applyOn: [ChargebeeContracts2.Customers.Request.SubscriptionForItems.Discounts.ApplyOn]? = nil,
            percentage: [Double]? = nil,
            amount: [Int64]? = nil,
            period: [Int32]? = nil,
            periodUnit: [ChargebeeContracts2.Customers.Request.SubscriptionForItems.Discounts.PeriodUnit]? = nil,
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

extension ChargebeeContracts2.Customers.Request.SubscriptionForItems {
    @Form(keys: .snake)
    public struct ItemTiers: Hashable, Sendable, Form.Coded {
        public var itemPriceId: [String]?
        public var startingUnit: [Int32]?
        public var endingUnit: [Int32]?
        public var price: [Int64]?
        public var startingUnitInDecimal: [String]?
        public var endingUnitInDecimal: [String]?
        public var priceInDecimal: [String]?
        public var pricingType: [ChargebeeContracts2.Customers.Request.SubscriptionForItems.ItemTiers.PricingType]?
        public var packageSize: [Int32]?

        public init(
            itemPriceId: [String]? = nil,
            startingUnit: [Int32]? = nil,
            endingUnit: [Int32]? = nil,
            price: [Int64]? = nil,
            startingUnitInDecimal: [String]? = nil,
            endingUnitInDecimal: [String]? = nil,
            priceInDecimal: [String]? = nil,
            pricingType: [ChargebeeContracts2.Customers.Request.SubscriptionForItems.ItemTiers.PricingType]? = nil,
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

extension ChargebeeContracts2.Customers.Request.RelationshipsHeaders {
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

extension ChargebeeContracts2.Customers.Request.RelationshipsHeaders {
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

extension ChargebeeContracts2.Customers.Request.Relationships.ParentAccountAccess.PortalEditChildSubscriptions {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.Relationships.ParentAccountAccess.PortalDownloadChildInvoices {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.Relationships.ParentAccountAccess {
    public enum PortalEditChildSubscriptions: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case yes
        case viewOnly = "view_only"
        case no
    }
}

extension ChargebeeContracts2.Customers.Request.Relationships.ParentAccountAccess {
    public enum PortalDownloadChildInvoices: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case yes
        case viewOnly = "view_only"
        case no
    }
}

extension ChargebeeContracts2.Customers.Request.Relationships.ChildAccountAccess.PortalEditSubscriptions {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.Relationships.ChildAccountAccess.PortalDownloadInvoices {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.Relationships.ChildAccountAccess {
    public enum PortalEditSubscriptions: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case yes
        case viewOnly = "view_only"
    }
}

extension ChargebeeContracts2.Customers.Request.Relationships.ChildAccountAccess {
    public enum PortalDownloadInvoices: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case yes
        case viewOnly = "view_only"
        case no
    }
}

extension ChargebeeContracts2.Customers.Request.Relationships {
    @Form(keys: .snake)
    public struct ParentAccountAccess: Hashable, Sendable, Form.Coded {
        public var portalEditChildSubscriptions: ChargebeeContracts2.Customers.Request.Relationships.ParentAccountAccess.PortalEditChildSubscriptions?
        public var portalDownloadChildInvoices: ChargebeeContracts2.Customers.Request.Relationships.ParentAccountAccess.PortalDownloadChildInvoices?
        public var sendSubscriptionEmails: Bool?
        public var sendPaymentEmails: Bool?
        public var sendInvoiceEmails: Bool?

        public init(
            portalEditChildSubscriptions: ChargebeeContracts2.Customers.Request.Relationships.ParentAccountAccess.PortalEditChildSubscriptions? = nil,
            portalDownloadChildInvoices: ChargebeeContracts2.Customers.Request.Relationships.ParentAccountAccess.PortalDownloadChildInvoices? = nil,
            sendSubscriptionEmails: Bool? = nil,
            sendPaymentEmails: Bool? = nil,
            sendInvoiceEmails: Bool? = nil
        ) {
            self.portalEditChildSubscriptions = portalEditChildSubscriptions
            self.portalDownloadChildInvoices = portalDownloadChildInvoices
            self.sendSubscriptionEmails = sendSubscriptionEmails
            self.sendPaymentEmails = sendPaymentEmails
            self.sendInvoiceEmails = sendInvoiceEmails
        }
    }
}

extension ChargebeeContracts2.Customers.Request.Relationships {
    @Form(keys: .snake)
    public struct ChildAccountAccess: Hashable, Sendable, Form.Coded {
        public var portalEditSubscriptions: ChargebeeContracts2.Customers.Request.Relationships.ChildAccountAccess.PortalEditSubscriptions?
        public var portalDownloadInvoices: ChargebeeContracts2.Customers.Request.Relationships.ChildAccountAccess.PortalDownloadInvoices?
        public var sendSubscriptionEmails: Bool?
        public var sendPaymentEmails: Bool?
        public var sendInvoiceEmails: Bool?

        public init(
            portalEditSubscriptions: ChargebeeContracts2.Customers.Request.Relationships.ChildAccountAccess.PortalEditSubscriptions? = nil,
            portalDownloadInvoices: ChargebeeContracts2.Customers.Request.Relationships.ChildAccountAccess.PortalDownloadInvoices? = nil,
            sendSubscriptionEmails: Bool? = nil,
            sendPaymentEmails: Bool? = nil,
            sendInvoiceEmails: Bool? = nil
        ) {
            self.portalEditSubscriptions = portalEditSubscriptions
            self.portalDownloadInvoices = portalDownloadInvoices
            self.sendSubscriptionEmails = sendSubscriptionEmails
            self.sendPaymentEmails = sendPaymentEmails
            self.sendInvoiceEmails = sendInvoiceEmails
        }
    }
}

extension ChargebeeContracts2.Customers.Request.DeleteRelationshipHeaders {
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

extension ChargebeeContracts2.Customers.Request.DeleteRelationshipHeaders {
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

extension ChargebeeContracts2.Customers.Request.DeleteContactHeaders {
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

extension ChargebeeContracts2.Customers.Request.DeleteContactHeaders {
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

extension ChargebeeContracts2.Customers.Request.DeleteContact {
    @Form(keys: .snake)
    public struct Contact: Hashable, Sendable, Form.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension ChargebeeContracts2.Customers.Request.AssignPaymentRoleHeaders {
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

extension ChargebeeContracts2.Customers.Request.AssignPaymentRoleHeaders {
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

extension ChargebeeContracts2.Customers.Request.AssignPaymentRole.Role {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.AssignPaymentRole {
    public enum Role: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case primary
        case backup
        case none
    }
}

extension ChargebeeContracts2.Customers.Request.UpdatePaymentMethodHeaders {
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

extension ChargebeeContracts2.Customers.Request.UpdatePaymentMethodHeaders {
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

extension ChargebeeContracts2.Customers.Request.UpdatePaymentMethod.PaymentMethod.TypeValue {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.UpdatePaymentMethod.PaymentMethod {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case card
        case paypalExpressCheckout = "paypal_express_checkout"
        case amazonPayments = "amazon_payments"
        case directDebit = "direct_debit"
        case generic
        case alipay
        case unionpay
        case wechatPay = "wechat_pay"
        case ideal
        case googlePay = "google_pay"
        case sofort
        case bancontact
        case giropay
        case dotpay
        case upi
        case netbankingEmandates = "netbanking_emandates"
        case venmo
        case payTo = "pay_to"
        case fasterPayments = "faster_payments"
        case sepaInstantTransfer = "sepa_instant_transfer"
        case automatedBankTransfer = "automated_bank_transfer"
        case klarnaPayNow = "klarna_pay_now"
        case onlineBankingPoland = "online_banking_poland"
        case payconiqByBancontact = "payconiq_by_bancontact"
        case electronicPaymentStandard = "electronic_payment_standard"
        case kbcPaymentButton = "kbc_payment_button"
        case payByBank = "pay_by_bank"
        case trustly
        case stablecoin
        case kakaoPay = "kakao_pay"
        case naverPay = "naver_pay"
        case revolutPay = "revolut_pay"
        case cashAppPay = "cash_app_pay"
        case twint
        case goPay = "go_pay"
        case grabPay = "grab_pay"
        case payCo = "pay_co"
        case afterPay = "after_pay"
        case swish
        case payme
        case pix
        case klarna
        case alipayHk = "alipay_hk"
        case paypay
        case gcash
        case southKoreanCards = "south_korean_cards"
        case paynow
        case bizum
        case promptpay
        case dana
        case touchNGo = "touch_n_go"
        case tamara
        case qpay
        case ovo
        case momo
        case mercadoPago = "mercado_pago"
        case nequi
        case nupay
        case picpay
        case thaiQr = "thai_qr"
        case blik
        case fpx
        case wero
        case p24
        case affirmPay = "affirm_pay"
        case rakutenPay = "rakuten_pay"
    }
}

extension ChargebeeContracts2.Customers.Request.UpdatePaymentMethod {
    @Form(keys: .snake)
    public struct PaymentMethod: Hashable, Sendable, Form.Coded {
        public var type: ChargebeeContracts2.Customers.Request.UpdatePaymentMethod.PaymentMethod.TypeValue
        public var gatewayAccountId: String?
        public var referenceId: String?
        public var tmpToken: String?
        public var issuingCountry: String?
        public var additionalInformation: String?

        public init(
            type: ChargebeeContracts2.Customers.Request.UpdatePaymentMethod.PaymentMethod.TypeValue,
            gatewayAccountId: String? = nil,
            referenceId: String? = nil,
            tmpToken: String? = nil,
            issuingCountry: String? = nil,
            additionalInformation: String? = nil
        ) {
            self.type = type
            self.gatewayAccountId = gatewayAccountId
            self.referenceId = referenceId
            self.tmpToken = tmpToken
            self.issuingCountry = issuingCountry
            self.additionalInformation = additionalInformation
        }
    }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.FirstName.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.FirstName {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.LastName.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.LastName {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.Email.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.Email {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.Company.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.Company {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.Phone.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.Phone {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.AutoCollection.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.AutoCollection.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.AutoCollection.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.AutoCollection.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.AutoCollection {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case on
        case off
    }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.AutoCollection {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case on
        case off
    }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.AutoCollection {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case on
        case off
    }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.AutoCollection {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case on
        case off
    }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.Taxability.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.Taxability.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.Taxability.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.Taxability.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.Taxability {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case taxable
        case exempt
        case zeroRated = "zero_rated"
    }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.Taxability {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case taxable
        case exempt
        case zeroRated = "zero_rated"
    }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.Taxability {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case taxable
        case exempt
        case zeroRated = "zero_rated"
    }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.Taxability {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case taxable
        case exempt
        case zeroRated = "zero_rated"
    }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.OfflinePaymentMethod.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.OfflinePaymentMethod.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.OfflinePaymentMethod.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.OfflinePaymentMethod.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.OfflinePaymentMethod {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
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

extension ChargebeeContracts2.Customers.Request.ListQuery.OfflinePaymentMethod {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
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

extension ChargebeeContracts2.Customers.Request.ListQuery.OfflinePaymentMethod {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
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

extension ChargebeeContracts2.Customers.Request.ListQuery.OfflinePaymentMethod {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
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

extension ChargebeeContracts2.Customers.Request.ListQuery.AutoCloseInvoices.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.AutoCloseInvoices {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.Channel.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.Channel.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.Channel.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.Channel.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.Channel {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.Channel {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.Channel {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.Channel {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.SortBy.Asc {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.SortBy.Desc {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.SortBy {
    public enum Asc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.SortBy {
    public enum Desc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.Relationship {
    @Form(keys: .snake)
    public struct ParentId: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
        }
    }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.Relationship {
    @Form(keys: .snake)
    public struct PaymentOwnerId: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
        }
    }
}

extension ChargebeeContracts2.Customers.Request.ListQuery.Relationship {
    @Form(keys: .snake)
    public struct InvoiceOwnerId: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
        }
    }
}

extension ChargebeeContracts2.Customers.Request.ListQuery {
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

extension ChargebeeContracts2.Customers.Request.ListQuery {
    @Form(keys: .snake)
    public struct FirstName: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var isPresent: ChargebeeContracts2.Customers.Request.ListQuery.FirstName.IsPresent?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil, isPresent: ChargebeeContracts2.Customers.Request.ListQuery.FirstName.IsPresent? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
            self.isPresent = isPresent
        }
    }
}

extension ChargebeeContracts2.Customers.Request.ListQuery {
    @Form(keys: .snake)
    public struct LastName: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var isPresent: ChargebeeContracts2.Customers.Request.ListQuery.LastName.IsPresent?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil, isPresent: ChargebeeContracts2.Customers.Request.ListQuery.LastName.IsPresent? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
            self.isPresent = isPresent
        }
    }
}

extension ChargebeeContracts2.Customers.Request.ListQuery {
    @Form(keys: .snake)
    public struct Email: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var isPresent: ChargebeeContracts2.Customers.Request.ListQuery.Email.IsPresent?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil, isPresent: ChargebeeContracts2.Customers.Request.ListQuery.Email.IsPresent? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
            self.isPresent = isPresent
        }
    }
}

extension ChargebeeContracts2.Customers.Request.ListQuery {
    @Form(keys: .snake)
    public struct Company: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var isPresent: ChargebeeContracts2.Customers.Request.ListQuery.Company.IsPresent?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil, isPresent: ChargebeeContracts2.Customers.Request.ListQuery.Company.IsPresent? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
            self.isPresent = isPresent
        }
    }
}

extension ChargebeeContracts2.Customers.Request.ListQuery {
    @Form(keys: .snake)
    public struct Phone: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var isPresent: ChargebeeContracts2.Customers.Request.ListQuery.Phone.IsPresent?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil, isPresent: ChargebeeContracts2.Customers.Request.ListQuery.Phone.IsPresent? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
            self.isPresent = isPresent
        }
    }
}

extension ChargebeeContracts2.Customers.Request.ListQuery {
    @Form(keys: .snake)
    public struct AutoCollection: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts2.Customers.Request.ListQuery.AutoCollection.Is?
        public var isNot: ChargebeeContracts2.Customers.Request.ListQuery.AutoCollection.IsNot?
        public var `in`: ChargebeeContracts2.Customers.Request.ListQuery.AutoCollection.In?
        public var notIn: ChargebeeContracts2.Customers.Request.ListQuery.AutoCollection.NotIn?

        public init(
            is: ChargebeeContracts2.Customers.Request.ListQuery.AutoCollection.Is? = nil,
            isNot: ChargebeeContracts2.Customers.Request.ListQuery.AutoCollection.IsNot? = nil,
            in: ChargebeeContracts2.Customers.Request.ListQuery.AutoCollection.In? = nil,
            notIn: ChargebeeContracts2.Customers.Request.ListQuery.AutoCollection.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts2.Customers.Request.ListQuery {
    @Form(keys: .snake)
    public struct Taxability: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts2.Customers.Request.ListQuery.Taxability.Is?
        public var isNot: ChargebeeContracts2.Customers.Request.ListQuery.Taxability.IsNot?
        public var `in`: ChargebeeContracts2.Customers.Request.ListQuery.Taxability.In?
        public var notIn: ChargebeeContracts2.Customers.Request.ListQuery.Taxability.NotIn?

        public init(
            is: ChargebeeContracts2.Customers.Request.ListQuery.Taxability.Is? = nil,
            isNot: ChargebeeContracts2.Customers.Request.ListQuery.Taxability.IsNot? = nil,
            in: ChargebeeContracts2.Customers.Request.ListQuery.Taxability.In? = nil,
            notIn: ChargebeeContracts2.Customers.Request.ListQuery.Taxability.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts2.Customers.Request.ListQuery {
    @Form(keys: .snake)
    public struct CreatedAt: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts2.Customers.Request.ListQuery {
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

extension ChargebeeContracts2.Customers.Request.ListQuery {
    @Form(keys: .snake)
    public struct OfflinePaymentMethod: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts2.Customers.Request.ListQuery.OfflinePaymentMethod.Is?
        public var isNot: ChargebeeContracts2.Customers.Request.ListQuery.OfflinePaymentMethod.IsNot?
        public var `in`: ChargebeeContracts2.Customers.Request.ListQuery.OfflinePaymentMethod.In?
        public var notIn: ChargebeeContracts2.Customers.Request.ListQuery.OfflinePaymentMethod.NotIn?

        public init(
            is: ChargebeeContracts2.Customers.Request.ListQuery.OfflinePaymentMethod.Is? = nil,
            isNot: ChargebeeContracts2.Customers.Request.ListQuery.OfflinePaymentMethod.IsNot? = nil,
            in: ChargebeeContracts2.Customers.Request.ListQuery.OfflinePaymentMethod.In? = nil,
            notIn: ChargebeeContracts2.Customers.Request.ListQuery.OfflinePaymentMethod.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts2.Customers.Request.ListQuery {
    @Form(keys: .snake)
    public struct AutoCloseInvoices: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts2.Customers.Request.ListQuery.AutoCloseInvoices.Is?

        public init(is: ChargebeeContracts2.Customers.Request.ListQuery.AutoCloseInvoices.Is? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts2.Customers.Request.ListQuery {
    @Form(keys: .snake)
    public struct Channel: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts2.Customers.Request.ListQuery.Channel.Is?
        public var isNot: ChargebeeContracts2.Customers.Request.ListQuery.Channel.IsNot?
        public var `in`: ChargebeeContracts2.Customers.Request.ListQuery.Channel.In?
        public var notIn: ChargebeeContracts2.Customers.Request.ListQuery.Channel.NotIn?

        public init(
            is: ChargebeeContracts2.Customers.Request.ListQuery.Channel.Is? = nil,
            isNot: ChargebeeContracts2.Customers.Request.ListQuery.Channel.IsNot? = nil,
            in: ChargebeeContracts2.Customers.Request.ListQuery.Channel.In? = nil,
            notIn: ChargebeeContracts2.Customers.Request.ListQuery.Channel.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts2.Customers.Request.ListQuery {
    @Form(keys: .snake)
    public struct BusinessEntityId: Hashable, Sendable, Form.Coded {
        public var `is`: String?

        public init(is: String? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts2.Customers.Request.ListQuery {
    @Form(keys: .snake)
    public struct SortBy: Hashable, Sendable, Form.Coded {
        public var asc: ChargebeeContracts2.Customers.Request.ListQuery.SortBy.Asc?
        public var desc: ChargebeeContracts2.Customers.Request.ListQuery.SortBy.Desc?
        @Remaining
        public var additional: [String: String]

        public init(
            asc: ChargebeeContracts2.Customers.Request.ListQuery.SortBy.Asc? = nil,
            desc: ChargebeeContracts2.Customers.Request.ListQuery.SortBy.Desc? = nil,
            additional: [String: String] = [:]
        ) {
            self.asc = asc
            self.desc = desc
            self.additional = additional
        }
    }
}

extension ChargebeeContracts2.Customers.Request.ListQuery {
    @Form(keys: .snake)
    public struct Relationship: Hashable, Sendable, Form.Coded {
        public var parentId: ChargebeeContracts2.Customers.Request.ListQuery.Relationship.ParentId?
        public var paymentOwnerId: ChargebeeContracts2.Customers.Request.ListQuery.Relationship.PaymentOwnerId?
        public var invoiceOwnerId: ChargebeeContracts2.Customers.Request.ListQuery.Relationship.InvoiceOwnerId?

        public init(
            parentId: ChargebeeContracts2.Customers.Request.ListQuery.Relationship.ParentId? = nil,
            paymentOwnerId: ChargebeeContracts2.Customers.Request.ListQuery.Relationship.PaymentOwnerId? = nil,
            invoiceOwnerId: ChargebeeContracts2.Customers.Request.ListQuery.Relationship.InvoiceOwnerId? = nil
        ) {
            self.parentId = parentId
            self.paymentOwnerId = paymentOwnerId
            self.invoiceOwnerId = invoiceOwnerId
        }
    }
}

extension ChargebeeContracts2.Customers.Request.ListHeaders {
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

extension ChargebeeContracts2.Customers.Request.ListHeaders {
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

extension ChargebeeContracts2.Customers.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListValue: Hashable, Sendable, JSON.Coded {
        public var customer: Chargebee.Customer
        public var card: Chargebee.Card?

        @inline(never)
        public init(customer: Chargebee.Customer, card: Chargebee.Card? = nil) {
            self.customer = customer
            self.card = card
        }
    }
}

extension ChargebeeContracts2.Customers.Request.CreateHeaders {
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

extension ChargebeeContracts2.Customers.Request.CreateHeaders {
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

extension ChargebeeContracts2.Customers.Request.Create.AutoCollection {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.Create.EinvoicingMethod {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.Create.Taxability {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.Create.CustomerType {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.Create.TaxjarExemptionCategory {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.Create.EntityCode {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.Create.OfflinePaymentMethod {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.Create.Card.PreferredScheme {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.Create.Card {
    public enum PreferredScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cartesBancaires = "cartes_bancaires"
        case mastercard
        case visa
        case dankort
    }
}

extension ChargebeeContracts2.Customers.Request.Create.BankAccount.AccountType {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.Create.BankAccount.AccountHolderType {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.Create.BankAccount.EcheckType {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.Create.BankAccount {
    public enum AccountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case checking
        case savings
        case businessChecking = "business_checking"
        case current
    }
}

extension ChargebeeContracts2.Customers.Request.Create.BankAccount {
    public enum AccountHolderType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case individual
        case company
    }
}

extension ChargebeeContracts2.Customers.Request.Create.BankAccount {
    public enum EcheckType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case ppd
        case ccd
    }
}

extension ChargebeeContracts2.Customers.Request.Create.PaymentMethod.TypeValue {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.Create.PaymentMethod {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case card
        case paypalExpressCheckout = "paypal_express_checkout"
        case amazonPayments = "amazon_payments"
        case directDebit = "direct_debit"
        case generic
        case alipay
        case unionpay
        case applePay = "apple_pay"
        case wechatPay = "wechat_pay"
        case ideal
        case googlePay = "google_pay"
        case sofort
        case bancontact
        case giropay
        case dotpay
        case upi
        case netbankingEmandates = "netbanking_emandates"
        case venmo
        case payTo = "pay_to"
        case fasterPayments = "faster_payments"
        case sepaInstantTransfer = "sepa_instant_transfer"
        case automatedBankTransfer = "automated_bank_transfer"
        case klarnaPayNow = "klarna_pay_now"
        case onlineBankingPoland = "online_banking_poland"
        case payconiqByBancontact = "payconiq_by_bancontact"
        case electronicPaymentStandard = "electronic_payment_standard"
        case kbcPaymentButton = "kbc_payment_button"
        case payByBank = "pay_by_bank"
        case trustly
        case stablecoin
        case kakaoPay = "kakao_pay"
        case naverPay = "naver_pay"
        case revolutPay = "revolut_pay"
        case cashAppPay = "cash_app_pay"
        case twint
        case goPay = "go_pay"
        case grabPay = "grab_pay"
        case payCo = "pay_co"
        case afterPay = "after_pay"
        case swish
        case payme
        case pix
        case klarna
        case alipayHk = "alipay_hk"
        case paypay
        case gcash
        case southKoreanCards = "south_korean_cards"
        case paynow
        case bizum
        case promptpay
        case dana
        case touchNGo = "touch_n_go"
        case tamara
        case qpay
        case ovo
        case momo
        case mercadoPago = "mercado_pago"
        case nequi
        case nupay
        case picpay
        case thaiQr = "thai_qr"
        case blik
        case fpx
        case wero
        case p24
        case affirmPay = "affirm_pay"
        case rakutenPay = "rakuten_pay"
    }
}

extension ChargebeeContracts2.Customers.Request.Create.PaymentIntent.PaymentMethodType {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.Create.PaymentIntent {
    public enum PaymentMethodType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case card
        case ideal
        case sofort
        case bancontact
        case googlePay = "google_pay"
        case dotpay
        case giropay
        case applePay = "apple_pay"
        case upi
        case netbankingEmandates = "netbanking_emandates"
        case paypalExpressCheckout = "paypal_express_checkout"
        case directDebit = "direct_debit"
        case boleto
        case venmo
        case amazonPayments = "amazon_payments"
        case payTo = "pay_to"
        case fasterPayments = "faster_payments"
        case sepaInstantTransfer = "sepa_instant_transfer"
        case klarnaPayNow = "klarna_pay_now"
        case onlineBankingPoland = "online_banking_poland"
        case payconiqByBancontact = "payconiq_by_bancontact"
        case electronicPaymentStandard = "electronic_payment_standard"
        case kbcPaymentButton = "kbc_payment_button"
        case payByBank = "pay_by_bank"
        case trustly
        case stablecoin
        case kakaoPay = "kakao_pay"
        case naverPay = "naver_pay"
        case revolutPay = "revolut_pay"
        case cashAppPay = "cash_app_pay"
        case wechatPay = "wechat_pay"
        case alipay
        case twint
        case goPay = "go_pay"
        case grabPay = "grab_pay"
        case payCo = "pay_co"
        case afterPay = "after_pay"
        case swish
        case payme
        case pix
        case klarna
        case alipayHk = "alipay_hk"
        case paypay
        case gcash
        case southKoreanCards = "south_korean_cards"
        case paynow
        case bizum
        case promptpay
        case dana
        case touchNGo = "touch_n_go"
        case tamara
        case qpay
        case ovo
        case momo
        case mercadoPago = "mercado_pago"
        case nequi
        case nupay
        case picpay
        case thaiQr = "thai_qr"
        case blik
        case fpx
        case wero
        case p24
        case affirmPay = "affirm_pay"
        case rakutenPay = "rakuten_pay"
    }
}

extension ChargebeeContracts2.Customers.Request.Create.BillingAddress.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.Create.BillingAddress {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts2.Customers.Request.Create {
    public enum AutoCollection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case on
        case off
    }
}

extension ChargebeeContracts2.Customers.Request.Create {
    public enum EinvoicingMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case manual
        case siteDefault = "site_default"
    }
}

extension ChargebeeContracts2.Customers.Request.Create {
    public enum Taxability: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case taxable
        case exempt
        case zeroRated = "zero_rated"
    }
}

extension ChargebeeContracts2.Customers.Request.Create {
    public enum CustomerType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case residential
        case business
        case seniorCitizen = "senior_citizen"
        case industrial
    }
}

extension ChargebeeContracts2.Customers.Request.Create {
    public enum TaxjarExemptionCategory: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case wholesale
        case government
        case other
    }
}

extension ChargebeeContracts2.Customers.Request.Create {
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

extension ChargebeeContracts2.Customers.Request.Create {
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

extension ChargebeeContracts2.Customers.Request.Create {
    @Form(keys: .snake)
    public struct Card: Hashable, Sendable, Form.Coded {
        public var gatewayAccountId: String?
        public var firstName: String?
        public var lastName: String?
        public var number: String?
        public var expiryMonth: Int32?
        public var expiryYear: Int32?
        public var cvv: String?
        public var preferredScheme: ChargebeeContracts2.Customers.Request.Create.Card.PreferredScheme?
        public var billingAddr1: String?
        public var billingAddr2: String?
        public var billingCity: String?
        public var billingStateCode: String?
        public var billingState: String?
        public var billingZip: String?
        public var billingCountry: String?
        public var additionalInformation: String?

        public init(
            gatewayAccountId: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            number: String? = nil,
            expiryMonth: Int32? = nil,
            expiryYear: Int32? = nil,
            cvv: String? = nil,
            preferredScheme: ChargebeeContracts2.Customers.Request.Create.Card.PreferredScheme? = nil,
            billingAddr1: String? = nil,
            billingAddr2: String? = nil,
            billingCity: String? = nil,
            billingStateCode: String? = nil,
            billingState: String? = nil,
            billingZip: String? = nil,
            billingCountry: String? = nil,
            additionalInformation: String? = nil
        ) {
            self.gatewayAccountId = gatewayAccountId
            self.firstName = firstName
            self.lastName = lastName
            self.number = number
            self.expiryMonth = expiryMonth
            self.expiryYear = expiryYear
            self.cvv = cvv
            self.preferredScheme = preferredScheme
            self.billingAddr1 = billingAddr1
            self.billingAddr2 = billingAddr2
            self.billingCity = billingCity
            self.billingStateCode = billingStateCode
            self.billingState = billingState
            self.billingZip = billingZip
            self.billingCountry = billingCountry
            self.additionalInformation = additionalInformation
        }
    }
}

extension ChargebeeContracts2.Customers.Request.Create {
    @Form(keys: .snake)
    public struct BankAccount: Hashable, Sendable, Form.Coded {
        public var gatewayAccountId: String?
        public var iban: String?
        public var firstName: String?
        public var lastName: String?
        public var company: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var phone: String?
        public var bankName: String?
        public var accountNumber: String?
        public var routingNumber: String?
        public var bankCode: String?
        public var accountType: ChargebeeContracts2.Customers.Request.Create.BankAccount.AccountType?
        public var accountHolderType: ChargebeeContracts2.Customers.Request.Create.BankAccount.AccountHolderType?
        public var echeckType: ChargebeeContracts2.Customers.Request.Create.BankAccount.EcheckType?
        public var issuingCountry: String?
        public var swedishIdentityNumber: String?
        public var billingAddress: String?

        public init(
            gatewayAccountId: String? = nil,
            iban: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            company: String? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            phone: String? = nil,
            bankName: String? = nil,
            accountNumber: String? = nil,
            routingNumber: String? = nil,
            bankCode: String? = nil,
            accountType: ChargebeeContracts2.Customers.Request.Create.BankAccount.AccountType? = nil,
            accountHolderType: ChargebeeContracts2.Customers.Request.Create.BankAccount.AccountHolderType? = nil,
            echeckType: ChargebeeContracts2.Customers.Request.Create.BankAccount.EcheckType? = nil,
            issuingCountry: String? = nil,
            swedishIdentityNumber: String? = nil,
            billingAddress: String? = nil
        ) {
            self.gatewayAccountId = gatewayAccountId
            self.iban = iban
            self.firstName = firstName
            self.lastName = lastName
            self.company = company
            self.email = email
            self.phone = phone
            self.bankName = bankName
            self.accountNumber = accountNumber
            self.routingNumber = routingNumber
            self.bankCode = bankCode
            self.accountType = accountType
            self.accountHolderType = accountHolderType
            self.echeckType = echeckType
            self.issuingCountry = issuingCountry
            self.swedishIdentityNumber = swedishIdentityNumber
            self.billingAddress = billingAddress
        }
    }
}

extension ChargebeeContracts2.Customers.Request.Create {
    @Form(keys: .snake)
    public struct PaymentMethod: Hashable, Sendable, Form.Coded {
        public var type: ChargebeeContracts2.Customers.Request.Create.PaymentMethod.TypeValue?
        public var gatewayAccountId: String?
        public var referenceId: String?
        public var tmpToken: String?
        public var issuingCountry: String?
        public var additionalInformation: String?

        public init(
            type: ChargebeeContracts2.Customers.Request.Create.PaymentMethod.TypeValue? = nil,
            gatewayAccountId: String? = nil,
            referenceId: String? = nil,
            tmpToken: String? = nil,
            issuingCountry: String? = nil,
            additionalInformation: String? = nil
        ) {
            self.type = type
            self.gatewayAccountId = gatewayAccountId
            self.referenceId = referenceId
            self.tmpToken = tmpToken
            self.issuingCountry = issuingCountry
            self.additionalInformation = additionalInformation
        }
    }
}

extension ChargebeeContracts2.Customers.Request.Create {
    @Form(keys: .snake)
    public struct PaymentIntent: Hashable, Sendable, Form.Coded {
        public var id: String?
        public var gatewayAccountId: String?
        public var gwToken: String?
        public var paymentMethodType: ChargebeeContracts2.Customers.Request.Create.PaymentIntent.PaymentMethodType?
        public var referenceId: String?
        public var additionalInformation: String?

        public init(
            id: String? = nil,
            gatewayAccountId: String? = nil,
            gwToken: String? = nil,
            paymentMethodType: ChargebeeContracts2.Customers.Request.Create.PaymentIntent.PaymentMethodType? = nil,
            referenceId: String? = nil,
            additionalInformation: String? = nil
        ) {
            self.id = id
            self.gatewayAccountId = gatewayAccountId
            self.gwToken = gwToken
            self.paymentMethodType = paymentMethodType
            self.referenceId = referenceId
            self.additionalInformation = additionalInformation
        }
    }
}

extension ChargebeeContracts2.Customers.Request.Create {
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
        public var validationStatus: ChargebeeContracts2.Customers.Request.Create.BillingAddress.ValidationStatus?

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
            validationStatus: ChargebeeContracts2.Customers.Request.Create.BillingAddress.ValidationStatus? = nil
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

extension ChargebeeContracts2.Customers.Request.Create {
    @Form(keys: .snake)
    public struct EntityIdentifiers: Hashable, Sendable, Form.Coded {
        public var id: [String]?
        public var scheme: [String]?
        public var value: [String]?
        public var standard: [String]?

        public init(id: [String]? = nil, scheme: [String]? = nil, value: [String]? = nil, standard: [String]? = nil) {
            self.id = id
            self.scheme = scheme
            self.value = value
            self.standard = standard
        }
    }
}

extension ChargebeeContracts2.Customers.Request.Create {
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

extension ChargebeeContracts2.Customers.Request.ClearPersonalDataHeaders {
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

extension ChargebeeContracts2.Customers.Request.ClearPersonalDataHeaders {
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

extension ChargebeeContracts2.Customers.Request.RecordExcessPaymentHeaders {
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

extension ChargebeeContracts2.Customers.Request.RecordExcessPaymentHeaders {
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

extension ChargebeeContracts2.Customers.Request.RecordExcessPayment.Transaction.PaymentMethod {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.RecordExcessPayment.Transaction {
    public enum PaymentMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cash
        case check
        case bankTransfer = "bank_transfer"
        case other
        case custom
    }
}

extension ChargebeeContracts2.Customers.Request.RecordExcessPayment {
    @Form(keys: .snake)
    public struct Transaction: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var date: Int64
        public var paymentMethod: ChargebeeContracts2.Customers.Request.RecordExcessPayment.Transaction.PaymentMethod
        public var id: String?
        public var currencyCode: String?
        public var referenceNumber: String?
        public var customPaymentMethodId: String?

        public init(
            amount: Int64,
            date: Int64,
            paymentMethod: ChargebeeContracts2.Customers.Request.RecordExcessPayment.Transaction.PaymentMethod,
            id: String? = nil,
            currencyCode: String? = nil,
            referenceNumber: String? = nil,
            customPaymentMethodId: String? = nil
        ) {
            self.amount = amount
            self.date = date
            self.paymentMethod = paymentMethod
            self.id = id
            self.currencyCode = currencyCode
            self.referenceNumber = referenceNumber
            self.customPaymentMethodId = customPaymentMethodId
        }
    }
}

extension ChargebeeContracts2.Customers.Request.SendPaymentRequestHeaders {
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
            "Prefer",
            "chargebee-request-id",
            "chargebee-async-callback-url",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            prefer: values.prefer,
            chargebeeRequestId: values.chargebeeRequestId,
            chargebeeAsyncCallbackUrl: values.chargebeeAsyncCallbackUrl,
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
            prefer: prefer,
            chargebeeRequestId: chargebeeRequestId,
            chargebeeAsyncCallbackUrl: chargebeeAsyncCallbackUrl,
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

extension ChargebeeContracts2.Customers.Request.SendPaymentRequestHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Prefer")
        public var prefer: String
        @Named("chargebee-request-id")
        public var chargebeeRequestId: String
        @Named("chargebee-async-callback-url")
        public var chargebeeAsyncCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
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
            prefer: String,
            chargebeeRequestId: String,
            chargebeeAsyncCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.prefer = prefer
            self.chargebeeRequestId = chargebeeRequestId
            self.chargebeeAsyncCallbackUrl = chargebeeAsyncCallbackUrl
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

extension ChargebeeContracts2.Customers.Request.UpdateHierarchySettingsHeaders {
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

extension ChargebeeContracts2.Customers.Request.UpdateHierarchySettingsHeaders {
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

extension ChargebeeContracts2.Customers.Request.UpdateHierarchySettings.ParentAccountAccess.PortalEditChildSubscriptions {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.UpdateHierarchySettings.ParentAccountAccess.PortalDownloadChildInvoices {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.UpdateHierarchySettings.ParentAccountAccess {
    public enum PortalEditChildSubscriptions: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case yes
        case viewOnly = "view_only"
        case no
    }
}

extension ChargebeeContracts2.Customers.Request.UpdateHierarchySettings.ParentAccountAccess {
    public enum PortalDownloadChildInvoices: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case yes
        case viewOnly = "view_only"
        case no
    }
}

extension ChargebeeContracts2.Customers.Request.UpdateHierarchySettings.ChildAccountAccess.PortalEditSubscriptions {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.UpdateHierarchySettings.ChildAccountAccess.PortalDownloadInvoices {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.UpdateHierarchySettings.ChildAccountAccess {
    public enum PortalEditSubscriptions: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case yes
        case viewOnly = "view_only"
    }
}

extension ChargebeeContracts2.Customers.Request.UpdateHierarchySettings.ChildAccountAccess {
    public enum PortalDownloadInvoices: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case yes
        case viewOnly = "view_only"
        case no
    }
}

extension ChargebeeContracts2.Customers.Request.UpdateHierarchySettings {
    @Form(keys: .snake)
    public struct ParentAccountAccess: Hashable, Sendable, Form.Coded {
        public var portalEditChildSubscriptions: ChargebeeContracts2.Customers.Request.UpdateHierarchySettings.ParentAccountAccess.PortalEditChildSubscriptions?
        public var portalDownloadChildInvoices: ChargebeeContracts2.Customers.Request.UpdateHierarchySettings.ParentAccountAccess.PortalDownloadChildInvoices?
        public var sendSubscriptionEmails: Bool?
        public var sendPaymentEmails: Bool?
        public var sendInvoiceEmails: Bool?

        public init(
            portalEditChildSubscriptions: ChargebeeContracts2.Customers.Request.UpdateHierarchySettings.ParentAccountAccess.PortalEditChildSubscriptions? = nil,
            portalDownloadChildInvoices: ChargebeeContracts2.Customers.Request.UpdateHierarchySettings.ParentAccountAccess.PortalDownloadChildInvoices? = nil,
            sendSubscriptionEmails: Bool? = nil,
            sendPaymentEmails: Bool? = nil,
            sendInvoiceEmails: Bool? = nil
        ) {
            self.portalEditChildSubscriptions = portalEditChildSubscriptions
            self.portalDownloadChildInvoices = portalDownloadChildInvoices
            self.sendSubscriptionEmails = sendSubscriptionEmails
            self.sendPaymentEmails = sendPaymentEmails
            self.sendInvoiceEmails = sendInvoiceEmails
        }
    }
}

extension ChargebeeContracts2.Customers.Request.UpdateHierarchySettings {
    @Form(keys: .snake)
    public struct ChildAccountAccess: Hashable, Sendable, Form.Coded {
        public var portalEditSubscriptions: ChargebeeContracts2.Customers.Request.UpdateHierarchySettings.ChildAccountAccess.PortalEditSubscriptions?
        public var portalDownloadInvoices: ChargebeeContracts2.Customers.Request.UpdateHierarchySettings.ChildAccountAccess.PortalDownloadInvoices?
        public var sendSubscriptionEmails: Bool?
        public var sendPaymentEmails: Bool?
        public var sendInvoiceEmails: Bool?

        public init(
            portalEditSubscriptions: ChargebeeContracts2.Customers.Request.UpdateHierarchySettings.ChildAccountAccess.PortalEditSubscriptions? = nil,
            portalDownloadInvoices: ChargebeeContracts2.Customers.Request.UpdateHierarchySettings.ChildAccountAccess.PortalDownloadInvoices? = nil,
            sendSubscriptionEmails: Bool? = nil,
            sendPaymentEmails: Bool? = nil,
            sendInvoiceEmails: Bool? = nil
        ) {
            self.portalEditSubscriptions = portalEditSubscriptions
            self.portalDownloadInvoices = portalDownloadInvoices
            self.sendSubscriptionEmails = sendSubscriptionEmails
            self.sendPaymentEmails = sendPaymentEmails
            self.sendInvoiceEmails = sendInvoiceEmails
        }
    }
}

extension ChargebeeContracts2.Customers.Request.UpdateBillingInfoHeaders {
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

extension ChargebeeContracts2.Customers.Request.UpdateBillingInfoHeaders {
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

extension ChargebeeContracts2.Customers.Request.UpdateBillingInfo.EinvoicingMethod {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.UpdateBillingInfo.BillingAddress.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.UpdateBillingInfo.BillingAddress {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts2.Customers.Request.UpdateBillingInfo.EntityIdentifiers.Operation {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.UpdateBillingInfo.EntityIdentifiers {
    public enum Operation: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case create
        case update
        case delete
    }
}

extension ChargebeeContracts2.Customers.Request.UpdateBillingInfo {
    public enum EinvoicingMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case manual
        case siteDefault = "site_default"
    }
}

extension ChargebeeContracts2.Customers.Request.UpdateBillingInfo {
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
        public var validationStatus: ChargebeeContracts2.Customers.Request.UpdateBillingInfo.BillingAddress.ValidationStatus?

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
            validationStatus: ChargebeeContracts2.Customers.Request.UpdateBillingInfo.BillingAddress.ValidationStatus? = nil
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

extension ChargebeeContracts2.Customers.Request.UpdateBillingInfo {
    @Form(keys: .snake)
    public struct EntityIdentifiers: Hashable, Sendable, Form.Coded {
        public var id: [String]?
        public var scheme: [String]?
        public var value: [String]?
        public var operation: [ChargebeeContracts2.Customers.Request.UpdateBillingInfo.EntityIdentifiers.Operation]?
        public var standard: [String]?

        public init(
            id: [String]? = nil,
            scheme: [String]? = nil,
            value: [String]? = nil,
            operation: [ChargebeeContracts2.Customers.Request.UpdateBillingInfo.EntityIdentifiers.Operation]? = nil,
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

extension ChargebeeContracts2.Customers.Request.UpdateBillingInfo {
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

extension ChargebeeContracts2.Customers.Request.DeleteHeaders {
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

extension ChargebeeContracts2.Customers.Request.DeleteHeaders {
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

extension ChargebeeContracts2.Customers.Request.GetHeaders {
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

extension ChargebeeContracts2.Customers.Request.GetHeaders {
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

extension ChargebeeContracts2.Customers.Request.UpdateHeaders {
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

extension ChargebeeContracts2.Customers.Request.UpdateHeaders {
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

extension ChargebeeContracts2.Customers.Request.Update.AutoCollection {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.Update.Taxability {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.Update.CustomerType {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.Update.TaxjarExemptionCategory {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.Update.EntityCode {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.Update.OfflinePaymentMethod {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.Update.FraudFlag {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.Update {
    public enum AutoCollection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case on
        case off
    }
}

extension ChargebeeContracts2.Customers.Request.Update {
    public enum Taxability: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case taxable
        case exempt
        case zeroRated = "zero_rated"
    }
}

extension ChargebeeContracts2.Customers.Request.Update {
    public enum CustomerType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case residential
        case business
        case seniorCitizen = "senior_citizen"
        case industrial
    }
}

extension ChargebeeContracts2.Customers.Request.Update {
    public enum TaxjarExemptionCategory: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case wholesale
        case government
        case other
    }
}

extension ChargebeeContracts2.Customers.Request.Update {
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

extension ChargebeeContracts2.Customers.Request.Update {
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

extension ChargebeeContracts2.Customers.Request.Update {
    public enum FraudFlag: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case safe
        case fraudulent
    }
}

extension ChargebeeContracts2.Customers.Request.Update {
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

extension ChargebeeContracts2.Customers.Request.ChangeBillingDateHeaders {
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

extension ChargebeeContracts2.Customers.Request.ChangeBillingDateHeaders {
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

extension ChargebeeContracts2.Customers.Request.ChangeBillingDate.BillingDateMode {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.ChangeBillingDate.BillingDayOfWeek {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.ChangeBillingDate.BillingDayOfWeekMode {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.ChangeBillingDate {
    public enum BillingDateMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case usingDefaults = "using_defaults"
        case manuallySet = "manually_set"
    }
}

extension ChargebeeContracts2.Customers.Request.ChangeBillingDate {
    public enum BillingDayOfWeek: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case sunday
        case monday
        case tuesday
        case wednesday
        case thursday
        case friday
        case saturday
    }
}

extension ChargebeeContracts2.Customers.Request.ChangeBillingDate {
    public enum BillingDayOfWeekMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case usingDefaults = "using_defaults"
        case manuallySet = "manually_set"
    }
}

extension ChargebeeContracts2.Customers.Request.AddContactHeaders {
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

extension ChargebeeContracts2.Customers.Request.AddContactHeaders {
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

extension ChargebeeContracts2.Customers.Request.AddContact {
    @Form(keys: .snake)
    public struct Contact: Hashable, Sendable, Form.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var id: String?
        public var firstName: String?
        public var lastName: String?
        public var phone: String?
        public var label: String?
        public var enabled: Bool?
        public var sendBillingEmail: Bool?
        public var sendAccountEmail: Bool?

        public init(
            email: Coder::Coder.Text<Email::Email.Address>,
            id: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            phone: String? = nil,
            label: String? = nil,
            enabled: Bool? = nil,
            sendBillingEmail: Bool? = nil,
            sendAccountEmail: Bool? = nil
        ) {
            self.email = email
            self.id = id
            self.firstName = firstName
            self.lastName = lastName
            self.phone = phone
            self.label = label
            self.enabled = enabled
            self.sendBillingEmail = sendBillingEmail
            self.sendAccountEmail = sendAccountEmail
        }
    }
}

extension ChargebeeContracts2.Customers.Request.CollectPaymentHeaders {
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

extension ChargebeeContracts2.Customers.Request.CollectPaymentHeaders {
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

extension ChargebeeContracts2.Customers.Request.CollectPayment.PaymentInitiator {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.CollectPayment.PaymentMethod.TypeValue {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.CollectPayment.PaymentMethod {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case card
        case paypalExpressCheckout = "paypal_express_checkout"
        case amazonPayments = "amazon_payments"
        case directDebit = "direct_debit"
        case generic
        case alipay
        case unionpay
        case applePay = "apple_pay"
        case wechatPay = "wechat_pay"
        case ideal
        case googlePay = "google_pay"
        case sofort
        case bancontact
        case giropay
        case dotpay
        case upi
        case netbankingEmandates = "netbanking_emandates"
        case venmo
        case payTo = "pay_to"
        case fasterPayments = "faster_payments"
        case sepaInstantTransfer = "sepa_instant_transfer"
        case automatedBankTransfer = "automated_bank_transfer"
        case klarnaPayNow = "klarna_pay_now"
        case onlineBankingPoland = "online_banking_poland"
        case payconiqByBancontact = "payconiq_by_bancontact"
        case electronicPaymentStandard = "electronic_payment_standard"
        case kbcPaymentButton = "kbc_payment_button"
        case payByBank = "pay_by_bank"
        case trustly
        case stablecoin
        case kakaoPay = "kakao_pay"
        case naverPay = "naver_pay"
        case revolutPay = "revolut_pay"
        case cashAppPay = "cash_app_pay"
        case twint
        case goPay = "go_pay"
        case grabPay = "grab_pay"
        case payCo = "pay_co"
        case afterPay = "after_pay"
        case swish
        case payme
        case pix
        case klarna
        case alipayHk = "alipay_hk"
        case paypay
        case gcash
        case southKoreanCards = "south_korean_cards"
        case paynow
        case bizum
        case promptpay
        case dana
        case touchNGo = "touch_n_go"
        case tamara
        case qpay
        case ovo
        case momo
        case mercadoPago = "mercado_pago"
        case nequi
        case nupay
        case picpay
        case thaiQr = "thai_qr"
        case blik
        case fpx
        case wero
        case p24
        case affirmPay = "affirm_pay"
        case rakutenPay = "rakuten_pay"
    }
}

extension ChargebeeContracts2.Customers.Request.CollectPayment.Card.PreferredScheme {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.CollectPayment.Card {
    public enum PreferredScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cartesBancaires = "cartes_bancaires"
        case mastercard
        case visa
        case dankort
    }
}

extension ChargebeeContracts2.Customers.Request.CollectPayment.PaymentIntent.PaymentMethodType {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.CollectPayment.PaymentIntent {
    public enum PaymentMethodType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case card
        case ideal
        case sofort
        case bancontact
        case googlePay = "google_pay"
        case dotpay
        case giropay
        case applePay = "apple_pay"
        case upi
        case netbankingEmandates = "netbanking_emandates"
        case paypalExpressCheckout = "paypal_express_checkout"
        case directDebit = "direct_debit"
        case boleto
        case venmo
        case amazonPayments = "amazon_payments"
        case payTo = "pay_to"
        case fasterPayments = "faster_payments"
        case sepaInstantTransfer = "sepa_instant_transfer"
        case klarnaPayNow = "klarna_pay_now"
        case onlineBankingPoland = "online_banking_poland"
        case payconiqByBancontact = "payconiq_by_bancontact"
        case electronicPaymentStandard = "electronic_payment_standard"
        case kbcPaymentButton = "kbc_payment_button"
        case payByBank = "pay_by_bank"
        case trustly
        case stablecoin
        case kakaoPay = "kakao_pay"
        case naverPay = "naver_pay"
        case revolutPay = "revolut_pay"
        case cashAppPay = "cash_app_pay"
        case wechatPay = "wechat_pay"
        case alipay
        case twint
        case goPay = "go_pay"
        case grabPay = "grab_pay"
        case payCo = "pay_co"
        case afterPay = "after_pay"
        case swish
        case payme
        case pix
        case klarna
        case alipayHk = "alipay_hk"
        case paypay
        case gcash
        case southKoreanCards = "south_korean_cards"
        case paynow
        case bizum
        case promptpay
        case dana
        case touchNGo = "touch_n_go"
        case tamara
        case qpay
        case ovo
        case momo
        case mercadoPago = "mercado_pago"
        case nequi
        case nupay
        case picpay
        case thaiQr = "thai_qr"
        case blik
        case fpx
        case wero
        case p24
        case affirmPay = "affirm_pay"
        case rakutenPay = "rakuten_pay"
    }
}

extension ChargebeeContracts2.Customers.Request.CollectPayment {
    public enum PaymentInitiator: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case customer
        case merchant
    }
}

extension ChargebeeContracts2.Customers.Request.CollectPayment {
    @Form(keys: .snake)
    public struct PaymentMethod: Hashable, Sendable, Form.Coded {
        public var type: ChargebeeContracts2.Customers.Request.CollectPayment.PaymentMethod.TypeValue?
        public var gatewayAccountId: String?
        public var referenceId: String?
        public var tmpToken: String?
        public var additionalInformation: String?

        public init(
            type: ChargebeeContracts2.Customers.Request.CollectPayment.PaymentMethod.TypeValue? = nil,
            gatewayAccountId: String? = nil,
            referenceId: String? = nil,
            tmpToken: String? = nil,
            additionalInformation: String? = nil
        ) {
            self.type = type
            self.gatewayAccountId = gatewayAccountId
            self.referenceId = referenceId
            self.tmpToken = tmpToken
            self.additionalInformation = additionalInformation
        }
    }
}

extension ChargebeeContracts2.Customers.Request.CollectPayment {
    @Form(keys: .snake)
    public struct Card: Hashable, Sendable, Form.Coded {
        public var gatewayAccountId: String?
        public var firstName: String?
        public var lastName: String?
        public var number: String?
        public var expiryMonth: Int32?
        public var expiryYear: Int32?
        public var cvv: String?
        public var preferredScheme: ChargebeeContracts2.Customers.Request.CollectPayment.Card.PreferredScheme?
        public var billingAddr1: String?
        public var billingAddr2: String?
        public var billingCity: String?
        public var billingStateCode: String?
        public var billingState: String?
        public var billingZip: String?
        public var billingCountry: String?
        public var additionalInformation: String?

        public init(
            gatewayAccountId: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            number: String? = nil,
            expiryMonth: Int32? = nil,
            expiryYear: Int32? = nil,
            cvv: String? = nil,
            preferredScheme: ChargebeeContracts2.Customers.Request.CollectPayment.Card.PreferredScheme? = nil,
            billingAddr1: String? = nil,
            billingAddr2: String? = nil,
            billingCity: String? = nil,
            billingStateCode: String? = nil,
            billingState: String? = nil,
            billingZip: String? = nil,
            billingCountry: String? = nil,
            additionalInformation: String? = nil
        ) {
            self.gatewayAccountId = gatewayAccountId
            self.firstName = firstName
            self.lastName = lastName
            self.number = number
            self.expiryMonth = expiryMonth
            self.expiryYear = expiryYear
            self.cvv = cvv
            self.preferredScheme = preferredScheme
            self.billingAddr1 = billingAddr1
            self.billingAddr2 = billingAddr2
            self.billingCity = billingCity
            self.billingStateCode = billingStateCode
            self.billingState = billingState
            self.billingZip = billingZip
            self.billingCountry = billingCountry
            self.additionalInformation = additionalInformation
        }
    }
}

extension ChargebeeContracts2.Customers.Request.CollectPayment {
    @Form(keys: .snake)
    public struct PaymentIntent: Hashable, Sendable, Form.Coded {
        public var id: String?
        public var gatewayAccountId: String?
        public var gwToken: String?
        public var paymentMethodType: ChargebeeContracts2.Customers.Request.CollectPayment.PaymentIntent.PaymentMethodType?
        public var referenceId: String?
        public var additionalInformation: String?

        public init(
            id: String? = nil,
            gatewayAccountId: String? = nil,
            gwToken: String? = nil,
            paymentMethodType: ChargebeeContracts2.Customers.Request.CollectPayment.PaymentIntent.PaymentMethodType? = nil,
            referenceId: String? = nil,
            additionalInformation: String? = nil
        ) {
            self.id = id
            self.gatewayAccountId = gatewayAccountId
            self.gwToken = gwToken
            self.paymentMethodType = paymentMethodType
            self.referenceId = referenceId
            self.additionalInformation = additionalInformation
        }
    }
}

extension ChargebeeContracts2.Customers.Request.CollectPayment {
    @Form(keys: .snake)
    public struct InvoiceAllocations: Hashable, Sendable, Form.Coded {
        public var invoiceId: [String]
        public var allocationAmount: [Int64]?

        public init(invoiceId: [String], allocationAmount: [Int64]? = nil) {
            self.invoiceId = invoiceId
            self.allocationAmount = allocationAmount
        }
    }
}

extension ChargebeeContracts2.Customers.Request.UpdateContactHeaders {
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

extension ChargebeeContracts2.Customers.Request.UpdateContactHeaders {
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

extension ChargebeeContracts2.Customers.Request.UpdateContact {
    @Form(keys: .snake)
    public struct Contact: Hashable, Sendable, Form.Coded {
        public var id: String
        public var firstName: String?
        public var lastName: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var phone: String?
        public var label: String?
        public var enabled: Bool?
        public var sendBillingEmail: Bool?
        public var sendAccountEmail: Bool?

        public init(
            id: String,
            firstName: String? = nil,
            lastName: String? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            phone: String? = nil,
            label: String? = nil,
            enabled: Bool? = nil,
            sendBillingEmail: Bool? = nil,
            sendAccountEmail: Bool? = nil
        ) {
            self.id = id
            self.firstName = firstName
            self.lastName = lastName
            self.email = email
            self.phone = phone
            self.label = label
            self.enabled = enabled
            self.sendBillingEmail = sendBillingEmail
            self.sendAccountEmail = sendAccountEmail
        }
    }
}

extension ChargebeeContracts2.Customers.Request.CopyCardHeaders {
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

extension ChargebeeContracts2.Customers.Request.CopyCardHeaders {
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

extension ChargebeeContracts2.Customers.Request.SwitchGatewayHeaders {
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

extension ChargebeeContracts2.Customers.Request.SwitchGatewayHeaders {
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

extension ChargebeeContracts2.Customers.Request.DeleteCardHeaders {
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

extension ChargebeeContracts2.Customers.Request.DeleteCardHeaders {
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

extension ChargebeeContracts2.Customers.Request.CreditCardHeaders {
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

extension ChargebeeContracts2.Customers.Request.CreditCardHeaders {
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

extension ChargebeeContracts2.Customers.Request.CreditCard.PreferredScheme {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.CreditCard {
    public enum PreferredScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cartesBancaires = "cartes_bancaires"
        case mastercard
        case visa
        case dankort
    }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimateHeaders {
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

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimateHeaders {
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

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.BillingAlignmentMode {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.Subscription.OfflinePaymentMethod {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.Subscription.FreePeriodUnit {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.Subscription.TrialEndAction {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.Subscription {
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

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.Subscription {
    public enum FreePeriodUnit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
        case year
    }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.Subscription {
    public enum TrialEndAction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case siteDefault = "site_default"
        case planDefault = "plan_default"
        case activateSubscription = "activate_subscription"
        case cancelSubscription = "cancel_subscription"
    }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.ShippingAddress.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.ShippingAddress {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.BillingAddress.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.BillingAddress {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.ContractTerm.ActionAtTermEnd {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.ContractTerm {
    public enum ActionAtTermEnd: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case renew
        case evergreen
        case cancel
    }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.SubscriptionItems.ChargeOnEvent {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.SubscriptionItems.ChargeOnOption {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.SubscriptionItems {
    public enum ChargeOnEvent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case subscriptionCreation = "subscription_creation"
        case subscriptionTrialStart = "subscription_trial_start"
        case planActivation = "plan_activation"
        case subscriptionActivation = "subscription_activation"
        case contractTermination = "contract_termination"
    }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.SubscriptionItems {
    public enum ChargeOnOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case immediately
        case onEvent = "on_event"
    }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.Discounts.ApplyOn {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.Discounts.DurationType {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.Discounts.PeriodUnit {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.Discounts {
    public enum ApplyOn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoiceAmount = "invoice_amount"
        case specificItemPrice = "specific_item_price"
    }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.Discounts {
    public enum DurationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case oneTime = "one_time"
        case forever
        case limitedPeriod = "limited_period"
    }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.Discounts {
    public enum PeriodUnit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
        case year
    }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.ItemTiers.PricingType {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.ItemTiers {
    public enum PricingType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case perUnit = "per_unit"
        case flatFee = "flat_fee"
        case package
    }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate {
    public enum BillingAlignmentMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case immediate
        case delayed
    }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate {
    @Form(keys: .snake)
    public struct Subscription: Hashable, Sendable, Form.Coded {
        public var id: String?
        public var trialEnd: Int64?
        public var startDate: Int64?
        public var offlinePaymentMethod: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.Subscription.OfflinePaymentMethod?
        public var freePeriod: Int32?
        public var freePeriodUnit: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.Subscription.FreePeriodUnit?
        public var contractTermBillingCycleOnRenewal: Int32?
        public var trialEndAction: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.Subscription.TrialEndAction?

        public init(
            id: String? = nil,
            trialEnd: Int64? = nil,
            startDate: Int64? = nil,
            offlinePaymentMethod: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.Subscription.OfflinePaymentMethod? = nil,
            freePeriod: Int32? = nil,
            freePeriodUnit: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.Subscription.FreePeriodUnit? = nil,
            contractTermBillingCycleOnRenewal: Int32? = nil,
            trialEndAction: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.Subscription.TrialEndAction? = nil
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

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate {
    @Form(keys: .snake)
    public struct ShippingAddress: Hashable, Sendable, Form.Coded {
        public var line1: String?
        public var line2: String?
        public var line3: String?
        public var city: String?
        public var stateCode: String?
        public var zip: String?
        public var country: String?
        public var validationStatus: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.ShippingAddress.ValidationStatus?

        public init(
            line1: String? = nil,
            line2: String? = nil,
            line3: String? = nil,
            city: String? = nil,
            stateCode: String? = nil,
            zip: String? = nil,
            country: String? = nil,
            validationStatus: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.ShippingAddress.ValidationStatus? = nil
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

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate {
    @Form(keys: .snake)
    public struct BillingAddress: Hashable, Sendable, Form.Coded {
        public var line1: String?
        public var line2: String?
        public var line3: String?
        public var city: String?
        public var stateCode: String?
        public var zip: String?
        public var country: String?
        public var validationStatus: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.BillingAddress.ValidationStatus?

        public init(
            line1: String? = nil,
            line2: String? = nil,
            line3: String? = nil,
            city: String? = nil,
            stateCode: String? = nil,
            zip: String? = nil,
            country: String? = nil,
            validationStatus: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.BillingAddress.ValidationStatus? = nil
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

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate {
    @Form(keys: .snake)
    public struct ContractTerm: Hashable, Sendable, Form.Coded {
        public var actionAtTermEnd: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.ContractTerm.ActionAtTermEnd?
        public var cancellationCutoffPeriod: Int32?

        public init(actionAtTermEnd: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.ContractTerm.ActionAtTermEnd? = nil, cancellationCutoffPeriod: Int32? = nil) {
            self.actionAtTermEnd = actionAtTermEnd
            self.cancellationCutoffPeriod = cancellationCutoffPeriod
        }
    }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate {
    @Form(keys: .snake)
    public struct BillingOverride: Hashable, Sendable, Form.Coded {
        public var maxExcessPaymentUsage: Int64?
        public var maxRefundableCreditsUsage: Int64?

        public init(maxExcessPaymentUsage: Int64? = nil, maxRefundableCreditsUsage: Int64? = nil) {
            self.maxExcessPaymentUsage = maxExcessPaymentUsage
            self.maxRefundableCreditsUsage = maxRefundableCreditsUsage
        }
    }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate {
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
        public var chargeOnEvent: [ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.SubscriptionItems.ChargeOnEvent]?
        public var chargeOnce: [Bool]?
        public var description: [String]?
        public var chargeOnOption: [ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.SubscriptionItems.ChargeOnOption]?

        public init(
            itemPriceId: [String],
            quantity: [Int32]? = nil,
            quantityInDecimal: [String]? = nil,
            unitPrice: [Int64]? = nil,
            unitPriceInDecimal: [String]? = nil,
            billingCycles: [Int32]? = nil,
            trialEnd: [Int64]? = nil,
            servicePeriodDays: [Int32]? = nil,
            chargeOnEvent: [ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.SubscriptionItems.ChargeOnEvent]? = nil,
            chargeOnce: [Bool]? = nil,
            description: [String]? = nil,
            chargeOnOption: [ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.SubscriptionItems.ChargeOnOption]? = nil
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

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var durationType: [ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.Discounts.DurationType]
        public var applyOn: [ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.Discounts.ApplyOn]?
        public var percentage: [Double]?
        public var amount: [Int64]?
        public var period: [Int32]?
        public var periodUnit: [ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.Discounts.PeriodUnit]?
        public var includedInMrr: [Bool]?
        public var itemPriceId: [String]?
        public var quantity: [Int32]?
        public var description: [String]?

        public init(
            durationType: [ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.Discounts.DurationType],
            applyOn: [ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.Discounts.ApplyOn]? = nil,
            percentage: [Double]? = nil,
            amount: [Int64]? = nil,
            period: [Int32]? = nil,
            periodUnit: [ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.Discounts.PeriodUnit]? = nil,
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

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate {
    @Form(keys: .snake)
    public struct ItemTiers: Hashable, Sendable, Form.Coded {
        public var itemPriceId: [String]?
        public var startingUnit: [Int32]?
        public var endingUnit: [Int32]?
        public var price: [Int64]?
        public var startingUnitInDecimal: [String]?
        public var endingUnitInDecimal: [String]?
        public var priceInDecimal: [String]?
        public var pricingType: [ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.ItemTiers.PricingType]?
        public var packageSize: [Int32]?

        public init(
            itemPriceId: [String]? = nil,
            startingUnit: [Int32]? = nil,
            endingUnit: [Int32]? = nil,
            price: [Int64]? = nil,
            startingUnitInDecimal: [String]? = nil,
            endingUnitInDecimal: [String]? = nil,
            priceInDecimal: [String]? = nil,
            pricingType: [ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate.ItemTiers.PricingType]? = nil,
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

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItemsHeaders {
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

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItemsHeaders {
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

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.BillingAlignmentMode {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.BillingStartOption {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.Subscription.OfflinePaymentMethod {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.Subscription.FreePeriodUnit {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.Subscription {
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

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.Subscription {
    public enum FreePeriodUnit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
        case year
    }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.ShippingAddress.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.ShippingAddress {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.ContractTerm.ActionAtTermEnd {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.ContractTerm {
    public enum ActionAtTermEnd: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case renew
        case evergreen
        case cancel
    }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.BillingAddress.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.BillingAddress {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.SubscriptionItems.ChargeOnEvent {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.SubscriptionItems.ChargeOnOption {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.SubscriptionItems {
    public enum ChargeOnEvent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case subscriptionCreation = "subscription_creation"
        case subscriptionTrialStart = "subscription_trial_start"
        case planActivation = "plan_activation"
        case subscriptionActivation = "subscription_activation"
        case contractTermination = "contract_termination"
    }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.SubscriptionItems {
    public enum ChargeOnOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case immediately
        case onEvent = "on_event"
    }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.Discounts.ApplyOn {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.Discounts.DurationType {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.Discounts.PeriodUnit {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.Discounts {
    public enum ApplyOn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoiceAmount = "invoice_amount"
        case specificItemPrice = "specific_item_price"
    }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.Discounts {
    public enum DurationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case oneTime = "one_time"
        case forever
        case limitedPeriod = "limited_period"
    }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.Discounts {
    public enum PeriodUnit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
        case year
    }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.ItemTiers.PricingType {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.ItemTiers {
    public enum PricingType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case perUnit = "per_unit"
        case flatFee = "flat_fee"
        case package
    }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.EntitlementOverrides.EntityType {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.EntitlementOverrides {
    public enum EntityType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case planPrice = "plan_price"
        case addonPrice = "addon_price"
        case chargePrice = "charge_price"
    }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems {
    public enum BillingAlignmentMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case immediate
        case delayed
    }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems {
    public enum BillingStartOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case immediately
        case onSpecificDate = "on_specific_date"
    }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems {
    @Form(keys: .snake)
    public struct Subscription: Hashable, Sendable, Form.Coded {
        public var id: String?
        public var poNumber: String?
        public var trialEnd: Int64?
        public var startDate: Int64?
        public var offlinePaymentMethod: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.Subscription.OfflinePaymentMethod?
        public var contractTermBillingCycleOnRenewal: Int32?
        public var freePeriod: Int32?
        public var freePeriodUnit: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.Subscription.FreePeriodUnit?
        @Remaining
        public var additional: [String: String]

        public init(
            id: String? = nil,
            poNumber: String? = nil,
            trialEnd: Int64? = nil,
            startDate: Int64? = nil,
            offlinePaymentMethod: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.Subscription.OfflinePaymentMethod? = nil,
            contractTermBillingCycleOnRenewal: Int32? = nil,
            freePeriod: Int32? = nil,
            freePeriodUnit: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.Subscription.FreePeriodUnit? = nil,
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

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems {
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
        public var validationStatus: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.ShippingAddress.ValidationStatus?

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
            validationStatus: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.ShippingAddress.ValidationStatus? = nil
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

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems {
    @Form(keys: .snake)
    public struct ContractTerm: Hashable, Sendable, Form.Coded {
        public var actionAtTermEnd: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.ContractTerm.ActionAtTermEnd?
        public var cancellationCutoffPeriod: Int32?

        public init(actionAtTermEnd: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.ContractTerm.ActionAtTermEnd? = nil, cancellationCutoffPeriod: Int32? = nil) {
            self.actionAtTermEnd = actionAtTermEnd
            self.cancellationCutoffPeriod = cancellationCutoffPeriod
        }
    }
}

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems {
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
        public var validationStatus: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.BillingAddress.ValidationStatus?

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
            validationStatus: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.BillingAddress.ValidationStatus? = nil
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

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems {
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
        public var chargeOnEvent: [ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.SubscriptionItems.ChargeOnEvent]?
        public var chargeOnce: [Bool]?
        public var chargeOnOption: [ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.SubscriptionItems.ChargeOnOption]?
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
            chargeOnEvent: [ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.SubscriptionItems.ChargeOnEvent]? = nil,
            chargeOnce: [Bool]? = nil,
            chargeOnOption: [ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.SubscriptionItems.ChargeOnOption]? = nil,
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

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var durationType: [ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.Discounts.DurationType]
        public var applyOn: [ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.Discounts.ApplyOn]?
        public var percentage: [Double]?
        public var amount: [Int64]?
        public var period: [Int32]?
        public var periodUnit: [ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.Discounts.PeriodUnit]?
        public var includedInMrr: [Bool]?
        public var itemPriceId: [String]?
        public var quantity: [Int32]?
        public var startDate: [Int64]?
        public var endDate: [Int64]?

        public init(
            durationType: [ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.Discounts.DurationType],
            applyOn: [ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.Discounts.ApplyOn]? = nil,
            percentage: [Double]? = nil,
            amount: [Int64]? = nil,
            period: [Int32]? = nil,
            periodUnit: [ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.Discounts.PeriodUnit]? = nil,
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

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems {
    @Form(keys: .snake)
    public struct ItemTiers: Hashable, Sendable, Form.Coded {
        public var itemPriceId: [String]?
        public var startingUnit: [Int32]?
        public var endingUnit: [Int32]?
        public var price: [Int64]?
        public var startingUnitInDecimal: [String]?
        public var endingUnitInDecimal: [String]?
        public var priceInDecimal: [String]?
        public var pricingType: [ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.ItemTiers.PricingType]?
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
            pricingType: [ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.ItemTiers.PricingType]? = nil,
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

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems {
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

extension ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems {
    @Form(keys: .snake)
    public struct EntitlementOverrides: Hashable, Sendable, Form.Coded {
        public var featureId: [String]?
        public var entityId: [String]?
        public var entityType: [ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.EntitlementOverrides.EntityType]?
        public var value: [String]?
        public var isEnabled: [Bool]?
        public var startDate: [Int64]?
        public var endDate: [Int64]?

        public init(
            featureId: [String]? = nil,
            entityId: [String]? = nil,
            entityType: [ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems.EntitlementOverrides.EntityType]? = nil,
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
