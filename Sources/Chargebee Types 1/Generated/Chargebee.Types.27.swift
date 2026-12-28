public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Event: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var occurredAt: Int64
        public var source: Chargebee.Event.Source
        public var content: JSON
        public var user: String?
        public var eventType: Chargebee.Event.EventType?
        public var siteId: String?
        public var apiVersion: Chargebee.Event.ApiVersion?
        public var originUser: String?
        public var webhooks: [Chargebee.Event.Webhooks]?

        public init(
            id: String,
            occurredAt: Int64,
            source: Chargebee.Event.Source,
            content: JSON,
            user: String? = nil,
            eventType: Chargebee.Event.EventType? = nil,
            siteId: String? = nil,
            apiVersion: Chargebee.Event.ApiVersion? = nil,
            originUser: String? = nil,
            webhooks: [Chargebee.Event.Webhooks]? = nil
        ) {
            self.id = id
            self.occurredAt = occurredAt
            self.source = source
            self.content = content
            self.user = user
            self.eventType = eventType
            self.siteId = siteId
            self.apiVersion = apiVersion
            self.originUser = originUser
            self.webhooks = webhooks
        }
    }
}

extension Chargebee.Event.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "admin_console": .adminConsole
            case "api": .api
            case "scheduled_job": .scheduledJob
            case "hosted_page": .hostedPage
            case "portal": .portal
            case "system": .system
            case "none": .none
            case "js_api": .jsApi
            case "migration": .migration
            case "bulk_operation": .bulkOperation
            case "external_service": .externalService
            case "mcp": .mcp
            case "copilot": .copilot
            case "agent": .agent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adminConsole: "admin_console"
        case .api: "api"
        case .scheduledJob: "scheduled_job"
        case .hostedPage: "hosted_page"
        case .portal: "portal"
        case .system: "system"
        case .none: "none"
        case .jsApi: "js_api"
        case .migration: "migration"
        case .bulkOperation: "bulk_operation"
        case .externalService: "external_service"
        case .mcp: "mcp"
        case .copilot: "copilot"
        case .agent: "agent"
        case .other(let value): value
        }
    }
}

