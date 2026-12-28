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

extension ChargebeeContracts5 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: ChargebeeContracts5.Events.Request.ListQuery,
                _ headers: ChargebeeContracts5.Events.Request.ListHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Events.Reply.List
            func get(eventId: String, _ headers: ChargebeeContracts5.Events.Request.GetHeaders) async throws(Chargebee.Failure) -> ChargebeeContracts5.Events.Reply.Get
        }
    }
}

extension ChargebeeContracts5.Events: HTTP.Interface {}

extension ChargebeeContracts5.Events.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/events"
        HTTP.Query.form(ChargebeeContracts5.Events.Request.ListQuery.self)
        HTTP.Header.record(ChargebeeContracts5.Events.Request.ListHeaders.self)
    }
}

extension ChargebeeContracts5.Events.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/events"
        \.eventId
        HTTP.Header.record(ChargebeeContracts5.Events.Request.GetHeaders.self)
    }
}

extension ChargebeeContracts5.Events {
    public enum Request {}
}

extension ChargebeeContracts5.Events.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var offset: String?
        public var id: ChargebeeContracts5.Events.Request.ListQuery.Id?
        public var webhookStatus: ChargebeeContracts5.Events.Request.ListQuery.WebhookStatus?
        public var eventType: ChargebeeContracts5.Events.Request.ListQuery.EventType?
        public var source: ChargebeeContracts5.Events.Request.ListQuery.Source?
        public var occurredAt: ChargebeeContracts5.Events.Request.ListQuery.OccurredAt?
        public var sortBy: ChargebeeContracts5.Events.Request.ListQuery.SortBy?

        public init(
            limit: Int32? = nil,
            offset: String? = nil,
            id: ChargebeeContracts5.Events.Request.ListQuery.Id? = nil,
            webhookStatus: ChargebeeContracts5.Events.Request.ListQuery.WebhookStatus? = nil,
            eventType: ChargebeeContracts5.Events.Request.ListQuery.EventType? = nil,
            source: ChargebeeContracts5.Events.Request.ListQuery.Source? = nil,
            occurredAt: ChargebeeContracts5.Events.Request.ListQuery.OccurredAt? = nil,
            sortBy: ChargebeeContracts5.Events.Request.ListQuery.SortBy? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.id = id
            self.webhookStatus = webhookStatus
            self.eventType = eventType
            self.source = source
            self.occurredAt = occurredAt
            self.sortBy = sortBy
        }
    }
}

extension ChargebeeContracts5.Events.Request {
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

extension ChargebeeContracts5.Events.Request {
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

extension ChargebeeContracts5.Events {
    public enum Reply {}
}

extension ChargebeeContracts5.Events.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts5.Events.Reply.List.ListValue]
        public var nextOffset: String?

        public init(list: [ChargebeeContracts5.Events.Reply.List.ListValue], nextOffset: String? = nil) {
            self.list = list
            self.nextOffset = nextOffset
        }
    }
}

extension ChargebeeContracts5.Events.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var event: Chargebee.Event

        public init(event: Chargebee.Event) {
            self.event = event
        }
    }
}

extension ChargebeeContracts5.Events.Request.ListQuery.WebhookStatus.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Events.Request.ListQuery.WebhookStatus.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Events.Request.ListQuery.WebhookStatus.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Events.Request.ListQuery.WebhookStatus.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Events.Request.ListQuery.WebhookStatus {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notConfigured = "not_configured"
        case scheduled
        case succeeded
        case reScheduled = "re_scheduled"
        case failed
        case skipped
        case notApplicable = "not_applicable"
        case disabled
        case rateLimited = "rate_limited"
    }
}

extension ChargebeeContracts5.Events.Request.ListQuery.WebhookStatus {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notConfigured = "not_configured"
        case scheduled
        case succeeded
        case reScheduled = "re_scheduled"
        case failed
        case skipped
        case notApplicable = "not_applicable"
        case disabled
        case rateLimited = "rate_limited"
    }
}

extension ChargebeeContracts5.Events.Request.ListQuery.WebhookStatus {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notConfigured = "not_configured"
        case scheduled
        case succeeded
        case reScheduled = "re_scheduled"
        case failed
        case skipped
        case notApplicable = "not_applicable"
        case disabled
        case rateLimited = "rate_limited"
    }
}

extension ChargebeeContracts5.Events.Request.ListQuery.WebhookStatus {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notConfigured = "not_configured"
        case scheduled
        case succeeded
        case reScheduled = "re_scheduled"
        case failed
        case skipped
        case notApplicable = "not_applicable"
        case disabled
        case rateLimited = "rate_limited"
    }
}