extension Chargebee.Event.EventType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "coupon_created": .couponCreated
            case "coupon_updated": .couponUpdated
            case "coupon_deleted": .couponDeleted
            case "coupon_set_created": .couponSetCreated
            case "coupon_set_updated": .couponSetUpdated
            case "coupon_set_deleted": .couponSetDeleted
            case "coupon_codes_added": .couponCodesAdded
            case "coupon_codes_deleted": .couponCodesDeleted
            case "coupon_codes_updated": .couponCodesUpdated
            case "customer_created": .customerCreated
            case "customer_changed": .customerChanged
            case "customer_deleted": .customerDeleted
            case "customer_moved_out": .customerMovedOut
            case "customer_moved_in": .customerMovedIn
            case "promotional_credits_added": .promotionalCreditsAdded
            case "promotional_credits_deducted": .promotionalCreditsDeducted
            case "subscription_created": .subscriptionCreated
            case "subscription_created_with_backdating": .subscriptionCreatedWithBackdating
            case "subscription_started": .subscriptionStarted
            case "subscription_trial_end_reminder": .subscriptionTrialEndReminder
            case "subscription_activated": .subscriptionActivated
            case "subscription_activated_with_backdating": .subscriptionActivatedWithBackdating
            case "subscription_changed": .subscriptionChanged
            case "subscription_trial_extended": .subscriptionTrialExtended
            case "mrr_updated": .mrrUpdated
            case "subscription_changed_with_backdating": .subscriptionChangedWithBackdating
            case "subscription_cancellation_scheduled": .subscriptionCancellationScheduled
            case "subscription_cancellation_reminder": .subscriptionCancellationReminder
            case "subscription_cancelled": .subscriptionCancelled
            case "subscription_canceled_with_backdating": .subscriptionCanceledWithBackdating
            case "subscription_reactivated": .subscriptionReactivated
            case "subscription_reactivated_with_backdating": .subscriptionReactivatedWithBackdating
            case "subscription_renewed": .subscriptionRenewed
            case "subscription_items_renewed": .subscriptionItemsRenewed
            case "subscription_scheduled_cancellation_removed": .subscriptionScheduledCancellationRemoved
            case "subscription_changes_scheduled": .subscriptionChangesScheduled
            case "subscription_scheduled_changes_removed": .subscriptionScheduledChangesRemoved
            case "subscription_shipping_address_updated": .subscriptionShippingAddressUpdated
            case "subscription_deleted": .subscriptionDeleted
            case "subscription_paused": .subscriptionPaused
            case "subscription_pause_scheduled": .subscriptionPauseScheduled
            case "subscription_scheduled_pause_removed": .subscriptionScheduledPauseRemoved
            case "subscription_resumed": .subscriptionResumed
            case "subscription_resumption_scheduled": .subscriptionResumptionScheduled
            case "subscription_scheduled_resumption_removed": .subscriptionScheduledResumptionRemoved
            case "subscription_advance_invoice_schedule_added": .subscriptionAdvanceInvoiceScheduleAdded
            case "subscription_advance_invoice_schedule_updated": .subscriptionAdvanceInvoiceScheduleUpdated
            case "subscription_advance_invoice_schedule_removed": .subscriptionAdvanceInvoiceScheduleRemoved
            case "pending_invoice_created": .pendingInvoiceCreated
            case "pending_invoice_updated": .pendingInvoiceUpdated
            case "invoice_generated": .invoiceGenerated
            case "invoice_generated_with_backdating": .invoiceGeneratedWithBackdating
            case "invoice_updated": .invoiceUpdated
            case "invoice_deleted": .invoiceDeleted
            case "credit_note_created": .creditNoteCreated
            case "credit_note_created_with_backdating": .creditNoteCreatedWithBackdating
            case "credit_note_updated": .creditNoteUpdated
            case "credit_note_deleted": .creditNoteDeleted
            case "einvoice_created": .einvoiceCreated
            case "einvoice_updated": .einvoiceUpdated
            case "payment_schedules_created": .paymentSchedulesCreated
            case "payment_schedules_updated": .paymentSchedulesUpdated
            case "payment_schedule_scheme_created": .paymentScheduleSchemeCreated
            case "payment_schedule_scheme_deleted": .paymentScheduleSchemeDeleted
            case "payment_schedules_cancelled": .paymentSchedulesCancelled
            case "subscription_renewal_reminder": .subscriptionRenewalReminder
            case "add_usages_reminder": .addUsagesReminder
            case "payment_due_reminder": .paymentDueReminder
            case "transaction_created": .transactionCreated
            case "transaction_updated": .transactionUpdated
            case "transaction_deleted": .transactionDeleted
            case "payment_succeeded": .paymentSucceeded
            case "payment_failed": .paymentFailed
            case "dunning_updated": .dunningUpdated
            case "retry_segment_assigned": .retrySegmentAssigned
            case "payment_refunded": .paymentRefunded
            case "refund_failed": .refundFailed
            case "payment_initiated": .paymentInitiated
            case "refund_initiated": .refundInitiated
            case "authorization_succeeded": .authorizationSucceeded
            case "authorization_voided": .authorizationVoided
            case "card_added": .cardAdded
            case "card_updated": .cardUpdated
            case "card_expiry_reminder": .cardExpiryReminder
            case "card_expired": .cardExpired
            case "card_deleted": .cardDeleted
            case "payment_source_added": .paymentSourceAdded
            case "payment_source_updated": .paymentSourceUpdated
            case "payment_source_deleted": .paymentSourceDeleted
            case "payment_source_expiring": .paymentSourceExpiring
            case "payment_source_expired": .paymentSourceExpired
            case "payment_source_locally_deleted": .paymentSourceLocallyDeleted
            case "virtual_bank_account_added": .virtualBankAccountAdded
            case "virtual_bank_account_updated": .virtualBankAccountUpdated
            case "virtual_bank_account_deleted": .virtualBankAccountDeleted
            case "token_created": .tokenCreated
            case "token_consumed": .tokenConsumed
            case "token_expired": .tokenExpired
            case "unbilled_charges_created": .unbilledChargesCreated
            case "unbilled_charges_voided": .unbilledChargesVoided
            case "unbilled_charges_deleted": .unbilledChargesDeleted
            case "unbilled_charges_invoiced": .unbilledChargesInvoiced
            case "order_created": .orderCreated
            case "order_updated": .orderUpdated
            case "order_cancelled": .orderCancelled
            case "order_delivered": .orderDelivered
            case "order_returned": .orderReturned
            case "order_ready_to_process": .orderReadyToProcess
            case "order_ready_to_ship": .orderReadyToShip
            case "order_deleted": .orderDeleted
            case "order_resent": .orderResent
            case "quote_created": .quoteCreated
            case "quote_updated": .quoteUpdated
            case "quote_deleted": .quoteDeleted
            case "quote_signature_created": .quoteSignatureCreated
            case "quote_signature_updated": .quoteSignatureUpdated
            case "quote_signature_signed": .quoteSignatureSigned
            case "quote_signature_declined": .quoteSignatureDeclined
            case "quote_signature_cancelled": .quoteSignatureCancelled
            case "tax_withheld_recorded": .taxWithheldRecorded
            case "tax_withheld_deleted": .taxWithheldDeleted
            case "tax_withheld_refunded": .taxWithheldRefunded
            case "gift_scheduled": .giftScheduled
            case "gift_unclaimed": .giftUnclaimed
            case "gift_claimed": .giftClaimed
            case "gift_expired": .giftExpired
            case "gift_cancelled": .giftCancelled
            case "gift_updated": .giftUpdated
            case "hierarchy_created": .hierarchyCreated
            case "hierarchy_deleted": .hierarchyDeleted
            case "payment_intent_created": .paymentIntentCreated
            case "payment_intent_updated": .paymentIntentUpdated
            case "contract_term_created": .contractTermCreated
            case "contract_term_renewed": .contractTermRenewed
            case "contract_term_terminated": .contractTermTerminated
            case "contract_term_completed": .contractTermCompleted
            case "contract_term_cancelled": .contractTermCancelled
            case "item_family_created": .itemFamilyCreated
            case "item_family_updated": .itemFamilyUpdated
            case "item_family_deleted": .itemFamilyDeleted
            case "item_created": .itemCreated
            case "item_updated": .itemUpdated
            case "item_deleted": .itemDeleted
            case "item_price_created": .itemPriceCreated
            case "item_price_updated": .itemPriceUpdated
            case "item_price_deleted": .itemPriceDeleted
            case "attached_item_created": .attachedItemCreated
            case "attached_item_updated": .attachedItemUpdated
            case "attached_item_deleted": .attachedItemDeleted
            case "differential_price_created": .differentialPriceCreated
            case "differential_price_updated": .differentialPriceUpdated
            case "differential_price_deleted": .differentialPriceDeleted
            case "feature_created": .featureCreated
            case "feature_updated": .featureUpdated
            case "feature_deleted": .featureDeleted
            case "feature_activated": .featureActivated
            case "feature_reactivated": .featureReactivated
            case "feature_archived": .featureArchived
            case "item_entitlements_updated": .itemEntitlementsUpdated
            case "entitlement_overrides_updated": .entitlementOverridesUpdated
            case "entitlement_overrides_removed": .entitlementOverridesRemoved
            case "item_entitlements_removed": .itemEntitlementsRemoved
            case "entitlement_overrides_auto_removed": .entitlementOverridesAutoRemoved
            case "subscription_entitlements_created": .subscriptionEntitlementsCreated
            case "subscription_entitlements_updated": .subscriptionEntitlementsUpdated
            case "business_entity_created": .businessEntityCreated
            case "business_entity_updated": .businessEntityUpdated
            case "business_entity_deleted": .businessEntityDeleted
            case "customer_business_entity_changed": .customerBusinessEntityChanged
            case "subscription_business_entity_changed": .subscriptionBusinessEntityChanged
            case "payment_source_business_entity_changed": .paymentSourceBusinessEntityChanged
            case "organization_details_created": .organizationDetailsCreated
            case "organization_details_updated": .organizationDetailsUpdated
            case "purchase_created": .purchaseCreated
            case "voucher_created": .voucherCreated
            case "voucher_expired": .voucherExpired
            case "voucher_create_failed": .voucherCreateFailed
            case "item_price_entitlements_updated": .itemPriceEntitlementsUpdated
            case "item_price_entitlements_removed": .itemPriceEntitlementsRemoved
            case "subscription_ramp_created": .subscriptionRampCreated
            case "subscription_ramp_deleted": .subscriptionRampDeleted
            case "subscription_ramp_applied": .subscriptionRampApplied
            case "subscription_ramp_drafted": .subscriptionRampDrafted
            case "subscription_ramp_updated": .subscriptionRampUpdated
            case "price_variant_created": .priceVariantCreated
            case "price_variant_updated": .priceVariantUpdated
            case "price_variant_deleted": .priceVariantDeleted
            case "customer_entitlements_updated": .customerEntitlementsUpdated
            case "subscription_moved_in": .subscriptionMovedIn
            case "subscription_moved_out": .subscriptionMovedOut
            case "subscription_movement_failed": .subscriptionMovementFailed
            case "omnichannel_subscription_created": .omnichannelSubscriptionCreated
            case "omnichannel_subscription_item_renewed": .omnichannelSubscriptionItemRenewed
            case "omnichannel_subscription_item_downgraded": .omnichannelSubscriptionItemDowngraded
            case "omnichannel_subscription_item_expired": .omnichannelSubscriptionItemExpired
            case "omnichannel_subscription_item_cancellation_scheduled": .omnichannelSubscriptionItemCancellationScheduled
            case "omnichannel_subscription_item_scheduled_cancellation_removed": .omnichannelSubscriptionItemScheduledCancellationRemoved
            case "omnichannel_subscription_item_resubscribed": .omnichannelSubscriptionItemResubscribed
            case "omnichannel_subscription_item_upgraded": .omnichannelSubscriptionItemUpgraded
            case "omnichannel_subscription_item_cancelled": .omnichannelSubscriptionItemCancelled
            case "omnichannel_subscription_imported": .omnichannelSubscriptionImported
            case "omnichannel_subscription_item_grace_period_started": .omnichannelSubscriptionItemGracePeriodStarted
            case "omnichannel_subscription_item_grace_period_expired": .omnichannelSubscriptionItemGracePeriodExpired
            case "omnichannel_subscription_item_dunning_started": .omnichannelSubscriptionItemDunningStarted
            case "omnichannel_subscription_item_dunning_expired": .omnichannelSubscriptionItemDunningExpired
            case "rule_created": .ruleCreated
            case "rule_updated": .ruleUpdated
            case "rule_deleted": .ruleDeleted
            case "record_purchase_failed": .recordPurchaseFailed
            case "omnichannel_subscription_item_change_scheduled": .omnichannelSubscriptionItemChangeScheduled
            case "omnichannel_subscription_item_scheduled_change_removed": .omnichannelSubscriptionItemScheduledChangeRemoved
            case "omnichannel_subscription_item_reactivated": .omnichannelSubscriptionItemReactivated
            case "sales_order_created": .salesOrderCreated
            case "sales_order_updated": .salesOrderUpdated
            case "omnichannel_subscription_item_changed": .omnichannelSubscriptionItemChanged
            case "omnichannel_subscription_item_paused": .omnichannelSubscriptionItemPaused
            case "omnichannel_subscription_item_resumed": .omnichannelSubscriptionItemResumed
            case "omnichannel_one_time_order_created": .omnichannelOneTimeOrderCreated
            case "omnichannel_one_time_order_item_cancelled": .omnichannelOneTimeOrderItemCancelled
            case "usage_file_ingested": .usageFileIngested
            case "omnichannel_subscription_item_pause_scheduled": .omnichannelSubscriptionItemPauseScheduled
            case "omnichannel_subscription_moved_in": .omnichannelSubscriptionMovedIn
            case "omnichannel_transaction_created": .omnichannelTransactionCreated
            case "alert_status_changed": .alertStatusChanged
            case "omnichannel_subscription_item_updated": .omnichannelSubscriptionItemUpdated
            case "omnichannel_subscription_item_recovered": .omnichannelSubscriptionItemRecovered
            case "price_ramp_created": .priceRampCreated
            case "price_ramp_updated": .priceRampUpdated
            case "price_ramp_deleted": .priceRampDeleted
            case "omnichannel_subscription_item_mrr_updated": .omnichannelSubscriptionItemMrrUpdated
            case "ledger_account_balance_updated": .ledgerAccountBalanceUpdated
            case "grant_blocks_created": .grantBlocksCreated
            case "grant_blocks_updated": .grantBlocksUpdated
            case "ledger_updated": .ledgerUpdated
            case "business_rule_created": .businessRuleCreated
            case "business_rule_updated": .businessRuleUpdated
            case "business_rule_activated": .businessRuleActivated
            case "business_rule_deactivated": .businessRuleDeactivated
            case "business_rule_deleted": .businessRuleDeleted
            case "business_rule_released": .businessRuleReleased
            case "vault_token_created": .vaultTokenCreated
            case "vault_token_updated": .vaultTokenUpdated
            case "vault_token_deleted": .vaultTokenDeleted
            case "chargeback_initiated": .chargebackInitiated
            case "chargeback_won": .chargebackWon
            case "chargeback_lost": .chargebackLost
            case "business_ruleset_created": .businessRulesetCreated
            case "business_ruleset_updated": .businessRulesetUpdated
            case "business_ruleset_activated": .businessRulesetActivated
            case "business_ruleset_deactivated": .businessRulesetDeactivated
            case "business_ruleset_deleted": .businessRulesetDeleted
            case "collections_reminder_sequence_created": .collectionsReminderSequenceCreated
            case "collections_reminder_sequence_paused": .collectionsReminderSequencePaused
            case "collections_reminder_sequence_resumed": .collectionsReminderSequenceResumed
            case "collections_reminder_sequence_completed": .collectionsReminderSequenceCompleted
            case "collections_payment_promise_created": .collectionsPaymentPromiseCreated
            case "collections_payment_promise_updated": .collectionsPaymentPromiseUpdated
            case "collections_payment_promise_fulfilled": .collectionsPaymentPromiseFulfilled
            case "collections_payment_promise_cancelled": .collectionsPaymentPromiseCancelled
            case "collections_payment_promise_broken": .collectionsPaymentPromiseBroken
            case "collections_dispute_created": .collectionsDisputeCreated
            case "collections_dispute_updated": .collectionsDisputeUpdated
            case "collections_dispute_resolved": .collectionsDisputeResolved
            case "collections_dispute_withdrawn": .collectionsDisputeWithdrawn
            case "email_message_received": .emailMessageReceived
            case "private_note_added": .privateNoteAdded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .couponCreated: "coupon_created"
        case .couponUpdated: "coupon_updated"
        case .couponDeleted: "coupon_deleted"
        case .couponSetCreated: "coupon_set_created"
        case .couponSetUpdated: "coupon_set_updated"
        case .couponSetDeleted: "coupon_set_deleted"
        case .couponCodesAdded: "coupon_codes_added"
        case .couponCodesDeleted: "coupon_codes_deleted"
        case .couponCodesUpdated: "coupon_codes_updated"
        case .customerCreated: "customer_created"
        case .customerChanged: "customer_changed"
        case .customerDeleted: "customer_deleted"
        case .customerMovedOut: "customer_moved_out"
        case .customerMovedIn: "customer_moved_in"
        case .promotionalCreditsAdded: "promotional_credits_added"
        case .promotionalCreditsDeducted: "promotional_credits_deducted"
        case .subscriptionCreated: "subscription_created"
        case .subscriptionCreatedWithBackdating: "subscription_created_with_backdating"
        case .subscriptionStarted: "subscription_started"
        case .subscriptionTrialEndReminder: "subscription_trial_end_reminder"
        case .subscriptionActivated: "subscription_activated"
        case .subscriptionActivatedWithBackdating: "subscription_activated_with_backdating"
        case .subscriptionChanged: "subscription_changed"
        case .subscriptionTrialExtended: "subscription_trial_extended"
        case .mrrUpdated: "mrr_updated"
        case .subscriptionChangedWithBackdating: "subscription_changed_with_backdating"
        case .subscriptionCancellationScheduled: "subscription_cancellation_scheduled"
        case .subscriptionCancellationReminder: "subscription_cancellation_reminder"
        case .subscriptionCancelled: "subscription_cancelled"
        case .subscriptionCanceledWithBackdating: "subscription_canceled_with_backdating"
        case .subscriptionReactivated: "subscription_reactivated"
        case .subscriptionReactivatedWithBackdating: "subscription_reactivated_with_backdating"
        case .subscriptionRenewed: "subscription_renewed"
        case .subscriptionItemsRenewed: "subscription_items_renewed"
        case .subscriptionScheduledCancellationRemoved: "subscription_scheduled_cancellation_removed"
        case .subscriptionChangesScheduled: "subscription_changes_scheduled"
        case .subscriptionScheduledChangesRemoved: "subscription_scheduled_changes_removed"
        case .subscriptionShippingAddressUpdated: "subscription_shipping_address_updated"
        case .subscriptionDeleted: "subscription_deleted"
        case .subscriptionPaused: "subscription_paused"
        case .subscriptionPauseScheduled: "subscription_pause_scheduled"
        case .subscriptionScheduledPauseRemoved: "subscription_scheduled_pause_removed"
        case .subscriptionResumed: "subscription_resumed"
        case .subscriptionResumptionScheduled: "subscription_resumption_scheduled"
        case .subscriptionScheduledResumptionRemoved: "subscription_scheduled_resumption_removed"
        case .subscriptionAdvanceInvoiceScheduleAdded: "subscription_advance_invoice_schedule_added"
        case .subscriptionAdvanceInvoiceScheduleUpdated: "subscription_advance_invoice_schedule_updated"
        case .subscriptionAdvanceInvoiceScheduleRemoved: "subscription_advance_invoice_schedule_removed"
        case .pendingInvoiceCreated: "pending_invoice_created"
        case .pendingInvoiceUpdated: "pending_invoice_updated"
        case .invoiceGenerated: "invoice_generated"
        case .invoiceGeneratedWithBackdating: "invoice_generated_with_backdating"
        case .invoiceUpdated: "invoice_updated"
        case .invoiceDeleted: "invoice_deleted"
        case .creditNoteCreated: "credit_note_created"
        case .creditNoteCreatedWithBackdating: "credit_note_created_with_backdating"
        case .creditNoteUpdated: "credit_note_updated"
        case .creditNoteDeleted: "credit_note_deleted"
        case .einvoiceCreated: "einvoice_created"
        case .einvoiceUpdated: "einvoice_updated"
        case .paymentSchedulesCreated: "payment_schedules_created"
        case .paymentSchedulesUpdated: "payment_schedules_updated"
        case .paymentScheduleSchemeCreated: "payment_schedule_scheme_created"
        case .paymentScheduleSchemeDeleted: "payment_schedule_scheme_deleted"
        case .paymentSchedulesCancelled: "payment_schedules_cancelled"
        case .subscriptionRenewalReminder: "subscription_renewal_reminder"
        case .addUsagesReminder: "add_usages_reminder"
        case .paymentDueReminder: "payment_due_reminder"
        case .transactionCreated: "transaction_created"
        case .transactionUpdated: "transaction_updated"
        case .transactionDeleted: "transaction_deleted"
        case .paymentSucceeded: "payment_succeeded"
        case .paymentFailed: "payment_failed"
        case .dunningUpdated: "dunning_updated"
        case .retrySegmentAssigned: "retry_segment_assigned"
        case .paymentRefunded: "payment_refunded"
        case .refundFailed: "refund_failed"
        case .paymentInitiated: "payment_initiated"
        case .refundInitiated: "refund_initiated"
        case .authorizationSucceeded: "authorization_succeeded"
        case .authorizationVoided: "authorization_voided"
        case .cardAdded: "card_added"
        case .cardUpdated: "card_updated"
        case .cardExpiryReminder: "card_expiry_reminder"
        case .cardExpired: "card_expired"
        case .cardDeleted: "card_deleted"
        case .paymentSourceAdded: "payment_source_added"
        case .paymentSourceUpdated: "payment_source_updated"
        case .paymentSourceDeleted: "payment_source_deleted"
        case .paymentSourceExpiring: "payment_source_expiring"
        case .paymentSourceExpired: "payment_source_expired"
        case .paymentSourceLocallyDeleted: "payment_source_locally_deleted"
        case .virtualBankAccountAdded: "virtual_bank_account_added"
        case .virtualBankAccountUpdated: "virtual_bank_account_updated"
        case .virtualBankAccountDeleted: "virtual_bank_account_deleted"
        case .tokenCreated: "token_created"
        case .tokenConsumed: "token_consumed"
        case .tokenExpired: "token_expired"
        case .unbilledChargesCreated: "unbilled_charges_created"
        case .unbilledChargesVoided: "unbilled_charges_voided"
        case .unbilledChargesDeleted: "unbilled_charges_deleted"
        case .unbilledChargesInvoiced: "unbilled_charges_invoiced"
        case .orderCreated: "order_created"
        case .orderUpdated: "order_updated"
        case .orderCancelled: "order_cancelled"
        case .orderDelivered: "order_delivered"
        case .orderReturned: "order_returned"
        case .orderReadyToProcess: "order_ready_to_process"
        case .orderReadyToShip: "order_ready_to_ship"
        case .orderDeleted: "order_deleted"
        case .orderResent: "order_resent"
        case .quoteCreated: "quote_created"
        case .quoteUpdated: "quote_updated"
        case .quoteDeleted: "quote_deleted"
        case .quoteSignatureCreated: "quote_signature_created"
        case .quoteSignatureUpdated: "quote_signature_updated"
        case .quoteSignatureSigned: "quote_signature_signed"
        case .quoteSignatureDeclined: "quote_signature_declined"
        case .quoteSignatureCancelled: "quote_signature_cancelled"
        case .taxWithheldRecorded: "tax_withheld_recorded"
        case .taxWithheldDeleted: "tax_withheld_deleted"
        case .taxWithheldRefunded: "tax_withheld_refunded"
        case .giftScheduled: "gift_scheduled"
        case .giftUnclaimed: "gift_unclaimed"
        case .giftClaimed: "gift_claimed"
        case .giftExpired: "gift_expired"
        case .giftCancelled: "gift_cancelled"
        case .giftUpdated: "gift_updated"
        case .hierarchyCreated: "hierarchy_created"
        case .hierarchyDeleted: "hierarchy_deleted"
        case .paymentIntentCreated: "payment_intent_created"
        case .paymentIntentUpdated: "payment_intent_updated"
        case .contractTermCreated: "contract_term_created"
        case .contractTermRenewed: "contract_term_renewed"
        case .contractTermTerminated: "contract_term_terminated"
        case .contractTermCompleted: "contract_term_completed"
        case .contractTermCancelled: "contract_term_cancelled"
        case .itemFamilyCreated: "item_family_created"
        case .itemFamilyUpdated: "item_family_updated"
        case .itemFamilyDeleted: "item_family_deleted"
        case .itemCreated: "item_created"
        case .itemUpdated: "item_updated"
        case .itemDeleted: "item_deleted"
        case .itemPriceCreated: "item_price_created"
        case .itemPriceUpdated: "item_price_updated"
        case .itemPriceDeleted: "item_price_deleted"
        case .attachedItemCreated: "attached_item_created"
        case .attachedItemUpdated: "attached_item_updated"
        case .attachedItemDeleted: "attached_item_deleted"
        case .differentialPriceCreated: "differential_price_created"
        case .differentialPriceUpdated: "differential_price_updated"
        case .differentialPriceDeleted: "differential_price_deleted"
        case .featureCreated: "feature_created"
        case .featureUpdated: "feature_updated"
        case .featureDeleted: "feature_deleted"
        case .featureActivated: "feature_activated"
        case .featureReactivated: "feature_reactivated"
        case .featureArchived: "feature_archived"
        case .itemEntitlementsUpdated: "item_entitlements_updated"
        case .entitlementOverridesUpdated: "entitlement_overrides_updated"
        case .entitlementOverridesRemoved: "entitlement_overrides_removed"
        case .itemEntitlementsRemoved: "item_entitlements_removed"
        case .entitlementOverridesAutoRemoved: "entitlement_overrides_auto_removed"
        case .subscriptionEntitlementsCreated: "subscription_entitlements_created"
        case .subscriptionEntitlementsUpdated: "subscription_entitlements_updated"
        case .businessEntityCreated: "business_entity_created"
        case .businessEntityUpdated: "business_entity_updated"
        case .businessEntityDeleted: "business_entity_deleted"
        case .customerBusinessEntityChanged: "customer_business_entity_changed"
        case .subscriptionBusinessEntityChanged: "subscription_business_entity_changed"
        case .paymentSourceBusinessEntityChanged: "payment_source_business_entity_changed"
        case .organizationDetailsCreated: "organization_details_created"
        case .organizationDetailsUpdated: "organization_details_updated"
        case .purchaseCreated: "purchase_created"
        case .voucherCreated: "voucher_created"
        case .voucherExpired: "voucher_expired"
        case .voucherCreateFailed: "voucher_create_failed"
        case .itemPriceEntitlementsUpdated: "item_price_entitlements_updated"
        case .itemPriceEntitlementsRemoved: "item_price_entitlements_removed"
        case .subscriptionRampCreated: "subscription_ramp_created"
        case .subscriptionRampDeleted: "subscription_ramp_deleted"
        case .subscriptionRampApplied: "subscription_ramp_applied"
        case .subscriptionRampDrafted: "subscription_ramp_drafted"
        case .subscriptionRampUpdated: "subscription_ramp_updated"
        case .priceVariantCreated: "price_variant_created"
        case .priceVariantUpdated: "price_variant_updated"
        case .priceVariantDeleted: "price_variant_deleted"
        case .customerEntitlementsUpdated: "customer_entitlements_updated"
        case .subscriptionMovedIn: "subscription_moved_in"
        case .subscriptionMovedOut: "subscription_moved_out"
        case .subscriptionMovementFailed: "subscription_movement_failed"
        case .omnichannelSubscriptionCreated: "omnichannel_subscription_created"
        case .omnichannelSubscriptionItemRenewed: "omnichannel_subscription_item_renewed"
        case .omnichannelSubscriptionItemDowngraded: "omnichannel_subscription_item_downgraded"
        case .omnichannelSubscriptionItemExpired: "omnichannel_subscription_item_expired"
        case .omnichannelSubscriptionItemCancellationScheduled: "omnichannel_subscription_item_cancellation_scheduled"
        case .omnichannelSubscriptionItemScheduledCancellationRemoved: "omnichannel_subscription_item_scheduled_cancellation_removed"
        case .omnichannelSubscriptionItemResubscribed: "omnichannel_subscription_item_resubscribed"
        case .omnichannelSubscriptionItemUpgraded: "omnichannel_subscription_item_upgraded"
        case .omnichannelSubscriptionItemCancelled: "omnichannel_subscription_item_cancelled"
        case .omnichannelSubscriptionImported: "omnichannel_subscription_imported"
        case .omnichannelSubscriptionItemGracePeriodStarted: "omnichannel_subscription_item_grace_period_started"
        case .omnichannelSubscriptionItemGracePeriodExpired: "omnichannel_subscription_item_grace_period_expired"
        case .omnichannelSubscriptionItemDunningStarted: "omnichannel_subscription_item_dunning_started"
        case .omnichannelSubscriptionItemDunningExpired: "omnichannel_subscription_item_dunning_expired"
        case .ruleCreated: "rule_created"
        case .ruleUpdated: "rule_updated"
        case .ruleDeleted: "rule_deleted"
        case .recordPurchaseFailed: "record_purchase_failed"
        case .omnichannelSubscriptionItemChangeScheduled: "omnichannel_subscription_item_change_scheduled"
        case .omnichannelSubscriptionItemScheduledChangeRemoved: "omnichannel_subscription_item_scheduled_change_removed"
        case .omnichannelSubscriptionItemReactivated: "omnichannel_subscription_item_reactivated"
        case .salesOrderCreated: "sales_order_created"
        case .salesOrderUpdated: "sales_order_updated"
        case .omnichannelSubscriptionItemChanged: "omnichannel_subscription_item_changed"
        case .omnichannelSubscriptionItemPaused: "omnichannel_subscription_item_paused"
        case .omnichannelSubscriptionItemResumed: "omnichannel_subscription_item_resumed"
        case .omnichannelOneTimeOrderCreated: "omnichannel_one_time_order_created"
        case .omnichannelOneTimeOrderItemCancelled: "omnichannel_one_time_order_item_cancelled"
        case .usageFileIngested: "usage_file_ingested"
        case .omnichannelSubscriptionItemPauseScheduled: "omnichannel_subscription_item_pause_scheduled"
        case .omnichannelSubscriptionMovedIn: "omnichannel_subscription_moved_in"
        case .omnichannelTransactionCreated: "omnichannel_transaction_created"
        case .alertStatusChanged: "alert_status_changed"
        case .omnichannelSubscriptionItemUpdated: "omnichannel_subscription_item_updated"
        case .omnichannelSubscriptionItemRecovered: "omnichannel_subscription_item_recovered"
        case .priceRampCreated: "price_ramp_created"
        case .priceRampUpdated: "price_ramp_updated"
        case .priceRampDeleted: "price_ramp_deleted"
        case .omnichannelSubscriptionItemMrrUpdated: "omnichannel_subscription_item_mrr_updated"
        case .ledgerAccountBalanceUpdated: "ledger_account_balance_updated"
        case .grantBlocksCreated: "grant_blocks_created"
        case .grantBlocksUpdated: "grant_blocks_updated"
        case .ledgerUpdated: "ledger_updated"
        case .businessRuleCreated: "business_rule_created"
        case .businessRuleUpdated: "business_rule_updated"
        case .businessRuleActivated: "business_rule_activated"
        case .businessRuleDeactivated: "business_rule_deactivated"
        case .businessRuleDeleted: "business_rule_deleted"
        case .businessRuleReleased: "business_rule_released"
        case .vaultTokenCreated: "vault_token_created"
        case .vaultTokenUpdated: "vault_token_updated"
        case .vaultTokenDeleted: "vault_token_deleted"
        case .chargebackInitiated: "chargeback_initiated"
        case .chargebackWon: "chargeback_won"
        case .chargebackLost: "chargeback_lost"
        case .businessRulesetCreated: "business_ruleset_created"
        case .businessRulesetUpdated: "business_ruleset_updated"
        case .businessRulesetActivated: "business_ruleset_activated"
        case .businessRulesetDeactivated: "business_ruleset_deactivated"
        case .businessRulesetDeleted: "business_ruleset_deleted"
        case .collectionsReminderSequenceCreated: "collections_reminder_sequence_created"
        case .collectionsReminderSequencePaused: "collections_reminder_sequence_paused"
        case .collectionsReminderSequenceResumed: "collections_reminder_sequence_resumed"
        case .collectionsReminderSequenceCompleted: "collections_reminder_sequence_completed"
        case .collectionsPaymentPromiseCreated: "collections_payment_promise_created"
        case .collectionsPaymentPromiseUpdated: "collections_payment_promise_updated"
        case .collectionsPaymentPromiseFulfilled: "collections_payment_promise_fulfilled"
        case .collectionsPaymentPromiseCancelled: "collections_payment_promise_cancelled"
        case .collectionsPaymentPromiseBroken: "collections_payment_promise_broken"
        case .collectionsDisputeCreated: "collections_dispute_created"
        case .collectionsDisputeUpdated: "collections_dispute_updated"
        case .collectionsDisputeResolved: "collections_dispute_resolved"
        case .collectionsDisputeWithdrawn: "collections_dispute_withdrawn"
        case .emailMessageReceived: "email_message_received"
        case .privateNoteAdded: "private_note_added"
        case .other(let value): value
        }
    }
}

extension Chargebee.Event.ApiVersion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "v1": .v1
            case "v2": .v2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .v1: "v1"
        case .v2: "v2"
        case .other(let value): value
        }
    }
}

extension Chargebee.Event.Webhooks.WebhookStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "not_configured": .notConfigured
            case "scheduled": .scheduled
            case "succeeded": .succeeded
            case "re_scheduled": .reScheduled
            case "failed": .failed
            case "skipped": .skipped
            case "not_applicable": .notApplicable
            case "disabled": .disabled
            case "rate_limited": .rateLimited
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notConfigured: "not_configured"
        case .scheduled: "scheduled"
        case .succeeded: "succeeded"
        case .reScheduled: "re_scheduled"
        case .failed: "failed"
        case .skipped: "skipped"
        case .notApplicable: "not_applicable"
        case .disabled: "disabled"
        case .rateLimited: "rate_limited"
        case .other(let value): value
        }
    }
}

extension Chargebee.Event.Webhooks {
    public enum WebhookStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notConfigured
        case scheduled
        case succeeded
        case reScheduled
        case failed
        case skipped
        case notApplicable
        case disabled
        case rateLimited
        case other(String)
    }
}

extension Chargebee.Event {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adminConsole
        case api
        case scheduledJob
        case hostedPage
        case portal
        case system
        case none
        case jsApi
        case migration
        case bulkOperation
        case externalService
        case mcp
        case copilot
        case agent
        case other(String)
    }
}