extension ChargebeeContracts5.Events.Request.ListQuery.EventType.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Events.Request.ListQuery.EventType.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Events.Request.ListQuery.EventType.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Events.Request.ListQuery.EventType.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Events.Request.ListQuery.EventType {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case couponCreated = "coupon_created"
        case couponUpdated = "coupon_updated"
        case couponDeleted = "coupon_deleted"
        case couponSetCreated = "coupon_set_created"
        case couponSetUpdated = "coupon_set_updated"
        case couponSetDeleted = "coupon_set_deleted"
        case couponCodesAdded = "coupon_codes_added"
        case couponCodesDeleted = "coupon_codes_deleted"
        case couponCodesUpdated = "coupon_codes_updated"
        case customerCreated = "customer_created"
        case customerChanged = "customer_changed"
        case customerDeleted = "customer_deleted"
        case customerMovedOut = "customer_moved_out"
        case customerMovedIn = "customer_moved_in"
        case promotionalCreditsAdded = "promotional_credits_added"
        case promotionalCreditsDeducted = "promotional_credits_deducted"
        case subscriptionCreated = "subscription_created"
        case subscriptionCreatedWithBackdating = "subscription_created_with_backdating"
        case subscriptionStarted = "subscription_started"
        case subscriptionTrialEndReminder = "subscription_trial_end_reminder"
        case subscriptionActivated = "subscription_activated"
        case subscriptionActivatedWithBackdating = "subscription_activated_with_backdating"
        case subscriptionChanged = "subscription_changed"
        case subscriptionTrialExtended = "subscription_trial_extended"
        case mrrUpdated = "mrr_updated"
        case subscriptionChangedWithBackdating = "subscription_changed_with_backdating"
        case subscriptionCancellationScheduled = "subscription_cancellation_scheduled"
        case subscriptionCancellationReminder = "subscription_cancellation_reminder"
        case subscriptionCancelled = "subscription_cancelled"
        case subscriptionCanceledWithBackdating = "subscription_canceled_with_backdating"
        case subscriptionReactivated = "subscription_reactivated"
        case subscriptionReactivatedWithBackdating = "subscription_reactivated_with_backdating"
        case subscriptionRenewed = "subscription_renewed"
        case subscriptionItemsRenewed = "subscription_items_renewed"
        case subscriptionScheduledCancellationRemoved = "subscription_scheduled_cancellation_removed"
        case subscriptionChangesScheduled = "subscription_changes_scheduled"
        case subscriptionScheduledChangesRemoved = "subscription_scheduled_changes_removed"
        case subscriptionShippingAddressUpdated = "subscription_shipping_address_updated"
        case subscriptionDeleted = "subscription_deleted"
        case subscriptionPaused = "subscription_paused"
        case subscriptionPauseScheduled = "subscription_pause_scheduled"
        case subscriptionScheduledPauseRemoved = "subscription_scheduled_pause_removed"
        case subscriptionResumed = "subscription_resumed"
        case subscriptionResumptionScheduled = "subscription_resumption_scheduled"
        case subscriptionScheduledResumptionRemoved = "subscription_scheduled_resumption_removed"
        case subscriptionAdvanceInvoiceScheduleAdded = "subscription_advance_invoice_schedule_added"
        case subscriptionAdvanceInvoiceScheduleUpdated = "subscription_advance_invoice_schedule_updated"
        case subscriptionAdvanceInvoiceScheduleRemoved = "subscription_advance_invoice_schedule_removed"
        case pendingInvoiceCreated = "pending_invoice_created"
        case pendingInvoiceUpdated = "pending_invoice_updated"
        case invoiceGenerated = "invoice_generated"
        case invoiceGeneratedWithBackdating = "invoice_generated_with_backdating"
        case invoiceUpdated = "invoice_updated"
        case invoiceDeleted = "invoice_deleted"
        case creditNoteCreated = "credit_note_created"
        case creditNoteCreatedWithBackdating = "credit_note_created_with_backdating"
        case creditNoteUpdated = "credit_note_updated"
        case creditNoteDeleted = "credit_note_deleted"
        case einvoiceCreated = "einvoice_created"
        case einvoiceUpdated = "einvoice_updated"
        case paymentSchedulesCreated = "payment_schedules_created"
        case paymentSchedulesUpdated = "payment_schedules_updated"
        case paymentScheduleSchemeCreated = "payment_schedule_scheme_created"
        case paymentScheduleSchemeDeleted = "payment_schedule_scheme_deleted"
        case paymentSchedulesCancelled = "payment_schedules_cancelled"
        case subscriptionRenewalReminder = "subscription_renewal_reminder"
        case addUsagesReminder = "add_usages_reminder"
        case paymentDueReminder = "payment_due_reminder"
        case transactionCreated = "transaction_created"
        case transactionUpdated = "transaction_updated"
        case transactionDeleted = "transaction_deleted"
        case paymentSucceeded = "payment_succeeded"
        case paymentFailed = "payment_failed"
        case dunningUpdated = "dunning_updated"
        case retrySegmentAssigned = "retry_segment_assigned"
        case paymentRefunded = "payment_refunded"
        case refundFailed = "refund_failed"
        case paymentInitiated = "payment_initiated"
        case refundInitiated = "refund_initiated"
        case authorizationSucceeded = "authorization_succeeded"
        case authorizationVoided = "authorization_voided"
        case cardAdded = "card_added"
        case cardUpdated = "card_updated"
        case cardExpiryReminder = "card_expiry_reminder"
        case cardExpired = "card_expired"
        case cardDeleted = "card_deleted"
        case paymentSourceAdded = "payment_source_added"
        case paymentSourceUpdated = "payment_source_updated"
        case paymentSourceDeleted = "payment_source_deleted"
        case paymentSourceExpiring = "payment_source_expiring"
        case paymentSourceExpired = "payment_source_expired"
        case paymentSourceLocallyDeleted = "payment_source_locally_deleted"
        case virtualBankAccountAdded = "virtual_bank_account_added"
        case virtualBankAccountUpdated = "virtual_bank_account_updated"
        case virtualBankAccountDeleted = "virtual_bank_account_deleted"
        case tokenCreated = "token_created"
        case tokenConsumed = "token_consumed"
        case tokenExpired = "token_expired"
        case unbilledChargesCreated = "unbilled_charges_created"
        case unbilledChargesVoided = "unbilled_charges_voided"
        case unbilledChargesDeleted = "unbilled_charges_deleted"
        case unbilledChargesInvoiced = "unbilled_charges_invoiced"
        case orderCreated = "order_created"
        case orderUpdated = "order_updated"
        case orderCancelled = "order_cancelled"
        case orderDelivered = "order_delivered"
        case orderReturned = "order_returned"
        case orderReadyToProcess = "order_ready_to_process"
        case orderReadyToShip = "order_ready_to_ship"
        case orderDeleted = "order_deleted"
        case orderResent = "order_resent"
        case quoteCreated = "quote_created"
        case quoteUpdated = "quote_updated"
        case quoteDeleted = "quote_deleted"
        case quoteSignatureCreated = "quote_signature_created"
        case quoteSignatureUpdated = "quote_signature_updated"
        case quoteSignatureSigned = "quote_signature_signed"
        case quoteSignatureDeclined = "quote_signature_declined"
        case quoteSignatureCancelled = "quote_signature_cancelled"
        case taxWithheldRecorded = "tax_withheld_recorded"
        case taxWithheldDeleted = "tax_withheld_deleted"
        case taxWithheldRefunded = "tax_withheld_refunded"
        case giftScheduled = "gift_scheduled"
        case giftUnclaimed = "gift_unclaimed"
        case giftClaimed = "gift_claimed"
        case giftExpired = "gift_expired"
        case giftCancelled = "gift_cancelled"
        case giftUpdated = "gift_updated"
        case hierarchyCreated = "hierarchy_created"
        case hierarchyDeleted = "hierarchy_deleted"
        case paymentIntentCreated = "payment_intent_created"
        case paymentIntentUpdated = "payment_intent_updated"
        case contractTermCreated = "contract_term_created"
        case contractTermRenewed = "contract_term_renewed"
        case contractTermTerminated = "contract_term_terminated"
        case contractTermCompleted = "contract_term_completed"
        case contractTermCancelled = "contract_term_cancelled"
        case itemFamilyCreated = "item_family_created"
        case itemFamilyUpdated = "item_family_updated"
        case itemFamilyDeleted = "item_family_deleted"
        case itemCreated = "item_created"
        case itemUpdated = "item_updated"
        case itemDeleted = "item_deleted"
        case itemPriceCreated = "item_price_created"
        case itemPriceUpdated = "item_price_updated"
        case itemPriceDeleted = "item_price_deleted"
        case attachedItemCreated = "attached_item_created"
        case attachedItemUpdated = "attached_item_updated"
        case attachedItemDeleted = "attached_item_deleted"
        case differentialPriceCreated = "differential_price_created"
        case differentialPriceUpdated = "differential_price_updated"
        case differentialPriceDeleted = "differential_price_deleted"
        case featureCreated = "feature_created"
        case featureUpdated = "feature_updated"
        case featureDeleted = "feature_deleted"
        case featureActivated = "feature_activated"
        case featureReactivated = "feature_reactivated"
        case featureArchived = "feature_archived"
        case itemEntitlementsUpdated = "item_entitlements_updated"
        case entitlementOverridesUpdated = "entitlement_overrides_updated"
        case entitlementOverridesRemoved = "entitlement_overrides_removed"
        case itemEntitlementsRemoved = "item_entitlements_removed"
        case entitlementOverridesAutoRemoved = "entitlement_overrides_auto_removed"
        case subscriptionEntitlementsCreated = "subscription_entitlements_created"
        case subscriptionEntitlementsUpdated = "subscription_entitlements_updated"
        case businessEntityCreated = "business_entity_created"
        case businessEntityUpdated = "business_entity_updated"
        case businessEntityDeleted = "business_entity_deleted"
        case customerBusinessEntityChanged = "customer_business_entity_changed"
        case subscriptionBusinessEntityChanged = "subscription_business_entity_changed"
        case paymentSourceBusinessEntityChanged = "payment_source_business_entity_changed"
        case organizationDetailsCreated = "organization_details_created"
        case organizationDetailsUpdated = "organization_details_updated"
        case purchaseCreated = "purchase_created"
        case voucherCreated = "voucher_created"
        case voucherExpired = "voucher_expired"
        case voucherCreateFailed = "voucher_create_failed"
        case itemPriceEntitlementsUpdated = "item_price_entitlements_updated"
        case itemPriceEntitlementsRemoved = "item_price_entitlements_removed"
        case subscriptionRampCreated = "subscription_ramp_created"
        case subscriptionRampDeleted = "subscription_ramp_deleted"
        case subscriptionRampApplied = "subscription_ramp_applied"
        case subscriptionRampDrafted = "subscription_ramp_drafted"
        case subscriptionRampUpdated = "subscription_ramp_updated"
        case priceVariantCreated = "price_variant_created"
        case priceVariantUpdated = "price_variant_updated"
        case priceVariantDeleted = "price_variant_deleted"
        case customerEntitlementsUpdated = "customer_entitlements_updated"
        case subscriptionMovedIn = "subscription_moved_in"
        case subscriptionMovedOut = "subscription_moved_out"
        case subscriptionMovementFailed = "subscription_movement_failed"
        case omnichannelSubscriptionCreated = "omnichannel_subscription_created"
        case omnichannelSubscriptionItemRenewed = "omnichannel_subscription_item_renewed"
        case omnichannelSubscriptionItemDowngraded = "omnichannel_subscription_item_downgraded"
        case omnichannelSubscriptionItemExpired = "omnichannel_subscription_item_expired"
        case omnichannelSubscriptionItemCancellationScheduled = "omnichannel_subscription_item_cancellation_scheduled"
        case omnichannelSubscriptionItemScheduledCancellationRemoved = "omnichannel_subscription_item_scheduled_cancellation_removed"
        case omnichannelSubscriptionItemResubscribed = "omnichannel_subscription_item_resubscribed"
        case omnichannelSubscriptionItemUpgraded = "omnichannel_subscription_item_upgraded"
        case omnichannelSubscriptionItemCancelled = "omnichannel_subscription_item_cancelled"
        case omnichannelSubscriptionImported = "omnichannel_subscription_imported"
        case omnichannelSubscriptionItemGracePeriodStarted = "omnichannel_subscription_item_grace_period_started"
        case omnichannelSubscriptionItemGracePeriodExpired = "omnichannel_subscription_item_grace_period_expired"
        case omnichannelSubscriptionItemDunningStarted = "omnichannel_subscription_item_dunning_started"
        case omnichannelSubscriptionItemDunningExpired = "omnichannel_subscription_item_dunning_expired"
        case ruleCreated = "rule_created"
        case ruleUpdated = "rule_updated"
        case ruleDeleted = "rule_deleted"
        case recordPurchaseFailed = "record_purchase_failed"
        case omnichannelSubscriptionItemChangeScheduled = "omnichannel_subscription_item_change_scheduled"
        case omnichannelSubscriptionItemScheduledChangeRemoved = "omnichannel_subscription_item_scheduled_change_removed"
        case omnichannelSubscriptionItemReactivated = "omnichannel_subscription_item_reactivated"
        case salesOrderCreated = "sales_order_created"
        case salesOrderUpdated = "sales_order_updated"
        case omnichannelSubscriptionItemChanged = "omnichannel_subscription_item_changed"
        case omnichannelSubscriptionItemPaused = "omnichannel_subscription_item_paused"
        case omnichannelSubscriptionItemResumed = "omnichannel_subscription_item_resumed"
        case omnichannelOneTimeOrderCreated = "omnichannel_one_time_order_created"
        case omnichannelOneTimeOrderItemCancelled = "omnichannel_one_time_order_item_cancelled"
        case usageFileIngested = "usage_file_ingested"
        case omnichannelSubscriptionItemPauseScheduled = "omnichannel_subscription_item_pause_scheduled"
        case omnichannelSubscriptionMovedIn = "omnichannel_subscription_moved_in"
        case omnichannelTransactionCreated = "omnichannel_transaction_created"
        case alertStatusChanged = "alert_status_changed"
        case omnichannelSubscriptionItemUpdated = "omnichannel_subscription_item_updated"
        case omnichannelSubscriptionItemRecovered = "omnichannel_subscription_item_recovered"
        case priceRampCreated = "price_ramp_created"
        case priceRampUpdated = "price_ramp_updated"
        case priceRampDeleted = "price_ramp_deleted"
        case omnichannelSubscriptionItemMrrUpdated = "omnichannel_subscription_item_mrr_updated"
        case ledgerAccountBalanceUpdated = "ledger_account_balance_updated"
        case grantBlocksCreated = "grant_blocks_created"
        case grantBlocksUpdated = "grant_blocks_updated"
        case ledgerUpdated = "ledger_updated"
        case businessRuleCreated = "business_rule_created"
        case businessRuleUpdated = "business_rule_updated"
        case businessRuleActivated = "business_rule_activated"
        case businessRuleDeactivated = "business_rule_deactivated"
        case businessRuleDeleted = "business_rule_deleted"
        case businessRuleReleased = "business_rule_released"
        case vaultTokenCreated = "vault_token_created"
        case vaultTokenUpdated = "vault_token_updated"
        case vaultTokenDeleted = "vault_token_deleted"
        case chargebackInitiated = "chargeback_initiated"
        case chargebackWon = "chargeback_won"
        case chargebackLost = "chargeback_lost"
        case businessRulesetCreated = "business_ruleset_created"
        case businessRulesetUpdated = "business_ruleset_updated"
        case businessRulesetActivated = "business_ruleset_activated"
        case businessRulesetDeactivated = "business_ruleset_deactivated"
        case businessRulesetDeleted = "business_ruleset_deleted"
        case collectionsReminderSequenceCreated = "collections_reminder_sequence_created"
        case collectionsReminderSequencePaused = "collections_reminder_sequence_paused"
        case collectionsReminderSequenceResumed = "collections_reminder_sequence_resumed"
        case collectionsReminderSequenceCompleted = "collections_reminder_sequence_completed"
        case collectionsPaymentPromiseCreated = "collections_payment_promise_created"
        case collectionsPaymentPromiseUpdated = "collections_payment_promise_updated"
        case collectionsPaymentPromiseFulfilled = "collections_payment_promise_fulfilled"
        case collectionsPaymentPromiseCancelled = "collections_payment_promise_cancelled"
        case collectionsPaymentPromiseBroken = "collections_payment_promise_broken"
        case collectionsDisputeCreated = "collections_dispute_created"
        case collectionsDisputeUpdated = "collections_dispute_updated"
        case collectionsDisputeResolved = "collections_dispute_resolved"
        case collectionsDisputeWithdrawn = "collections_dispute_withdrawn"
        case emailMessageReceived = "email_message_received"
        case privateNoteAdded = "private_note_added"
    }
}