extension Chargebee.Event {
    public enum EventType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case couponCreated
        case couponUpdated
        case couponDeleted
        case couponSetCreated
        case couponSetUpdated
        case couponSetDeleted
        case couponCodesAdded
        case couponCodesDeleted
        case couponCodesUpdated
        case customerCreated
        case customerChanged
        case customerDeleted
        case customerMovedOut
        case customerMovedIn
        case promotionalCreditsAdded
        case promotionalCreditsDeducted
        case subscriptionCreated
        case subscriptionCreatedWithBackdating
        case subscriptionStarted
        case subscriptionTrialEndReminder
        case subscriptionActivated
        case subscriptionActivatedWithBackdating
        case subscriptionChanged
        case subscriptionTrialExtended
        case mrrUpdated
        case subscriptionChangedWithBackdating
        case subscriptionCancellationScheduled
        case subscriptionCancellationReminder
        case subscriptionCancelled
        case subscriptionCanceledWithBackdating
        case subscriptionReactivated
        case subscriptionReactivatedWithBackdating
        case subscriptionRenewed
        case subscriptionItemsRenewed
        case subscriptionScheduledCancellationRemoved
        case subscriptionChangesScheduled
        case subscriptionScheduledChangesRemoved
        case subscriptionShippingAddressUpdated
        case subscriptionDeleted
        case subscriptionPaused
        case subscriptionPauseScheduled
        case subscriptionScheduledPauseRemoved
        case subscriptionResumed
        case subscriptionResumptionScheduled
        case subscriptionScheduledResumptionRemoved
        case subscriptionAdvanceInvoiceScheduleAdded
        case subscriptionAdvanceInvoiceScheduleUpdated
        case subscriptionAdvanceInvoiceScheduleRemoved
        case pendingInvoiceCreated
        case pendingInvoiceUpdated
        case invoiceGenerated
        case invoiceGeneratedWithBackdating
        case invoiceUpdated
        case invoiceDeleted
        case creditNoteCreated
        case creditNoteCreatedWithBackdating
        case creditNoteUpdated
        case creditNoteDeleted
        case einvoiceCreated
        case einvoiceUpdated
        case paymentSchedulesCreated
        case paymentSchedulesUpdated
        case paymentScheduleSchemeCreated
        case paymentScheduleSchemeDeleted
        case paymentSchedulesCancelled
        case subscriptionRenewalReminder
        case addUsagesReminder
        case paymentDueReminder
        case transactionCreated
        case transactionUpdated
        case transactionDeleted
        case paymentSucceeded
        case paymentFailed
        case dunningUpdated
        case retrySegmentAssigned
        case paymentRefunded
        case refundFailed
        case paymentInitiated
        case refundInitiated
        case authorizationSucceeded
        case authorizationVoided
        case cardAdded
        case cardUpdated
        case cardExpiryReminder
        case cardExpired
        case cardDeleted
        case paymentSourceAdded
        case paymentSourceUpdated
        case paymentSourceDeleted
        case paymentSourceExpiring
        case paymentSourceExpired
        case paymentSourceLocallyDeleted
        case virtualBankAccountAdded
        case virtualBankAccountUpdated
        case virtualBankAccountDeleted
        case tokenCreated
        case tokenConsumed
        case tokenExpired
        case unbilledChargesCreated
        case unbilledChargesVoided
        case unbilledChargesDeleted
        case unbilledChargesInvoiced
        case orderCreated
        case orderUpdated
        case orderCancelled
        case orderDelivered
        case orderReturned
        case orderReadyToProcess
        case orderReadyToShip
        case orderDeleted
        case orderResent
        case quoteCreated
        case quoteUpdated
        case quoteDeleted
        case quoteSignatureCreated
        case quoteSignatureUpdated
        case quoteSignatureSigned
        case quoteSignatureDeclined
        case quoteSignatureCancelled
        case taxWithheldRecorded
        case taxWithheldDeleted
        case taxWithheldRefunded
        case giftScheduled
        case giftUnclaimed
        case giftClaimed
        case giftExpired
        case giftCancelled
        case giftUpdated
        case hierarchyCreated
        case hierarchyDeleted
        case paymentIntentCreated
        case paymentIntentUpdated
        case contractTermCreated
        case contractTermRenewed
        case contractTermTerminated
        case contractTermCompleted
        case contractTermCancelled
        case itemFamilyCreated
        case itemFamilyUpdated
        case itemFamilyDeleted
        case itemCreated
        case itemUpdated
        case itemDeleted
        case itemPriceCreated
        case itemPriceUpdated
        case itemPriceDeleted
        case attachedItemCreated
        case attachedItemUpdated
        case attachedItemDeleted
        case differentialPriceCreated
        case differentialPriceUpdated
        case differentialPriceDeleted
        case featureCreated
        case featureUpdated
        case featureDeleted
        case featureActivated
        case featureReactivated
        case featureArchived
        case itemEntitlementsUpdated
        case entitlementOverridesUpdated
        case entitlementOverridesRemoved
        case itemEntitlementsRemoved
        case entitlementOverridesAutoRemoved
        case subscriptionEntitlementsCreated
        case subscriptionEntitlementsUpdated
        case businessEntityCreated
        case businessEntityUpdated
        case businessEntityDeleted
        case customerBusinessEntityChanged
        case subscriptionBusinessEntityChanged
        case paymentSourceBusinessEntityChanged
        case organizationDetailsCreated
        case organizationDetailsUpdated
        case purchaseCreated
        case voucherCreated
        case voucherExpired
        case voucherCreateFailed
        case itemPriceEntitlementsUpdated
        case itemPriceEntitlementsRemoved
        case subscriptionRampCreated
        case subscriptionRampDeleted
        case subscriptionRampApplied
        case subscriptionRampDrafted
        case subscriptionRampUpdated
        case priceVariantCreated
        case priceVariantUpdated
        case priceVariantDeleted
        case customerEntitlementsUpdated
        case subscriptionMovedIn
        case subscriptionMovedOut
        case subscriptionMovementFailed
        case omnichannelSubscriptionCreated
        case omnichannelSubscriptionItemRenewed
        case omnichannelSubscriptionItemDowngraded
        case omnichannelSubscriptionItemExpired
        case omnichannelSubscriptionItemCancellationScheduled
        case omnichannelSubscriptionItemScheduledCancellationRemoved
        case omnichannelSubscriptionItemResubscribed
        case omnichannelSubscriptionItemUpgraded
        case omnichannelSubscriptionItemCancelled
        case omnichannelSubscriptionImported
        case omnichannelSubscriptionItemGracePeriodStarted
        case omnichannelSubscriptionItemGracePeriodExpired
        case omnichannelSubscriptionItemDunningStarted
        case omnichannelSubscriptionItemDunningExpired
        case ruleCreated
        case ruleUpdated
        case ruleDeleted
        case recordPurchaseFailed
        case omnichannelSubscriptionItemChangeScheduled
        case omnichannelSubscriptionItemScheduledChangeRemoved
        case omnichannelSubscriptionItemReactivated
        case salesOrderCreated
        case salesOrderUpdated
        case omnichannelSubscriptionItemChanged
        case omnichannelSubscriptionItemPaused
        case omnichannelSubscriptionItemResumed
        case omnichannelOneTimeOrderCreated
        case omnichannelOneTimeOrderItemCancelled
        case usageFileIngested
        case omnichannelSubscriptionItemPauseScheduled
        case omnichannelSubscriptionMovedIn
        case omnichannelTransactionCreated
        case alertStatusChanged
        case omnichannelSubscriptionItemUpdated
        case omnichannelSubscriptionItemRecovered
        case priceRampCreated
        case priceRampUpdated
        case priceRampDeleted
        case omnichannelSubscriptionItemMrrUpdated
        case ledgerAccountBalanceUpdated
        case grantBlocksCreated
        case grantBlocksUpdated
        case ledgerUpdated
        case businessRuleCreated
        case businessRuleUpdated
        case businessRuleActivated
        case businessRuleDeactivated
        case businessRuleDeleted
        case businessRuleReleased
        case vaultTokenCreated
        case vaultTokenUpdated
        case vaultTokenDeleted
        case chargebackInitiated
        case chargebackWon
        case chargebackLost
        case businessRulesetCreated
        case businessRulesetUpdated
        case businessRulesetActivated
        case businessRulesetDeactivated
        case businessRulesetDeleted
        case collectionsReminderSequenceCreated
        case collectionsReminderSequencePaused
        case collectionsReminderSequenceResumed
        case collectionsReminderSequenceCompleted
        case collectionsPaymentPromiseCreated
        case collectionsPaymentPromiseUpdated
        case collectionsPaymentPromiseFulfilled
        case collectionsPaymentPromiseCancelled
        case collectionsPaymentPromiseBroken
        case collectionsDisputeCreated
        case collectionsDisputeUpdated
        case collectionsDisputeResolved
        case collectionsDisputeWithdrawn
        case emailMessageReceived
        case privateNoteAdded
        case other(String)
    }
}

extension Chargebee.Event {
    public enum ApiVersion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case v1
        case v2
        case other(String)
    }
}

extension Chargebee.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Webhooks: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var webhookStatus: Chargebee.Event.Webhooks.WebhookStatus

        public init(id: String, webhookStatus: Chargebee.Event.Webhooks.WebhookStatus) {
            self.id = id
            self.webhookStatus = webhookStatus
        }
    }
}