extension ChargebeeContracts5.Events.Request.ListQuery.EventType {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case couponCreated = "coupon_created"
        case couponUpdated = "coupon_updated"
        case couponDeleted = "coupon_deleted"
        case couponSetCreated = "coupon_set_created"
        case couponSetUpdated = "coupon_set_updated"
        case couponSetDeleted = "coupon_set_deleted"
        case couponCodesAdded = "coupon_codes_added"
        case couponCodesDeleted = "coupon_codes_deleted"
        case couponCodesUpdated = "coupon_codes_updated"
        case customerCreated = "customer_created"
        case customerChanged = "customer_changed"
        case customerDeleted = "customer_deleted"
        case customerMovedOut = "customer_moved_out"
        case customerMovedIn = "customer_moved_in"
        case promotionalCreditsAdded = "promotional_credits_added"
        case promotionalCreditsDeducted = "promotional_credits_deducted"
        case subscriptionCreated = "subscription_created"
        case subscriptionCreatedWithBackdating = "subscription_created_with_backdating"
        case subscriptionStarted = "subscription_started"
        case subscriptionTrialEndReminder = "subscription_trial_end_reminder"
        case subscriptionActivated = "subscription_activated"
        case subscriptionActivatedWithBackdating = "subscription_activated_with_backdating"
        case subscriptionChanged = "subscription_changed"
        case subscriptionTrialExtended = "subscription_trial_extended"
        case mrrUpdated = "mrr_updated"
        case subscriptionChangedWithBackdating = "subscription_changed_with_backdating"
        case subscriptionCancellationScheduled = "subscription_cancellation_scheduled"
        case subscriptionCancellationReminder = "subscription_cancellation_reminder"
        case subscriptionCancelled = "subscription_cancelled"
        case subscriptionCanceledWithBackdating = "subscription_canceled_with_backdating"
        case subscriptionReactivated = "subscription_reactivated"
        case subscriptionReactivatedWithBackdating = "subscription_reactivated_with_backdating"
        case subscriptionRenewed = "subscription_renewed"
        case subscriptionItemsRenewed = "subscription_items_renewed"
        case subscriptionScheduledCancellationRemoved = "subscription_scheduled_cancellation_removed"
        case subscriptionChangesScheduled = "subscription_changes_scheduled"
        case subscriptionScheduledChangesRemoved = "subscription_scheduled_changes_removed"
        case subscriptionShippingAddressUpdated = "subscription_shipping_address_updated"
        case subscriptionDeleted = "subscription_deleted"
        case subscriptionPaused = "subscription_paused"
        case subscriptionPauseScheduled = "subscription_pause_scheduled"
        case subscriptionScheduledPauseRemoved = "subscription_scheduled_pause_removed"
        case subscriptionResumed = "subscription_resumed"
        case subscriptionResumptionScheduled = "subscription_resumption_scheduled"
        case subscriptionScheduledResumptionRemoved = "subscription_scheduled_resumption_removed"
        case subscriptionAdvanceInvoiceScheduleAdded = "subscription_advance_invoice_schedule_added"
        case subscriptionAdvanceInvoiceScheduleUpdated = "subscription_advance_invoice_schedule_updated"
        case subscriptionAdvanceInvoiceScheduleRemoved = "subscription_advance_invoice_schedule_removed"
        case pendingInvoiceCreated = "pending_invoice_created"
        case pendingInvoiceUpdated = "pending_invoice_updated"
        case invoiceGenerated = "invoice_generated"
        case invoiceGeneratedWithBackdating = "invoice_generated_with_backdating"
        case invoiceUpdated = "invoice_updated"
        case invoiceDeleted = "invoice_deleted"
        case creditNoteCreated = "credit_note_created"
        case creditNoteCreatedWithBackdating = "credit_note_created_with_backdating"
        case creditNoteUpdated = "credit_note_updated"
        case creditNoteDeleted = "credit_note_deleted"
        case einvoiceCreated = "einvoice_created"
        case einvoiceUpdated = "einvoice_updated"
        case paymentSchedulesCreated = "payment_schedules_created"
        case paymentSchedulesUpdated = "payment_schedules_updated"
        case paymentScheduleSchemeCreated = "payment_schedule_scheme_created"
        case paymentScheduleSchemeDeleted = "payment_schedule_scheme_deleted"
        case paymentSchedulesCancelled = "payment_schedules_cancelled"
        case subscriptionRenewalReminder = "subscription_renewal_reminder"
        case addUsagesReminder = "add_usages_reminder"
        case paymentDueReminder = "payment_due_reminder"
        case transactionCreated = "transaction_created"
        case transactionUpdated = "transaction_updated"
        case transactionDeleted = "transaction_deleted"
        case paymentSucceeded = "payment_succeeded"
        case paymentFailed = "payment_failed"
        case dunningUpdated = "dunning_updated"
        case retrySegmentAssigned = "retry_segment_assigned"
        case paymentRefunded = "payment_refunded"
        case refundFailed = "refund_failed"
        case paymentInitiated = "payment_initiated"
        case refundInitiated = "refund_initiated"
        case authorizationSucceeded = "authorization_succeeded"
        case authorizationVoided = "authorization_voided"
        case cardAdded = "card_added"
        case cardUpdated = "card_updated"
        case cardExpiryReminder = "card_expiry_reminder"
        case cardExpired = "card_expired"
        case cardDeleted = "card_deleted"
        case paymentSourceAdded = "payment_source_added"
        case paymentSourceUpdated = "payment_source_updated"
        case paymentSourceDeleted = "payment_source_deleted"
        case paymentSourceExpiring = "payment_source_expiring"
        case paymentSourceExpired = "payment_source_expired"
        case paymentSourceLocallyDeleted = "payment_source_locally_deleted"
        case virtualBankAccountAdded = "virtual_bank_account_added"
        case virtualBankAccountUpdated = "virtual_bank_account_updated"
        case virtualBankAccountDeleted = "virtual_bank_account_deleted"
        case tokenCreated = "token_created"
        case tokenConsumed = "token_consumed"
        case tokenExpired = "token_expired"
        case unbilledChargesCreated = "unbilled_charges_created"
        case unbilledChargesVoided = "unbilled_charges_voided"
        case unbilledChargesDeleted = "unbilled_charges_deleted"
        case unbilledChargesInvoiced = "unbilled_charges_invoiced"
        case orderCreated = "order_created"
        case orderUpdated = "order_updated"
        case orderCancelled = "order_cancelled"
        case orderDelivered = "order_delivered"
        case orderReturned = "order_returned"
        case orderReadyToProcess = "order_ready_to_process"
        case orderReadyToShip = "order_ready_to_ship"
        case orderDeleted = "order_deleted"
        case orderResent = "order_resent"
        case quoteCreated = "quote_created"
        case quoteUpdated = "quote_updated"
        case quoteDeleted = "quote_deleted"
        case quoteSignatureCreated = "quote_signature_created"
        case quoteSignatureUpdated = "quote_signature_updated"
        case quoteSignatureSigned = "quote_signature_signed"
        case quoteSignatureDeclined = "quote_signature_declined"
        case quoteSignatureCancelled = "quote_signature_cancelled"
        case taxWithheldRecorded = "tax_withheld_recorded"
        case taxWithheldDeleted = "tax_withheld_deleted"
        case taxWithheldRefunded = "tax_withheld_refunded"
        case giftScheduled = "gift_scheduled"
        case giftUnclaimed = "gift_unclaimed"
        case giftClaimed = "gift_claimed"
        case giftExpired = "gift_expired"
        case giftCancelled = "gift_cancelled"
        case giftUpdated = "gift_updated"
        case hierarchyCreated = "hierarchy_created"
        case hierarchyDeleted = "hierarchy_deleted"
        case paymentIntentCreated = "payment_intent_created"
        case paymentIntentUpdated = "payment_intent_updated"
        case contractTermCreated = "contract_term_created"
        case contractTermRenewed = "contract_term_renewed"
        case contractTermTerminated = "contract_term_terminated"
        case contractTermCompleted = "contract_term_completed"
        case contractTermCancelled = "contract_term_cancelled"
        case itemFamilyCreated = "item_family_created"
        case itemFamilyUpdated = "item_family_updated"
        case itemFamilyDeleted = "item_family_deleted"
        case itemCreated = "item_created"
        case itemUpdated = "item_updated"
        case itemDeleted = "item_deleted"
        case itemPriceCreated = "item_price_created"
        case itemPriceUpdated = "item_price_updated"
        case itemPriceDeleted = "item_price_deleted"
        case attachedItemCreated = "attached_item_created"
        case attachedItemUpdated = "attached_item_updated"
        case attachedItemDeleted = "attached_item_deleted"
        case differentialPriceCreated = "differential_price_created"
        case differentialPriceUpdated = "differential_price_updated"
        case differentialPriceDeleted = "differential_price_deleted"
        case featureCreated = "feature_created"
        case featureUpdated = "feature_updated"
        case featureDeleted = "feature_deleted"
        case featureActivated = "feature_activated"
        case featureReactivated = "feature_reactivated"
        case featureArchived = "feature_archived"
        case itemEntitlementsUpdated = "item_entitlements_updated"
        case entitlementOverridesUpdated = "entitlement_overrides_updated"
        case entitlementOverridesRemoved = "entitlement_overrides_removed"
        case itemEntitlementsRemoved = "item_entitlements_removed"
        case entitlementOverridesAutoRemoved = "entitlement_overrides_auto_removed"
        case subscriptionEntitlementsCreated = "subscription_entitlements_created"
        case subscriptionEntitlementsUpdated = "subscription_entitlements_updated"
        case businessEntityCreated = "business_entity_created"
        case businessEntityUpdated = "business_entity_updated"
        case businessEntityDeleted = "business_entity_deleted"
        case customerBusinessEntityChanged = "customer_business_entity_changed"
        case subscriptionBusinessEntityChanged = "subscription_business_entity_changed"
        case paymentSourceBusinessEntityChanged = "payment_source_business_entity_changed"
        case organizationDetailsCreated = "organization_details_created"
        case organizationDetailsUpdated = "organization_details_updated"
        case purchaseCreated = "purchase_created"
        case voucherCreated = "voucher_created"
        case voucherExpired = "voucher_expired"
        case voucherCreateFailed = "voucher_create_failed"
        case itemPriceEntitlementsUpdated = "item_price_entitlements_updated"
        case itemPriceEntitlementsRemoved = "item_price_entitlements_removed"
        case subscriptionRampCreated = "subscription_ramp_created"
        case subscriptionRampDeleted = "subscription_ramp_deleted"
        case subscriptionRampApplied = "subscription_ramp_applied"
        case subscriptionRampDrafted = "subscription_ramp_drafted"
        case subscriptionRampUpdated = "subscription_ramp_updated"
        case priceVariantCreated = "price_variant_created"
        case priceVariantUpdated = "price_variant_updated"
        case priceVariantDeleted = "price_variant_deleted"
        case customerEntitlementsUpdated = "customer_entitlements_updated"
        case subscriptionMovedIn = "subscription_moved_in"
        case subscriptionMovedOut = "subscription_moved_out"
        case subscriptionMovementFailed = "subscription_movement_failed"
        case omnichannelSubscriptionCreated = "omnichannel_subscription_created"
        case omnichannelSubscriptionItemRenewed = "omnichannel_subscription_item_renewed"
        case omnichannelSubscriptionItemDowngraded = "omnichannel_subscription_item_downgraded"
        case omnichannelSubscriptionItemExpired = "omnichannel_subscription_item_expired"
        case omnichannelSubscriptionItemCancellationScheduled = "omnichannel_subscription_item_cancellation_scheduled"
        case omnichannelSubscriptionItemScheduledCancellationRemoved = "omnichannel_subscription_item_scheduled_cancellation_removed"
        case omnichannelSubscriptionItemResubscribed = "omnichannel_subscription_item_resubscribed"
        case omnichannelSubscriptionItemUpgraded = "omnichannel_subscription_item_upgraded"
        case omnichannelSubscriptionItemCancelled = "omnichannel_subscription_item_cancelled"
        case omnichannelSubscriptionImported = "omnichannel_subscription_imported"
        case omnichannelSubscriptionItemGracePeriodStarted = "omnichannel_subscription_item_grace_period_started"
        case omnichannelSubscriptionItemGracePeriodExpired = "omnichannel_subscription_item_grace_period_expired"
        case omnichannelSubscriptionItemDunningStarted = "omnichannel_subscription_item_dunning_started"
        case omnichannelSubscriptionItemDunningExpired = "omnichannel_subscription_item_dunning_expired"
        case ruleCreated = "rule_created"
        case ruleUpdated = "rule_updated"
        case ruleDeleted = "rule_deleted"
        case recordPurchaseFailed = "record_purchase_failed"
        case omnichannelSubscriptionItemChangeScheduled = "omnichannel_subscription_item_change_scheduled"
        case omnichannelSubscriptionItemScheduledChangeRemoved = "omnichannel_subscription_item_scheduled_change_removed"
        case omnichannelSubscriptionItemReactivated = "omnichannel_subscription_item_reactivated"
        case salesOrderCreated = "sales_order_created"
        case salesOrderUpdated = "sales_order_updated"
        case omnichannelSubscriptionItemChanged = "omnichannel_subscription_item_changed"
        case omnichannelSubscriptionItemPaused = "omnichannel_subscription_item_paused"
        case omnichannelSubscriptionItemResumed = "omnichannel_subscription_item_resumed"
        case omnichannelOneTimeOrderCreated = "omnichannel_one_time_order_created"
        case omnichannelOneTimeOrderItemCancelled = "omnichannel_one_time_order_item_cancelled"
        case usageFileIngested = "usage_file_ingested"
        case omnichannelSubscriptionItemPauseScheduled = "omnichannel_subscription_item_pause_scheduled"
        case omnichannelSubscriptionMovedIn = "omnichannel_subscription_moved_in"
        case omnichannelTransactionCreated = "omnichannel_transaction_created"
        case alertStatusChanged = "alert_status_changed"
        case omnichannelSubscriptionItemUpdated = "omnichannel_subscription_item_updated"
        case omnichannelSubscriptionItemRecovered = "omnichannel_subscription_item_recovered"
        case priceRampCreated = "price_ramp_created"
        case priceRampUpdated = "price_ramp_updated"
        case priceRampDeleted = "price_ramp_deleted"
        case omnichannelSubscriptionItemMrrUpdated = "omnichannel_subscription_item_mrr_updated"
        case ledgerAccountBalanceUpdated = "ledger_account_balance_updated"
        case grantBlocksCreated = "grant_blocks_created"
        case grantBlocksUpdated = "grant_blocks_updated"
        case ledgerUpdated = "ledger_updated"
        case businessRuleCreated = "business_rule_created"
        case businessRuleUpdated = "business_rule_updated"
        case businessRuleActivated = "business_rule_activated"
        case businessRuleDeactivated = "business_rule_deactivated"
        case businessRuleDeleted = "business_rule_deleted"
        case businessRuleReleased = "business_rule_released"
        case vaultTokenCreated = "vault_token_created"
        case vaultTokenUpdated = "vault_token_updated"
        case vaultTokenDeleted = "vault_token_deleted"
        case chargebackInitiated = "chargeback_initiated"
        case chargebackWon = "chargeback_won"
        case chargebackLost = "chargeback_lost"
        case businessRulesetCreated = "business_ruleset_created"
        case businessRulesetUpdated = "business_ruleset_updated"
        case businessRulesetActivated = "business_ruleset_activated"
        case businessRulesetDeactivated = "business_ruleset_deactivated"
        case businessRulesetDeleted = "business_ruleset_deleted"
        case collectionsReminderSequenceCreated = "collections_reminder_sequence_created"
        case collectionsReminderSequencePaused = "collections_reminder_sequence_paused"
        case collectionsReminderSequenceResumed = "collections_reminder_sequence_resumed"
        case collectionsReminderSequenceCompleted = "collections_reminder_sequence_completed"
        case collectionsPaymentPromiseCreated = "collections_payment_promise_created"
        case collectionsPaymentPromiseUpdated = "collections_payment_promise_updated"
        case collectionsPaymentPromiseFulfilled = "collections_payment_promise_fulfilled"
        case collectionsPaymentPromiseCancelled = "collections_payment_promise_cancelled"
        case collectionsPaymentPromiseBroken = "collections_payment_promise_broken"
        case collectionsDisputeCreated = "collections_dispute_created"
        case collectionsDisputeUpdated = "collections_dispute_updated"
        case collectionsDisputeResolved = "collections_dispute_resolved"
        case collectionsDisputeWithdrawn = "collections_dispute_withdrawn"
        case emailMessageReceived = "email_message_received"
        case privateNoteAdded = "private_note_added"
    }
}

extension ChargebeeContracts5.Events.Request.ListQuery.EventType {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case couponCreated = "coupon_created"
        case couponUpdated = "coupon_updated"
        case couponDeleted = "coupon_deleted"
        case couponSetCreated = "coupon_set_created"
        case couponSetUpdated = "coupon_set_updated"
        case couponSetDeleted = "coupon_set_deleted"
        case couponCodesAdded = "coupon_codes_added"
        case couponCodesDeleted = "coupon_codes_deleted"
        case couponCodesUpdated = "coupon_codes_updated"
        case customerCreated = "customer_created"
        case customerChanged = "customer_changed"
        case customerDeleted = "customer_deleted"
        case customerMovedOut = "customer_moved_out"
        case customerMovedIn = "customer_moved_in"
        case promotionalCreditsAdded = "promotional_credits_added"
        case promotionalCreditsDeducted = "promotional_credits_deducted"
        case subscriptionCreated = "subscription_created"
        case subscriptionCreatedWithBackdating = "subscription_created_with_backdating"
        case subscriptionStarted = "subscription_started"
        case subscriptionTrialEndReminder = "subscription_trial_end_reminder"
        case subscriptionActivated = "subscription_activated"
        case subscriptionActivatedWithBackdating = "subscription_activated_with_backdating"
        case subscriptionChanged = "subscription_changed"
        case subscriptionTrialExtended = "subscription_trial_extended"
        case mrrUpdated = "mrr_updated"
        case subscriptionChangedWithBackdating = "subscription_changed_with_backdating"
        case subscriptionCancellationScheduled = "subscription_cancellation_scheduled"
        case subscriptionCancellationReminder = "subscription_cancellation_reminder"
        case subscriptionCancelled = "subscription_cancelled"
        case subscriptionCanceledWithBackdating = "subscription_canceled_with_backdating"
        case subscriptionReactivated = "subscription_reactivated"
        case subscriptionReactivatedWithBackdating = "subscription_reactivated_with_backdating"
        case subscriptionRenewed = "subscription_renewed"
        case subscriptionItemsRenewed = "subscription_items_renewed"
        case subscriptionScheduledCancellationRemoved = "subscription_scheduled_cancellation_removed"
        case subscriptionChangesScheduled = "subscription_changes_scheduled"
        case subscriptionScheduledChangesRemoved = "subscription_scheduled_changes_removed"
        case subscriptionShippingAddressUpdated = "subscription_shipping_address_updated"
        case subscriptionDeleted = "subscription_deleted"
        case subscriptionPaused = "subscription_paused"
        case subscriptionPauseScheduled = "subscription_pause_scheduled"
        case subscriptionScheduledPauseRemoved = "subscription_scheduled_pause_removed"
        case subscriptionResumed = "subscription_resumed"
        case subscriptionResumptionScheduled = "subscription_resumption_scheduled"
        case subscriptionScheduledResumptionRemoved = "subscription_scheduled_resumption_removed"
        case subscriptionAdvanceInvoiceScheduleAdded = "subscription_advance_invoice_schedule_added"
        case subscriptionAdvanceInvoiceScheduleUpdated = "subscription_advance_invoice_schedule_updated"
        case subscriptionAdvanceInvoiceScheduleRemoved = "subscription_advance_invoice_schedule_removed"
        case pendingInvoiceCreated = "pending_invoice_created"
        case pendingInvoiceUpdated = "pending_invoice_updated"
        case invoiceGenerated = "invoice_generated"
        case invoiceGeneratedWithBackdating = "invoice_generated_with_backdating"
        case invoiceUpdated = "invoice_updated"
        case invoiceDeleted = "invoice_deleted"
        case creditNoteCreated = "credit_note_created"
        case creditNoteCreatedWithBackdating = "credit_note_created_with_backdating"
        case creditNoteUpdated = "credit_note_updated"
        case creditNoteDeleted = "credit_note_deleted"
        case einvoiceCreated = "einvoice_created"
        case einvoiceUpdated = "einvoice_updated"
        case paymentSchedulesCreated = "payment_schedules_created"
        case paymentSchedulesUpdated = "payment_schedules_updated"
        case paymentScheduleSchemeCreated = "payment_schedule_scheme_created"
        case paymentScheduleSchemeDeleted = "payment_schedule_scheme_deleted"
        case paymentSchedulesCancelled = "payment_schedules_cancelled"
        case subscriptionRenewalReminder = "subscription_renewal_reminder"
        case addUsagesReminder = "add_usages_reminder"
        case paymentDueReminder = "payment_due_reminder"
        case transactionCreated = "transaction_created"
        case transactionUpdated = "transaction_updated"
        case transactionDeleted = "transaction_deleted"
        case paymentSucceeded = "payment_succeeded"
        case paymentFailed = "payment_failed"
        case dunningUpdated = "dunning_updated"
        case retrySegmentAssigned = "retry_segment_assigned"
        case paymentRefunded = "payment_refunded"
        case refundFailed = "refund_failed"
        case paymentInitiated = "payment_initiated"
        case refundInitiated = "refund_initiated"
        case authorizationSucceeded = "authorization_succeeded"
        case authorizationVoided = "authorization_voided"
        case cardAdded = "card_added"
        case cardUpdated = "card_updated"
        case cardExpiryReminder = "card_expiry_reminder"
        case cardExpired = "card_expired"
        case cardDeleted = "card_deleted"
        case paymentSourceAdded = "payment_source_added"
        case paymentSourceUpdated = "payment_source_updated"
        case paymentSourceDeleted = "payment_source_deleted"
        case paymentSourceExpiring = "payment_source_expiring"
        case paymentSourceExpired = "payment_source_expired"
        case paymentSourceLocallyDeleted = "payment_source_locally_deleted"
        case virtualBankAccountAdded = "virtual_bank_account_added"
        case virtualBankAccountUpdated = "virtual_bank_account_updated"
        case virtualBankAccountDeleted = "virtual_bank_account_deleted"
        case tokenCreated = "token_created"
        case tokenConsumed = "token_consumed"
        case tokenExpired = "token_expired"
        case unbilledChargesCreated = "unbilled_charges_created"
        case unbilledChargesVoided = "unbilled_charges_voided"
        case unbilledChargesDeleted = "unbilled_charges_deleted"
        case unbilledChargesInvoiced = "unbilled_charges_invoiced"
        case orderCreated = "order_created"
        case orderUpdated = "order_updated"
        case orderCancelled = "order_cancelled"
        case orderDelivered = "order_delivered"
        case orderReturned = "order_returned"
        case orderReadyToProcess = "order_ready_to_process"
        case orderReadyToShip = "order_ready_to_ship"
        case orderDeleted = "order_deleted"
        case orderResent = "order_resent"
        case quoteCreated = "quote_created"
        case quoteUpdated = "quote_updated"
        case quoteDeleted = "quote_deleted"
        case quoteSignatureCreated = "quote_signature_created"
        case quoteSignatureUpdated = "quote_signature_updated"
        case quoteSignatureSigned = "quote_signature_signed"
        case quoteSignatureDeclined = "quote_signature_declined"
        case quoteSignatureCancelled = "quote_signature_cancelled"
        case taxWithheldRecorded = "tax_withheld_recorded"
        case taxWithheldDeleted = "tax_withheld_deleted"
        case taxWithheldRefunded = "tax_withheld_refunded"
        case giftScheduled = "gift_scheduled"
        case giftUnclaimed = "gift_unclaimed"
        case giftClaimed = "gift_claimed"
        case giftExpired = "gift_expired"
        case giftCancelled = "gift_cancelled"
        case giftUpdated = "gift_updated"
        case hierarchyCreated = "hierarchy_created"
        case hierarchyDeleted = "hierarchy_deleted"
        case paymentIntentCreated = "payment_intent_created"
        case paymentIntentUpdated = "payment_intent_updated"
        case contractTermCreated = "contract_term_created"
        case contractTermRenewed = "contract_term_renewed"
        case contractTermTerminated = "contract_term_terminated"
        case contractTermCompleted = "contract_term_completed"
        case contractTermCancelled = "contract_term_cancelled"
        case itemFamilyCreated = "item_family_created"
        case itemFamilyUpdated = "item_family_updated"
        case itemFamilyDeleted = "item_family_deleted"
        case itemCreated = "item_created"
        case itemUpdated = "item_updated"
        case itemDeleted = "item_deleted"
        case itemPriceCreated = "item_price_created"
        case itemPriceUpdated = "item_price_updated"
        case itemPriceDeleted = "item_price_deleted"
        case attachedItemCreated = "attached_item_created"
        case attachedItemUpdated = "attached_item_updated"
        case attachedItemDeleted = "attached_item_deleted"
        case differentialPriceCreated = "differential_price_created"
        case differentialPriceUpdated = "differential_price_updated"
        case differentialPriceDeleted = "differential_price_deleted"
        case featureCreated = "feature_created"
        case featureUpdated = "feature_updated"
        case featureDeleted = "feature_deleted"
        case featureActivated = "feature_activated"
        case featureReactivated = "feature_reactivated"
        case featureArchived = "feature_archived"
        case itemEntitlementsUpdated = "item_entitlements_updated"
        case entitlementOverridesUpdated = "entitlement_overrides_updated"
        case entitlementOverridesRemoved = "entitlement_overrides_removed"
        case itemEntitlementsRemoved = "item_entitlements_removed"
        case entitlementOverridesAutoRemoved = "entitlement_overrides_auto_removed"
        case subscriptionEntitlementsCreated = "subscription_entitlements_created"
        case subscriptionEntitlementsUpdated = "subscription_entitlements_updated"
        case businessEntityCreated = "business_entity_created"
        case businessEntityUpdated = "business_entity_updated"
        case businessEntityDeleted = "business_entity_deleted"
        case customerBusinessEntityChanged = "customer_business_entity_changed"
        case subscriptionBusinessEntityChanged = "subscription_business_entity_changed"
        case paymentSourceBusinessEntityChanged = "payment_source_business_entity_changed"
        case organizationDetailsCreated = "organization_details_created"
        case organizationDetailsUpdated = "organization_details_updated"
        case purchaseCreated = "purchase_created"
        case voucherCreated = "voucher_created"
        case voucherExpired = "voucher_expired"
        case voucherCreateFailed = "voucher_create_failed"
        case itemPriceEntitlementsUpdated = "item_price_entitlements_updated"
        case itemPriceEntitlementsRemoved = "item_price_entitlements_removed"
        case subscriptionRampCreated = "subscription_ramp_created"
        case subscriptionRampDeleted = "subscription_ramp_deleted"
        case subscriptionRampApplied = "subscription_ramp_applied"
        case subscriptionRampDrafted = "subscription_ramp_drafted"
        case subscriptionRampUpdated = "subscription_ramp_updated"
        case priceVariantCreated = "price_variant_created"
        case priceVariantUpdated = "price_variant_updated"
        case priceVariantDeleted = "price_variant_deleted"
        case customerEntitlementsUpdated = "customer_entitlements_updated"
        case subscriptionMovedIn = "subscription_moved_in"
        case subscriptionMovedOut = "subscription_moved_out"
        case subscriptionMovementFailed = "subscription_movement_failed"
        case omnichannelSubscriptionCreated = "omnichannel_subscription_created"
        case omnichannelSubscriptionItemRenewed = "omnichannel_subscription_item_renewed"
        case omnichannelSubscriptionItemDowngraded = "omnichannel_subscription_item_downgraded"
        case omnichannelSubscriptionItemExpired = "omnichannel_subscription_item_expired"
        case omnichannelSubscriptionItemCancellationScheduled = "omnichannel_subscription_item_cancellation_scheduled"
        case omnichannelSubscriptionItemScheduledCancellationRemoved = "omnichannel_subscription_item_scheduled_cancellation_removed"
        case omnichannelSubscriptionItemResubscribed = "omnichannel_subscription_item_resubscribed"
        case omnichannelSubscriptionItemUpgraded = "omnichannel_subscription_item_upgraded"
        case omnichannelSubscriptionItemCancelled = "omnichannel_subscription_item_cancelled"
        case omnichannelSubscriptionImported = "omnichannel_subscription_imported"
        case omnichannelSubscriptionItemGracePeriodStarted = "omnichannel_subscription_item_grace_period_started"
        case omnichannelSubscriptionItemGracePeriodExpired = "omnichannel_subscription_item_grace_period_expired"
        case omnichannelSubscriptionItemDunningStarted = "omnichannel_subscription_item_dunning_started"
        case omnichannelSubscriptionItemDunningExpired = "omnichannel_subscription_item_dunning_expired"
        case ruleCreated = "rule_created"
        case ruleUpdated = "rule_updated"
        case ruleDeleted = "rule_deleted"
        case recordPurchaseFailed = "record_purchase_failed"
        case omnichannelSubscriptionItemChangeScheduled = "omnichannel_subscription_item_change_scheduled"
        case omnichannelSubscriptionItemScheduledChangeRemoved = "omnichannel_subscription_item_scheduled_change_removed"
        case omnichannelSubscriptionItemReactivated = "omnichannel_subscription_item_reactivated"
        case salesOrderCreated = "sales_order_created"
        case salesOrderUpdated = "sales_order_updated"
        case omnichannelSubscriptionItemChanged = "omnichannel_subscription_item_changed"
        case omnichannelSubscriptionItemPaused = "omnichannel_subscription_item_paused"
        case omnichannelSubscriptionItemResumed = "omnichannel_subscription_item_resumed"
        case omnichannelOneTimeOrderCreated = "omnichannel_one_time_order_created"
        case omnichannelOneTimeOrderItemCancelled = "omnichannel_one_time_order_item_cancelled"
        case usageFileIngested = "usage_file_ingested"
        case omnichannelSubscriptionItemPauseScheduled = "omnichannel_subscription_item_pause_scheduled"
        case omnichannelSubscriptionMovedIn = "omnichannel_subscription_moved_in"
        case omnichannelTransactionCreated = "omnichannel_transaction_created"
        case alertStatusChanged = "alert_status_changed"
        case omnichannelSubscriptionItemUpdated = "omnichannel_subscription_item_updated"
        case omnichannelSubscriptionItemRecovered = "omnichannel_subscription_item_recovered"
        case priceRampCreated = "price_ramp_created"
        case priceRampUpdated = "price_ramp_updated"
        case priceRampDeleted = "price_ramp_deleted"
        case omnichannelSubscriptionItemMrrUpdated = "omnichannel_subscription_item_mrr_updated"
        case ledgerAccountBalanceUpdated = "ledger_account_balance_updated"
        case grantBlocksCreated = "grant_blocks_created"
        case grantBlocksUpdated = "grant_blocks_updated"
        case ledgerUpdated = "ledger_updated"
        case businessRuleCreated = "business_rule_created"
        case businessRuleUpdated = "business_rule_updated"
        case businessRuleActivated = "business_rule_activated"
        case businessRuleDeactivated = "business_rule_deactivated"
        case businessRuleDeleted = "business_rule_deleted"
        case businessRuleReleased = "business_rule_released"
        case vaultTokenCreated = "vault_token_created"
        case vaultTokenUpdated = "vault_token_updated"
        case vaultTokenDeleted = "vault_token_deleted"
        case chargebackInitiated = "chargeback_initiated"
        case chargebackWon = "chargeback_won"
        case chargebackLost = "chargeback_lost"
        case businessRulesetCreated = "business_ruleset_created"
        case businessRulesetUpdated = "business_ruleset_updated"
        case businessRulesetActivated = "business_ruleset_activated"
        case businessRulesetDeactivated = "business_ruleset_deactivated"
        case businessRulesetDeleted = "business_ruleset_deleted"
        case collectionsReminderSequenceCreated = "collections_reminder_sequence_created"
        case collectionsReminderSequencePaused = "collections_reminder_sequence_paused"
        case collectionsReminderSequenceResumed = "collections_reminder_sequence_resumed"
        case collectionsReminderSequenceCompleted = "collections_reminder_sequence_completed"
        case collectionsPaymentPromiseCreated = "collections_payment_promise_created"
        case collectionsPaymentPromiseUpdated = "collections_payment_promise_updated"
        case collectionsPaymentPromiseFulfilled = "collections_payment_promise_fulfilled"
        case collectionsPaymentPromiseCancelled = "collections_payment_promise_cancelled"
        case collectionsPaymentPromiseBroken = "collections_payment_promise_broken"
        case collectionsDisputeCreated = "collections_dispute_created"
        case collectionsDisputeUpdated = "collections_dispute_updated"
        case collectionsDisputeResolved = "collections_dispute_resolved"
        case collectionsDisputeWithdrawn = "collections_dispute_withdrawn"
        case emailMessageReceived = "email_message_received"
        case privateNoteAdded = "private_note_added"
    }
}

extension ChargebeeContracts5.Events.Request.ListQuery.EventType {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case couponCreated = "coupon_created"
        case couponUpdated = "coupon_updated"
        case couponDeleted = "coupon_deleted"
        case couponSetCreated = "coupon_set_created"
        case couponSetUpdated = "coupon_set_updated"
        case couponSetDeleted = "coupon_set_deleted"
        case couponCodesAdded = "coupon_codes_added"
        case couponCodesDeleted = "coupon_codes_deleted"
        case couponCodesUpdated = "coupon_codes_updated"
        case customerCreated = "customer_created"
        case customerChanged = "customer_changed"
        case customerDeleted = "customer_deleted"
        case customerMovedOut = "customer_moved_out"
        case customerMovedIn = "customer_moved_in"
        case promotionalCreditsAdded = "promotional_credits_added"
        case promotionalCreditsDeducted = "promotional_credits_deducted"
        case subscriptionCreated = "subscription_created"
        case subscriptionCreatedWithBackdating = "subscription_created_with_backdating"
        case subscriptionStarted = "subscription_started"
        case subscriptionTrialEndReminder = "subscription_trial_end_reminder"
        case subscriptionActivated = "subscription_activated"
        case subscriptionActivatedWithBackdating = "subscription_activated_with_backdating"
        case subscriptionChanged = "subscription_changed"
        case subscriptionTrialExtended = "subscription_trial_extended"
        case mrrUpdated = "mrr_updated"
        case subscriptionChangedWithBackdating = "subscription_changed_with_backdating"
        case subscriptionCancellationScheduled = "subscription_cancellation_scheduled"
        case subscriptionCancellationReminder = "subscription_cancellation_reminder"
        case subscriptionCancelled = "subscription_cancelled"
        case subscriptionCanceledWithBackdating = "subscription_canceled_with_backdating"
        case subscriptionReactivated = "subscription_reactivated"
        case subscriptionReactivatedWithBackdating = "subscription_reactivated_with_backdating"
        case subscriptionRenewed = "subscription_renewed"
        case subscriptionItemsRenewed = "subscription_items_renewed"
        case subscriptionScheduledCancellationRemoved = "subscription_scheduled_cancellation_removed"
        case subscriptionChangesScheduled = "subscription_changes_scheduled"
        case subscriptionScheduledChangesRemoved = "subscription_scheduled_changes_removed"
        case subscriptionShippingAddressUpdated = "subscription_shipping_address_updated"
        case subscriptionDeleted = "subscription_deleted"
        case subscriptionPaused = "subscription_paused"
        case subscriptionPauseScheduled = "subscription_pause_scheduled"
        case subscriptionScheduledPauseRemoved = "subscription_scheduled_pause_removed"
        case subscriptionResumed = "subscription_resumed"
        case subscriptionResumptionScheduled = "subscription_resumption_scheduled"
        case subscriptionScheduledResumptionRemoved = "subscription_scheduled_resumption_removed"
        case subscriptionAdvanceInvoiceScheduleAdded = "subscription_advance_invoice_schedule_added"
        case subscriptionAdvanceInvoiceScheduleUpdated = "subscription_advance_invoice_schedule_updated"
        case subscriptionAdvanceInvoiceScheduleRemoved = "subscription_advance_invoice_schedule_removed"
        case pendingInvoiceCreated = "pending_invoice_created"
        case pendingInvoiceUpdated = "pending_invoice_updated"
        case invoiceGenerated = "invoice_generated"
        case invoiceGeneratedWithBackdating = "invoice_generated_with_backdating"
        case invoiceUpdated = "invoice_updated"
        case invoiceDeleted = "invoice_deleted"
        case creditNoteCreated = "credit_note_created"
        case creditNoteCreatedWithBackdating = "credit_note_created_with_backdating"
        case creditNoteUpdated = "credit_note_updated"
        case creditNoteDeleted = "credit_note_deleted"
        case einvoiceCreated = "einvoice_created"
        case einvoiceUpdated = "einvoice_updated"
        case paymentSchedulesCreated = "payment_schedules_created"
        case paymentSchedulesUpdated = "payment_schedules_updated"
        case paymentScheduleSchemeCreated = "payment_schedule_scheme_created"
        case paymentScheduleSchemeDeleted = "payment_schedule_scheme_deleted"
        case paymentSchedulesCancelled = "payment_schedules_cancelled"
        case subscriptionRenewalReminder = "subscription_renewal_reminder"
        case addUsagesReminder = "add_usages_reminder"
        case paymentDueReminder = "payment_due_reminder"
        case transactionCreated = "transaction_created"
        case transactionUpdated = "transaction_updated"
        case transactionDeleted = "transaction_deleted"
        case paymentSucceeded = "payment_succeeded"
        case paymentFailed = "payment_failed"
        case dunningUpdated = "dunning_updated"
        case retrySegmentAssigned = "retry_segment_assigned"
        case paymentRefunded = "payment_refunded"
        case refundFailed = "refund_failed"
        case paymentInitiated = "payment_initiated"
        case refundInitiated = "refund_initiated"
        case authorizationSucceeded = "authorization_succeeded"
        case authorizationVoided = "authorization_voided"
        case cardAdded = "card_added"
        case cardUpdated = "card_updated"
        case cardExpiryReminder = "card_expiry_reminder"
        case cardExpired = "card_expired"
        case cardDeleted = "card_deleted"
        case paymentSourceAdded = "payment_source_added"
        case paymentSourceUpdated = "payment_source_updated"
        case paymentSourceDeleted = "payment_source_deleted"
        case paymentSourceExpiring = "payment_source_expiring"
        case paymentSourceExpired = "payment_source_expired"
        case paymentSourceLocallyDeleted = "payment_source_locally_deleted"
        case virtualBankAccountAdded = "virtual_bank_account_added"
        case virtualBankAccountUpdated = "virtual_bank_account_updated"
        case virtualBankAccountDeleted = "virtual_bank_account_deleted"
        case tokenCreated = "token_created"
        case tokenConsumed = "token_consumed"
        case tokenExpired = "token_expired"
        case unbilledChargesCreated = "unbilled_charges_created"
        case unbilledChargesVoided = "unbilled_charges_voided"
        case unbilledChargesDeleted = "unbilled_charges_deleted"
        case unbilledChargesInvoiced = "unbilled_charges_invoiced"
        case orderCreated = "order_created"
        case orderUpdated = "order_updated"
        case orderCancelled = "order_cancelled"
        case orderDelivered = "order_delivered"
        case orderReturned = "order_returned"
        case orderReadyToProcess = "order_ready_to_process"
        case orderReadyToShip = "order_ready_to_ship"
        case orderDeleted = "order_deleted"
        case orderResent = "order_resent"
        case quoteCreated = "quote_created"
        case quoteUpdated = "quote_updated"
        case quoteDeleted = "quote_deleted"
        case quoteSignatureCreated = "quote_signature_created"
        case quoteSignatureUpdated = "quote_signature_updated"
        case quoteSignatureSigned = "quote_signature_signed"
        case quoteSignatureDeclined = "quote_signature_declined"
        case quoteSignatureCancelled = "quote_signature_cancelled"
        case taxWithheldRecorded = "tax_withheld_recorded"
        case taxWithheldDeleted = "tax_withheld_deleted"
        case taxWithheldRefunded = "tax_withheld_refunded"
        case giftScheduled = "gift_scheduled"
        case giftUnclaimed = "gift_unclaimed"
        case giftClaimed = "gift_claimed"
        case giftExpired = "gift_expired"
        case giftCancelled = "gift_cancelled"
        case giftUpdated = "gift_updated"
        case hierarchyCreated = "hierarchy_created"
        case hierarchyDeleted = "hierarchy_deleted"
        case paymentIntentCreated = "payment_intent_created"
        case paymentIntentUpdated = "payment_intent_updated"
        case contractTermCreated = "contract_term_created"
        case contractTermRenewed = "contract_term_renewed"
        case contractTermTerminated = "contract_term_terminated"
        case contractTermCompleted = "contract_term_completed"
        case contractTermCancelled = "contract_term_cancelled"
        case itemFamilyCreated = "item_family_created"
        case itemFamilyUpdated = "item_family_updated"
        case itemFamilyDeleted = "item_family_deleted"
        case itemCreated = "item_created"
        case itemUpdated = "item_updated"
        case itemDeleted = "item_deleted"
        case itemPriceCreated = "item_price_created"
        case itemPriceUpdated = "item_price_updated"
        case itemPriceDeleted = "item_price_deleted"
        case attachedItemCreated = "attached_item_created"
        case attachedItemUpdated = "attached_item_updated"
        case attachedItemDeleted = "attached_item_deleted"
        case differentialPriceCreated = "differential_price_created"
        case differentialPriceUpdated = "differential_price_updated"
        case differentialPriceDeleted = "differential_price_deleted"
        case featureCreated = "feature_created"
        case featureUpdated = "feature_updated"
        case featureDeleted = "feature_deleted"
        case featureActivated = "feature_activated"
        case featureReactivated = "feature_reactivated"
        case featureArchived = "feature_archived"
        case itemEntitlementsUpdated = "item_entitlements_updated"
        case entitlementOverridesUpdated = "entitlement_overrides_updated"
        case entitlementOverridesRemoved = "entitlement_overrides_removed"
        case itemEntitlementsRemoved = "item_entitlements_removed"
        case entitlementOverridesAutoRemoved = "entitlement_overrides_auto_removed"
        case subscriptionEntitlementsCreated = "subscription_entitlements_created"
        case subscriptionEntitlementsUpdated = "subscription_entitlements_updated"
        case businessEntityCreated = "business_entity_created"
        case businessEntityUpdated = "business_entity_updated"
        case businessEntityDeleted = "business_entity_deleted"
        case customerBusinessEntityChanged = "customer_business_entity_changed"
        case subscriptionBusinessEntityChanged = "subscription_business_entity_changed"
        case paymentSourceBusinessEntityChanged = "payment_source_business_entity_changed"
        case organizationDetailsCreated = "organization_details_created"
        case organizationDetailsUpdated = "organization_details_updated"
        case purchaseCreated = "purchase_created"
        case voucherCreated = "voucher_created"
        case voucherExpired = "voucher_expired"
        case voucherCreateFailed = "voucher_create_failed"
        case itemPriceEntitlementsUpdated = "item_price_entitlements_updated"
        case itemPriceEntitlementsRemoved = "item_price_entitlements_removed"
        case subscriptionRampCreated = "subscription_ramp_created"
        case subscriptionRampDeleted = "subscription_ramp_deleted"
        case subscriptionRampApplied = "subscription_ramp_applied"
        case subscriptionRampDrafted = "subscription_ramp_drafted"
        case subscriptionRampUpdated = "subscription_ramp_updated"
        case priceVariantCreated = "price_variant_created"
        case priceVariantUpdated = "price_variant_updated"
        case priceVariantDeleted = "price_variant_deleted"
        case customerEntitlementsUpdated = "customer_entitlements_updated"
        case subscriptionMovedIn = "subscription_moved_in"
        case subscriptionMovedOut = "subscription_moved_out"
        case subscriptionMovementFailed = "subscription_movement_failed"
        case omnichannelSubscriptionCreated = "omnichannel_subscription_created"
        case omnichannelSubscriptionItemRenewed = "omnichannel_subscription_item_renewed"
        case omnichannelSubscriptionItemDowngraded = "omnichannel_subscription_item_downgraded"
        case omnichannelSubscriptionItemExpired = "omnichannel_subscription_item_expired"
        case omnichannelSubscriptionItemCancellationScheduled = "omnichannel_subscription_item_cancellation_scheduled"
        case omnichannelSubscriptionItemScheduledCancellationRemoved = "omnichannel_subscription_item_scheduled_cancellation_removed"
        case omnichannelSubscriptionItemResubscribed = "omnichannel_subscription_item_resubscribed"
        case omnichannelSubscriptionItemUpgraded = "omnichannel_subscription_item_upgraded"
        case omnichannelSubscriptionItemCancelled = "omnichannel_subscription_item_cancelled"
        case omnichannelSubscriptionImported = "omnichannel_subscription_imported"
        case omnichannelSubscriptionItemGracePeriodStarted = "omnichannel_subscription_item_grace_period_started"
        case omnichannelSubscriptionItemGracePeriodExpired = "omnichannel_subscription_item_grace_period_expired"
        case omnichannelSubscriptionItemDunningStarted = "omnichannel_subscription_item_dunning_started"
        case omnichannelSubscriptionItemDunningExpired = "omnichannel_subscription_item_dunning_expired"
        case ruleCreated = "rule_created"
        case ruleUpdated = "rule_updated"
        case ruleDeleted = "rule_deleted"
        case recordPurchaseFailed = "record_purchase_failed"
        case omnichannelSubscriptionItemChangeScheduled = "omnichannel_subscription_item_change_scheduled"
        case omnichannelSubscriptionItemScheduledChangeRemoved = "omnichannel_subscription_item_scheduled_change_removed"
        case omnichannelSubscriptionItemReactivated = "omnichannel_subscription_item_reactivated"
        case salesOrderCreated = "sales_order_created"
        case salesOrderUpdated = "sales_order_updated"
        case omnichannelSubscriptionItemChanged = "omnichannel_subscription_item_changed"
        case omnichannelSubscriptionItemPaused = "omnichannel_subscription_item_paused"
        case omnichannelSubscriptionItemResumed = "omnichannel_subscription_item_resumed"
        case omnichannelOneTimeOrderCreated = "omnichannel_one_time_order_created"
        case omnichannelOneTimeOrderItemCancelled = "omnichannel_one_time_order_item_cancelled"
        case usageFileIngested = "usage_file_ingested"
        case omnichannelSubscriptionItemPauseScheduled = "omnichannel_subscription_item_pause_scheduled"
        case omnichannelSubscriptionMovedIn = "omnichannel_subscription_moved_in"
        case omnichannelTransactionCreated = "omnichannel_transaction_created"
        case alertStatusChanged = "alert_status_changed"
        case omnichannelSubscriptionItemUpdated = "omnichannel_subscription_item_updated"
        case omnichannelSubscriptionItemRecovered = "omnichannel_subscription_item_recovered"
        case priceRampCreated = "price_ramp_created"
        case priceRampUpdated = "price_ramp_updated"
        case priceRampDeleted = "price_ramp_deleted"
        case omnichannelSubscriptionItemMrrUpdated = "omnichannel_subscription_item_mrr_updated"
        case ledgerAccountBalanceUpdated = "ledger_account_balance_updated"
        case grantBlocksCreated = "grant_blocks_created"
        case grantBlocksUpdated = "grant_blocks_updated"
        case ledgerUpdated = "ledger_updated"
        case businessRuleCreated = "business_rule_created"
        case businessRuleUpdated = "business_rule_updated"
        case businessRuleActivated = "business_rule_activated"
        case businessRuleDeactivated = "business_rule_deactivated"
        case businessRuleDeleted = "business_rule_deleted"
        case businessRuleReleased = "business_rule_released"
        case vaultTokenCreated = "vault_token_created"
        case vaultTokenUpdated = "vault_token_updated"
        case vaultTokenDeleted = "vault_token_deleted"
        case chargebackInitiated = "chargeback_initiated"
        case chargebackWon = "chargeback_won"
        case chargebackLost = "chargeback_lost"
        case businessRulesetCreated = "business_ruleset_created"
        case businessRulesetUpdated = "business_ruleset_updated"
        case businessRulesetActivated = "business_ruleset_activated"
        case businessRulesetDeactivated = "business_ruleset_deactivated"
        case businessRulesetDeleted = "business_ruleset_deleted"
        case collectionsReminderSequenceCreated = "collections_reminder_sequence_created"
        case collectionsReminderSequencePaused = "collections_reminder_sequence_paused"
        case collectionsReminderSequenceResumed = "collections_reminder_sequence_resumed"
        case collectionsReminderSequenceCompleted = "collections_reminder_sequence_completed"
        case collectionsPaymentPromiseCreated = "collections_payment_promise_created"
        case collectionsPaymentPromiseUpdated = "collections_payment_promise_updated"
        case collectionsPaymentPromiseFulfilled = "collections_payment_promise_fulfilled"
        case collectionsPaymentPromiseCancelled = "collections_payment_promise_cancelled"
        case collectionsPaymentPromiseBroken = "collections_payment_promise_broken"
        case collectionsDisputeCreated = "collections_dispute_created"
        case collectionsDisputeUpdated = "collections_dispute_updated"
        case collectionsDisputeResolved = "collections_dispute_resolved"
        case collectionsDisputeWithdrawn = "collections_dispute_withdrawn"
        case emailMessageReceived = "email_message_received"
        case privateNoteAdded = "private_note_added"
    }
}

extension ChargebeeContracts5.Events.Request.ListQuery.Source.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Events.Request.ListQuery.Source.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Events.Request.ListQuery.Source.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Events.Request.ListQuery.Source.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Events.Request.ListQuery.Source {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adminConsole = "admin_console"
        case api
        case scheduledJob = "scheduled_job"
        case hostedPage = "hosted_page"
        case portal
        case system
        case none
        case jsApi = "js_api"
        case migration
        case bulkOperation = "bulk_operation"
        case externalService = "external_service"
        case mcp
        case copilot
        case agent
    }
}

extension ChargebeeContracts5.Events.Request.ListQuery.Source {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adminConsole = "admin_console"
        case api
        case scheduledJob = "scheduled_job"
        case hostedPage = "hosted_page"
        case portal
        case system
        case none
        case jsApi = "js_api"
        case migration
        case bulkOperation = "bulk_operation"
        case externalService = "external_service"
        case mcp
        case copilot
        case agent
    }
}

extension ChargebeeContracts5.Events.Request.ListQuery.Source {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adminConsole = "admin_console"
        case api
        case scheduledJob = "scheduled_job"
        case hostedPage = "hosted_page"
        case portal
        case system
        case none
        case jsApi = "js_api"
        case migration
        case bulkOperation = "bulk_operation"
        case externalService = "external_service"
        case mcp
        case copilot
        case agent
    }
}

extension ChargebeeContracts5.Events.Request.ListQuery.Source {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adminConsole = "admin_console"
        case api
        case scheduledJob = "scheduled_job"
        case hostedPage = "hosted_page"
        case portal
        case system
        case none
        case jsApi = "js_api"
        case migration
        case bulkOperation = "bulk_operation"
        case externalService = "external_service"
        case mcp
        case copilot
        case agent
    }
}

extension ChargebeeContracts5.Events.Request.ListQuery {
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

extension ChargebeeContracts5.Events.Request.ListQuery {
    @Form(keys: .snake)
    public struct WebhookStatus: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Events.Request.ListQuery.WebhookStatus.Is?
        public var isNot: ChargebeeContracts5.Events.Request.ListQuery.WebhookStatus.IsNot?
        public var `in`: ChargebeeContracts5.Events.Request.ListQuery.WebhookStatus.In?
        public var notIn: ChargebeeContracts5.Events.Request.ListQuery.WebhookStatus.NotIn?

        public init(
            is: ChargebeeContracts5.Events.Request.ListQuery.WebhookStatus.Is? = nil,
            isNot: ChargebeeContracts5.Events.Request.ListQuery.WebhookStatus.IsNot? = nil,
            in: ChargebeeContracts5.Events.Request.ListQuery.WebhookStatus.In? = nil,
            notIn: ChargebeeContracts5.Events.Request.ListQuery.WebhookStatus.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Events.Request.ListQuery {
    @Form(keys: .snake)
    public struct EventType: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Events.Request.ListQuery.EventType.Is?
        public var isNot: ChargebeeContracts5.Events.Request.ListQuery.EventType.IsNot?
        public var `in`: ChargebeeContracts5.Events.Request.ListQuery.EventType.In?
        public var notIn: ChargebeeContracts5.Events.Request.ListQuery.EventType.NotIn?

        public init(
            is: ChargebeeContracts5.Events.Request.ListQuery.EventType.Is? = nil,
            isNot: ChargebeeContracts5.Events.Request.ListQuery.EventType.IsNot? = nil,
            in: ChargebeeContracts5.Events.Request.ListQuery.EventType.In? = nil,
            notIn: ChargebeeContracts5.Events.Request.ListQuery.EventType.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Events.Request.ListQuery {
    @Form(keys: .snake)
    public struct Source: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Events.Request.ListQuery.Source.Is?
        public var isNot: ChargebeeContracts5.Events.Request.ListQuery.Source.IsNot?
        public var `in`: ChargebeeContracts5.Events.Request.ListQuery.Source.In?
        public var notIn: ChargebeeContracts5.Events.Request.ListQuery.Source.NotIn?

        public init(
            is: ChargebeeContracts5.Events.Request.ListQuery.Source.Is? = nil,
            isNot: ChargebeeContracts5.Events.Request.ListQuery.Source.IsNot? = nil,
            in: ChargebeeContracts5.Events.Request.ListQuery.Source.In? = nil,
            notIn: ChargebeeContracts5.Events.Request.ListQuery.Source.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Events.Request.ListQuery {
    @Form(keys: .snake)
    public struct OccurredAt: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.Events.Request.ListQuery {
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

extension ChargebeeContracts5.Events.Request.ListHeaders {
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

extension ChargebeeContracts5.Events.Request.ListHeaders {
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

extension ChargebeeContracts5.Events.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListValue: Hashable, Sendable, JSON.Coded {
        public var event: Chargebee.Event

        public init(event: Chargebee.Event) {
            self.event = event
        }
    }
}

extension ChargebeeContracts5.Events.Request.GetHeaders {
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

extension ChargebeeContracts5.Events.Request.GetHeaders {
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
