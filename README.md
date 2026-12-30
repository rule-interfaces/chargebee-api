# chargebee-api

An unofficial interface for the Chargebee API. Not affiliated with or endorsed by Chargebee.

The whole Chargebee API in Swift, written by the generator of rule-codes/openapi from Chargebee's own description.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/chargebee-api", branch: "main")`
- `.product(name: "Chargebee", package: "chargebee-api")`
- `.product(name: "Chargebee HTTP Client", package: "chargebee-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Chargebee Test Support", package: "chargebee-api")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Chargebee` (library)
- `Chargebee HTTP Client` (library)
- `Chargebee Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `ChargebeeContracts1.Subscriptions`

- `removeAdvanceInvoiceSchedule(subscriptionId:_:_:)`: `POST /api/v2/subscriptions/{subscriptionId}/remove_advance_invoice_schedule`
- `updateForItems(subscriptionId:_:_:)`: `POST /api/v2/subscriptions/{subscriptionId}/update_for_items`
- `removeCoupons(subscriptionId:_:_:)`: `POST /api/v2/subscriptions/{subscriptionId}/remove_coupons`
- `resume(subscriptionId:_:_:)`: `POST /api/v2/subscriptions/{subscriptionId}/resume`
- `cancelForItems(subscriptionId:_:_:)`: `POST /api/v2/subscriptions/{subscriptionId}/cancel_for_items`
- `regenerateInvoice(subscriptionId:_:_:)`: `POST /api/v2/subscriptions/{subscriptionId}/regenerate_invoice`
- `list(_:_:)`: `GET /api/v2/subscriptions`
- `move(subscriptionId:_:_:)`: `POST /api/v2/subscriptions/{subscriptionId}/move`
- `removeScheduledCancellation(subscriptionId:_:_:)`: `POST /api/v2/subscriptions/{subscriptionId}/remove_scheduled_cancellation`
- `reactivate(subscriptionId:_:_:)`: `POST /api/v2/subscriptions/{subscriptionId}/reactivate`
- `chargeFutureRenewals(subscriptionId:_:_:)`: `POST /api/v2/subscriptions/{subscriptionId}/charge_future_renewals`
- `addChargeAtTermEnd(subscriptionId:_:_:)`: `POST /api/v2/subscriptions/{subscriptionId}/add_charge_at_term_end`
- `removeScheduledChanges(subscriptionId:_:)`: `POST /api/v2/subscriptions/{subscriptionId}/remove_scheduled_changes`
- `changeTermEnd(subscriptionId:_:_:)`: `POST /api/v2/subscriptions/{subscriptionId}/change_term_end`
- `delete(subscriptionId:_:)`: `POST /api/v2/subscriptions/{subscriptionId}/delete`
- `importUnbilledCharges(subscriptionId:_:_:)`: `POST /api/v2/subscriptions/{subscriptionId}/import_unbilled_charges`
- `removeScheduledResumption(subscriptionId:_:)`: `POST /api/v2/subscriptions/{subscriptionId}/remove_scheduled_resumption`
- `get(subscriptionId:_:)`: `GET /api/v2/subscriptions/{subscriptionId}`
- `importContractTerm(subscriptionId:_:_:)`: `POST /api/v2/subscriptions/{subscriptionId}/import_contract_term`
- `overrideBillingProfile(subscriptionId:_:_:)`: `POST /api/v2/subscriptions/{subscriptionId}/override_billing_profile`
- `removeScheduledPause(subscriptionId:_:)`: `POST /api/v2/subscriptions/{subscriptionId}/remove_scheduled_pause`
- `editAdvanceInvoiceSchedule(subscriptionId:_:_:)`: `POST /api/v2/subscriptions/{subscriptionId}/edit_advance_invoice_schedule`
- `pause(subscriptionId:_:_:)`: `POST /api/v2/subscriptions/{subscriptionId}/pause`
- `updateScheduledChanges(subscriptionId:_:_:)`: `POST /api/v2/subscriptions/{subscriptionId}/update_scheduled_changes`
- `cancelSubscriptionForItemsEstimate(subscriptionId:_:_:)`: `POST /api/v2/subscriptions/{subscriptionId}/cancel_subscription_for_items_estimate`
- `resumeSubscriptionEstimate(subscriptionId:_:_:)`: `POST /api/v2/subscriptions/{subscriptionId}/resume_subscription_estimate`
- `regenerateInvoiceEstimate(subscriptionId:_:_:)`: `POST /api/v2/subscriptions/{subscriptionId}/regenerate_invoice_estimate`
- `changeTermEndEstimate(subscriptionId:_:_:)`: `POST /api/v2/subscriptions/{subscriptionId}/change_term_end_estimate`
- `pauseSubscriptionEstimate(subscriptionId:_:_:)`: `POST /api/v2/subscriptions/{subscriptionId}/pause_subscription_estimate`
- `advanceInvoiceEstimate(subscriptionId:_:_:)`: `POST /api/v2/subscriptions/{subscriptionId}/advance_invoice_estimate`
- `deleteUsage(subscriptionId:_:_:)`: `POST /api/v2/subscriptions/{subscriptionId}/delete_usage`
- `createRamp(subscriptionId:_:_:)`: `POST /api/v2/subscriptions/{subscriptionId}/create_ramp`

### `ChargebeeContracts1.Subscriptions.AlertStatuses`

- `list(subscriptionId:_:_:)`: `GET /api/v2/subscriptions/{subscriptionId}/alert_statuses`

### `ChargebeeContracts1.Subscriptions.ApplicableAlerts`

- `list(subscriptionId:_:_:)`: `GET /api/v2/subscriptions/{subscriptionId}/applicable_alerts`

### `ChargebeeContracts1.Subscriptions.ContractTerms`

- `list(subscriptionId:_:_:)`: `GET /api/v2/subscriptions/{subscriptionId}/contract_terms`

### `ChargebeeContracts1.Subscriptions.CreditRates`

- `list(subscriptionId:_:_:)`: `GET /api/v2/subscriptions/{subscriptionId}/credit_rates`

### `ChargebeeContracts1.Subscriptions.Discounts`

- `list(subscriptionId:_:_:)`: `GET /api/v2/subscriptions/{subscriptionId}/discounts`

### `ChargebeeContracts1.Subscriptions.EntitlementOverrides`

- `list(subscriptionId:_:_:)`: `GET /api/v2/subscriptions/{subscriptionId}/entitlement_overrides`
- `create(subscriptionId:_:_:)`: `POST /api/v2/subscriptions/{subscriptionId}/entitlement_overrides`

### `ChargebeeContracts1.Subscriptions.RenewalEstimate`

- `get(subscriptionId:_:_:)`: `GET /api/v2/subscriptions/{subscriptionId}/renewal_estimate`

### `ChargebeeContracts1.Subscriptions.RetrieveAdvanceInvoiceSchedule`

- `get(subscriptionId:_:)`: `GET /api/v2/subscriptions/{subscriptionId}/retrieve_advance_invoice_schedule`

### `ChargebeeContracts1.Subscriptions.RetrieveWithScheduledChanges`

- `get(subscriptionId:_:)`: `GET /api/v2/subscriptions/{subscriptionId}/retrieve_with_scheduled_changes`

### `ChargebeeContracts1.Subscriptions.ScheduledChanges`

- `get(subscriptionId:_:)`: `GET /api/v2/subscriptions/{subscriptionId}/scheduled_changes`

### `ChargebeeContracts1.Subscriptions.SubscriptionEntitlements`

- `list(subscriptionId:_:_:)`: `GET /api/v2/subscriptions/{subscriptionId}/subscription_entitlements`

### `ChargebeeContracts1.Subscriptions.SubscriptionEntitlements.SetAvailability`

- `create(subscriptionId:_:_:)`: `POST /api/v2/subscriptions/{subscriptionId}/subscription_entitlements/set_availability`

### `ChargebeeContracts1.Subscriptions.UsageCharges`

- `list(subscriptionId:_:_:)`: `GET /api/v2/subscriptions/{subscriptionId}/usage_charges`

### `ChargebeeContracts1.Subscriptions.UsageSummary`

- `list(subscriptionId:_:_:)`: `GET /api/v2/subscriptions/{subscriptionId}/usage_summary`

### `ChargebeeContracts1.Subscriptions.Usages`

- `get(subscriptionId:_:_:)`: `GET /api/v2/subscriptions/{subscriptionId}/usages`
- `update(subscriptionId:_:_:)`: `POST /api/v2/subscriptions/{subscriptionId}/usages`

### `ChargebeeContracts2.Cards`

- `get(customerId:_:)`: `GET /api/v2/cards/{customerId}`

### `ChargebeeContracts2.Customers`

- `importForItems(customerId:_:_:)`: `POST /api/v2/customers/{customerId}/import_for_items`
- `subscriptionForItems(customerId:_:_:)`: `POST /api/v2/customers/{customerId}/subscription_for_items`
- `relationships(customerId:_:_:)`: `POST /api/v2/customers/{customerId}/relationships`
- `deleteRelationship(customerId:_:)`: `POST /api/v2/customers/{customerId}/delete_relationship`
- `deleteContact(customerId:_:_:)`: `POST /api/v2/customers/{customerId}/delete_contact`
- `assignPaymentRole(customerId:_:_:)`: `POST /api/v2/customers/{customerId}/assign_payment_role`
- `updatePaymentMethod(customerId:_:_:)`: `POST /api/v2/customers/{customerId}/update_payment_method`
- `list(_:_:)`: `GET /api/v2/customers`
- `create(_:_:)`: `POST /api/v2/customers`
- `clearPersonalData(customerId:_:)`: `POST /api/v2/customers/{customerId}/clear_personal_data`
- `recordExcessPayment(customerId:_:_:)`: `POST /api/v2/customers/{customerId}/record_excess_payment`
- `sendPaymentRequest(customerId:_:)`: `POST /api/v2/customers/{customerId}/send_payment_request`
- `updateHierarchySettings(customerId:_:_:)`: `POST /api/v2/customers/{customerId}/update_hierarchy_settings`
- `updateBillingInfo(customerId:_:_:)`: `POST /api/v2/customers/{customerId}/update_billing_info`
- `delete(customerId:_:_:)`: `POST /api/v2/customers/{customerId}/delete`
- `get(customerId:_:)`: `GET /api/v2/customers/{customerId}`
- `update(customerId:_:_:)`: `POST /api/v2/customers/{customerId}`
- `changeBillingDate(customerId:_:_:)`: `POST /api/v2/customers/{customerId}/change_billing_date`
- `addContact(customerId:_:_:)`: `POST /api/v2/customers/{customerId}/add_contact`
- `collectPayment(customerId:_:_:)`: `POST /api/v2/customers/{customerId}/collect_payment`
- `updateContact(customerId:_:_:)`: `POST /api/v2/customers/{customerId}/update_contact`
- `copyCard(customerId:_:_:)`: `POST /api/v2/customers/{customerId}/copy_card`
- `switchGateway(customerId:_:_:)`: `POST /api/v2/customers/{customerId}/switch_gateway`
- `deleteCard(customerId:_:)`: `POST /api/v2/customers/{customerId}/delete_card`
- `creditCard(customerId:_:_:)`: `POST /api/v2/customers/{customerId}/credit_card`
- `createSubscriptionForItemsEstimate(customerId:_:_:)`: `POST /api/v2/customers/{customerId}/create_subscription_for_items_estimate`
- `createSubscriptionQuoteForItems(customerId:_:_:)`: `POST /api/v2/customers/{customerId}/create_subscription_quote_for_items`

### `ChargebeeContracts2.Customers.Contacts`

- `list(customerId:_:_:)`: `GET /api/v2/customers/{customerId}/contacts`

### `ChargebeeContracts2.Customers.CustomerEntitlements`

- `list(customerId:_:_:)`: `GET /api/v2/customers/{customerId}/customer_entitlements`

### `ChargebeeContracts2.Customers.EmailLogs`

- `list(customerId:_:_:)`: `GET /api/v2/customers/{customerId}/email_logs`

### `ChargebeeContracts2.Customers.Hierarchy`

- `get(customerId:_:_:)`: `GET /api/v2/customers/{customerId}/hierarchy`

### `ChargebeeContracts2.Customers.HierarchyDetail`

- `list(customerId:_:_:)`: `GET /api/v2/customers/{customerId}/hierarchy_detail`

### `ChargebeeContracts2.Customers.Merge`

- `create(_:_:)`: `POST /api/v2/customers/merge`

### `ChargebeeContracts2.Customers.Move`

- `create(_:_:)`: `POST /api/v2/customers/move`

### `ChargebeeContracts2.Customers.PaymentVouchers`

- `list(customerId:_:_:)`: `GET /api/v2/customers/{customerId}/payment_vouchers`

### `ChargebeeContracts2.Customers.UpcomingInvoicesEstimate`

- `get(customerId:_:_:)`: `GET /api/v2/customers/{customerId}/upcoming_invoices_estimate`

### `ChargebeeContracts2.PaymentSources`

- `delete(custPaymentSourceId:_:)`: `POST /api/v2/payment_sources/{custPaymentSourceId}/delete`
- `verifyBankAccount(custPaymentSourceId:_:_:)`: `POST /api/v2/payment_sources/{custPaymentSourceId}/verify_bank_account`
- `list(_:_:)`: `GET /api/v2/payment_sources`
- `exportPaymentSource(custPaymentSourceId:_:_:)`: `POST /api/v2/payment_sources/{custPaymentSourceId}/export_payment_source`
- `get(custPaymentSourceId:_:)`: `GET /api/v2/payment_sources/{custPaymentSourceId}`
- `updateCard(custPaymentSourceId:_:_:)`: `POST /api/v2/payment_sources/{custPaymentSourceId}/update_card`
- `switchGatewayAccount(custPaymentSourceId:_:_:)`: `POST /api/v2/payment_sources/{custPaymentSourceId}/switch_gateway_account`
- `deleteLocal(custPaymentSourceId:_:)`: `POST /api/v2/payment_sources/{custPaymentSourceId}/delete_local`
- `updateBankAccount(custPaymentSourceId:_:_:)`: `POST /api/v2/payment_sources/{custPaymentSourceId}/update_bank_account`

### `ChargebeeContracts2.PaymentSources.CreateBankAccount`

- `create(_:_:)`: `POST /api/v2/payment_sources/create_bank_account`

### `ChargebeeContracts2.PaymentSources.CreateCard`

- `create(_:_:)`: `POST /api/v2/payment_sources/create_card`

### `ChargebeeContracts2.PaymentSources.CreateUsingPaymentIntent`

- `create(_:_:)`: `POST /api/v2/payment_sources/create_using_payment_intent`

### `ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken`

- `create(_:_:)`: `POST /api/v2/payment_sources/create_using_permanent_token`

### `ChargebeeContracts2.PaymentSources.CreateUsingTempToken`

- `create(_:_:)`: `POST /api/v2/payment_sources/create_using_temp_token`

### `ChargebeeContracts2.PaymentSources.CreateUsingToken`

- `create(_:_:)`: `POST /api/v2/payment_sources/create_using_token`

### `ChargebeeContracts2.PaymentSources.CreateVoucherPaymentSource`

- `create(_:_:)`: `POST /api/v2/payment_sources/create_voucher_payment_source`

### `ChargebeeContracts2.PaymentSources.GatewayPaymentMethodTokens`

- `list(custPaymentSourceId:_:_:)`: `GET /api/v2/payment_sources/{custPaymentSourceId}/gateway_payment_method_tokens`

### `ChargebeeContracts2.Tokens`

- `get(cbTokenId:_:)`: `GET /api/v2/tokens/{cbTokenId}`

### `ChargebeeContracts2.Tokens.CreateForCard`

- `create(_:_:)`: `POST /api/v2/tokens/create_for_card`

### `ChargebeeContracts2.Tokens.CreateUsingTempToken`

- `create(_:_:)`: `POST /api/v2/tokens/create_using_temp_token`

### `ChargebeeContracts2.VaultedPaymentMethods`

- `get(vaultedPaymentMethodId:_:)`: `GET /api/v2/vaulted_payment_methods/{vaultedPaymentMethodId}`

### `ChargebeeContracts2.VirtualBankAccounts`

- `deleteLocal(virtualBankAccountId:_:)`: `POST /api/v2/virtual_bank_accounts/{virtualBankAccountId}/delete_local`
- `delete(virtualBankAccountId:_:)`: `POST /api/v2/virtual_bank_accounts/{virtualBankAccountId}/delete`
- `list(_:_:)`: `GET /api/v2/virtual_bank_accounts`
- `create(_:_:)`: `POST /api/v2/virtual_bank_accounts`
- `get(virtualBankAccountId:_:)`: `GET /api/v2/virtual_bank_accounts/{virtualBankAccountId}`

### `ChargebeeContracts2.VirtualBankAccounts.CreateUsingPermanentToken`

- `create(_:_:)`: `POST /api/v2/virtual_bank_accounts/create_using_permanent_token`

### `ChargebeeContracts3.CreditNotes`

- `recordRefund(creditNoteId:_:_:)`: `POST /api/v2/credit_notes/{creditNoteId}/record_refund`
- `delete(creditNoteId:_:_:)`: `POST /api/v2/credit_notes/{creditNoteId}/delete`
- `pdf(creditNoteId:_:_:)`: `POST /api/v2/credit_notes/{creditNoteId}/pdf`
- `sendEinvoice(creditNoteId:_:)`: `POST /api/v2/credit_notes/{creditNoteId}/send_einvoice`
- `void(creditNoteId:_:_:)`: `POST /api/v2/credit_notes/{creditNoteId}/void`
- `refund(creditNoteId:_:_:)`: `POST /api/v2/credit_notes/{creditNoteId}/refund`
- `list(_:_:)`: `GET /api/v2/credit_notes`
- `create(_:_:)`: `POST /api/v2/credit_notes`
- `update(creditNoteId:_:_:)`: `POST /api/v2/credit_notes/{creditNoteId}/update`
- `resendEinvoice(creditNoteId:_:)`: `POST /api/v2/credit_notes/{creditNoteId}/resend_einvoice`
- `removeTaxWithheldRefund(creditNoteId:_:_:)`: `POST /api/v2/credit_notes/{creditNoteId}/remove_tax_withheld_refund`
- `get(creditNoteId:_:_:)`: `GET /api/v2/credit_notes/{creditNoteId}`
- `sendEmail(creditNoteId:_:)`: `POST /api/v2/credit_notes/{creditNoteId}/send_email`

### `ChargebeeContracts3.CreditNotes.DownloadEinvoice`

- `get(creditNoteId:_:)`: `GET /api/v2/credit_notes/{creditNoteId}/download_einvoice`

### `ChargebeeContracts3.CreditNotes.ImportCreditNote`

- `create(_:_:)`: `POST /api/v2/credit_notes/import_credit_note`

### `ChargebeeContracts3.GatewayRequestLogs`

- `get(gatewayRequestLogLogId:_:)`: `GET /api/v2/gateway_request_logs/{gatewayRequestLogLogId}`
- `list(_:_:)`: `GET /api/v2/gateway_request_logs`

### `ChargebeeContracts3.GatewayWebhookLogs`

- `get(gatewayWebhookLogWebhookId:_:)`: `GET /api/v2/gateway_webhook_logs/{gatewayWebhookLogWebhookId}`
- `list(_:_:)`: `GET /api/v2/gateway_webhook_logs`

### `ChargebeeContracts3.Invoices`

- `deleteLineItems(invoiceId:_:_:)`: `POST /api/v2/invoices/{invoiceId}/delete_line_items`
- `removeCreditNote(invoiceId:_:_:)`: `POST /api/v2/invoices/{invoiceId}/remove_credit_note`
- `removePayment(invoiceId:_:_:)`: `POST /api/v2/invoices/{invoiceId}/remove_payment`
- `stopDunning(invoiceId:_:_:)`: `POST /api/v2/invoices/{invoiceId}/stop_dunning`
- `applyPayments(invoiceId:_:_:)`: `POST /api/v2/invoices/{invoiceId}/apply_payments`
- `applyPaymentScheduleScheme(invoiceId:_:_:)`: `POST /api/v2/invoices/{invoiceId}/apply_payment_schedule_scheme`
- `void(invoiceId:_:_:)`: `POST /api/v2/invoices/{invoiceId}/void`
- `addCharge(invoiceId:_:_:)`: `POST /api/v2/invoices/{invoiceId}/add_charge`
- `sendEinvoice(invoiceId:_:)`: `POST /api/v2/invoices/{invoiceId}/send_einvoice`
- `writeOff(invoiceId:_:_:)`: `POST /api/v2/invoices/{invoiceId}/write_off`
- `addChargeItem(invoiceId:_:_:)`: `POST /api/v2/invoices/{invoiceId}/add_charge_item`
- `pauseDunning(invoiceId:_:_:)`: `POST /api/v2/invoices/{invoiceId}/pause_dunning`
- `list(_:_:)`: `GET /api/v2/invoices`
- `voidBeforeCapture(invoiceId:_:_:)`: `POST /api/v2/invoices/{invoiceId}/void_before_capture`
- `close(invoiceId:_:_:)`: `POST /api/v2/invoices/{invoiceId}/close`
- `applyCredits(invoiceId:_:_:)`: `POST /api/v2/invoices/{invoiceId}/apply_credits`
- `sendEmail(invoiceId:_:)`: `POST /api/v2/invoices/{invoiceId}/send_email`
- `get(invoiceId:_:_:)`: `GET /api/v2/invoices/{invoiceId}`
- `updateDetails(invoiceId:_:_:)`: `POST /api/v2/invoices/{invoiceId}/update_details`
- `recordPayment(invoiceId:_:_:)`: `POST /api/v2/invoices/{invoiceId}/record_payment`
- `delete(invoiceId:_:_:)`: `POST /api/v2/invoices/{invoiceId}/delete`
- `resumeDunning(invoiceId:_:_:)`: `POST /api/v2/invoices/{invoiceId}/resume_dunning`
- `recordTaxWithheld(invoiceId:_:_:)`: `POST /api/v2/invoices/{invoiceId}/record_tax_withheld`
- `resendEinvoice(invoiceId:_:)`: `POST /api/v2/invoices/{invoiceId}/resend_einvoice`
- `removeTaxWithheld(invoiceId:_:_:)`: `POST /api/v2/invoices/{invoiceId}/remove_tax_withheld`
- `removePaymentScheduleScheme(invoiceId:_:_:)`: `POST /api/v2/invoices/{invoiceId}/remove_payment_schedule_scheme`
- `collectPayment(invoiceId:_:_:)`: `POST /api/v2/invoices/{invoiceId}/collect_payment`
- `syncUsages(invoiceId:_:)`: `POST /api/v2/invoices/{invoiceId}/sync_usages`
- `refund(invoiceId:_:_:)`: `POST /api/v2/invoices/{invoiceId}/refund`
- `recordRefund(invoiceId:_:_:)`: `POST /api/v2/invoices/{invoiceId}/record_refund`
- `pdf(invoiceId:_:_:)`: `POST /api/v2/invoices/{invoiceId}/pdf`

### `ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges`

- `create(_:_:)`: `POST /api/v2/invoices/create_for_charge_items_and_charges`

### `ChargebeeContracts3.Invoices.DownloadEinvoice`

- `get(invoiceId:_:)`: `GET /api/v2/invoices/{invoiceId}/download_einvoice`

### `ChargebeeContracts3.Invoices.ImportInvoice`

- `create(_:_:)`: `POST /api/v2/invoices/import_invoice`

### `ChargebeeContracts3.Invoices.PaymentReferenceNumbers`

- `list(_:_:)`: `GET /api/v2/invoices/payment_reference_numbers`

### `ChargebeeContracts3.Invoices.PaymentSchedules`

- `get(invoiceId:_:)`: `GET /api/v2/invoices/{invoiceId}/payment_schedules`

### `ChargebeeContracts3.Invoices.PaymentVouchers`

- `list(invoiceId:_:_:)`: `GET /api/v2/invoices/{invoiceId}/payment_vouchers`

### `ChargebeeContracts3.Invoices.Payments`

- `list(invoiceId:_:_:)`: `GET /api/v2/invoices/{invoiceId}/payments`

### `ChargebeeContracts3.PaymentSchedules`

- `list(_:_:)`: `GET /api/v2/payment_schedules`

### `ChargebeeContracts3.PromotionalCredits`

- `get(accountCreditId:_:)`: `GET /api/v2/promotional_credits/{accountCreditId}`
- `list(_:_:)`: `GET /api/v2/promotional_credits`

### `ChargebeeContracts3.PromotionalCredits.Add`

- `create(_:_:)`: `POST /api/v2/promotional_credits/add`

### `ChargebeeContracts3.PromotionalCredits.Deduct`

- `create(_:_:)`: `POST /api/v2/promotional_credits/deduct`

### `ChargebeeContracts3.PromotionalCredits.Set`

- `create(_:_:)`: `POST /api/v2/promotional_credits/set`

### `ChargebeeContracts3.UnbilledCharges`

- `delete(unbilledChargeId:_:)`: `POST /api/v2/unbilled_charges/{unbilledChargeId}/delete`
- `list(_:_:)`: `GET /api/v2/unbilled_charges`
- `create(_:_:)`: `POST /api/v2/unbilled_charges`

### `ChargebeeContracts3.UnbilledCharges.InvoiceNowEstimate`

- `create(_:_:)`: `POST /api/v2/unbilled_charges/invoice_now_estimate`

### `ChargebeeContracts3.UnbilledCharges.InvoiceUnbilledCharges`

- `create(_:_:)`: `POST /api/v2/unbilled_charges/invoice_unbilled_charges`

### `ChargebeeContracts4.Disputes`

- `get(disputeId:_:)`: `GET /api/v2/disputes/{disputeId}`
- `list(_:_:)`: `GET /api/v2/disputes`

### `ChargebeeContracts4.Estimates.CreateInvoiceForItems`

- `create(_:_:)`: `POST /api/v2/estimates/create_invoice_for_items`

### `ChargebeeContracts4.Estimates.CreateSubscriptionForItems`

- `create(_:_:)`: `POST /api/v2/estimates/create_subscription_for_items`

### `ChargebeeContracts4.Estimates.GiftSubscriptionForItems`

- `create(_:_:)`: `POST /api/v2/estimates/gift_subscription_for_items`

### `ChargebeeContracts4.Estimates.PaymentSchedules`

- `create(_:_:)`: `POST /api/v2/estimates/payment_schedules`

### `ChargebeeContracts4.Estimates.UpdateSubscriptionForItems`

- `create(_:_:)`: `POST /api/v2/estimates/update_subscription_for_items`

### `ChargebeeContracts4.Gifts`

- `cancel(giftId:_:)`: `POST /api/v2/gifts/{giftId}/cancel`
- `updateGift(giftId:_:_:)`: `POST /api/v2/gifts/{giftId}/update_gift`
- `list(_:_:)`: `GET /api/v2/gifts`
- `get(giftId:_:)`: `GET /api/v2/gifts/{giftId}`
- `claim(giftId:_:)`: `POST /api/v2/gifts/{giftId}/claim`

### `ChargebeeContracts4.Gifts.CreateForItems`

- `create(_:_:)`: `POST /api/v2/gifts/create_for_items`

### `ChargebeeContracts4.HostedPages`

- `list(_:_:)`: `GET /api/v2/hosted_pages`
- `acknowledge(hostedPageId:_:)`: `POST /api/v2/hosted_pages/{hostedPageId}/acknowledge`
- `get(hostedPageId:_:)`: `GET /api/v2/hosted_pages/{hostedPageId}`

### `ChargebeeContracts4.HostedPages.AcceptQuote`

- `create(_:_:)`: `POST /api/v2/hosted_pages/accept_quote`

### `ChargebeeContracts4.HostedPages.CheckoutExistingForItems`

- `create(_:_:)`: `POST /api/v2/hosted_pages/checkout_existing_for_items`

### `ChargebeeContracts4.HostedPages.CheckoutGiftForItems`

- `create(_:_:)`: `POST /api/v2/hosted_pages/checkout_gift_for_items`

### `ChargebeeContracts4.HostedPages.CheckoutNewForItems`

- `create(_:_:)`: `POST /api/v2/hosted_pages/checkout_new_for_items`

### `ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems`

- `create(_:_:)`: `POST /api/v2/hosted_pages/checkout_one_time_for_items`

### `ChargebeeContracts4.HostedPages.ClaimGift`

- `create(_:_:)`: `POST /api/v2/hosted_pages/claim_gift`

### `ChargebeeContracts4.HostedPages.CollectNow`

- `create(_:_:)`: `POST /api/v2/hosted_pages/collect_now`

### `ChargebeeContracts4.HostedPages.Events`

- `create(_:_:)`: `POST /api/v2/hosted_pages/events`

### `ChargebeeContracts4.HostedPages.ExtendSubscription`

- `create(_:_:)`: `POST /api/v2/hosted_pages/extend_subscription`

### `ChargebeeContracts4.HostedPages.ManagePaymentSources`

- `create(_:_:)`: `POST /api/v2/hosted_pages/manage_payment_sources`

### `ChargebeeContracts4.HostedPages.PreCancel`

- `create(_:_:)`: `POST /api/v2/hosted_pages/pre_cancel`

### `ChargebeeContracts4.HostedPages.RetrieveAgreementPdf`

- `create(_:_:)`: `POST /api/v2/hosted_pages/retrieve_agreement_pdf`

### `ChargebeeContracts4.HostedPages.ViewVoucher`

- `create(_:_:)`: `POST /api/v2/hosted_pages/view_voucher`

### `ChargebeeContracts4.Orders`

- `list(_:_:)`: `GET /api/v2/orders`
- `create(_:_:)`: `POST /api/v2/orders`
- `assignOrderNumber(orderId:_:)`: `POST /api/v2/orders/{orderId}/assign_order_number`
- `resend(orderId:_:_:)`: `POST /api/v2/orders/{orderId}/resend`
- `reopen(orderId:_:_:)`: `POST /api/v2/orders/{orderId}/reopen`
- `cancel(orderId:_:_:)`: `POST /api/v2/orders/{orderId}/cancel`
- `get(orderId:_:)`: `GET /api/v2/orders/{orderId}`
- `update(orderId:_:_:)`: `POST /api/v2/orders/{orderId}`
- `delete(orderId:_:)`: `POST /api/v2/orders/{orderId}/delete`
- `createRefundableCreditNote(orderId:_:_:)`: `POST /api/v2/orders/{orderId}/create_refundable_credit_note`

### `ChargebeeContracts4.Orders.ImportOrder`

- `create(_:_:)`: `POST /api/v2/orders/import_order`

### `ChargebeeContracts4.Quotes`

- `get(quoteId:_:)`: `GET /api/v2/quotes/{quoteId}`
- `updateStatus(quoteId:_:_:)`: `POST /api/v2/quotes/{quoteId}/update_status`
- `extendExpiryDate(quoteId:_:_:)`: `POST /api/v2/quotes/{quoteId}/extend_expiry_date`
- `editUpdateSubscriptionQuoteForItems(quoteId:_:_:)`: `POST /api/v2/quotes/{quoteId}/edit_update_subscription_quote_for_items`
- `list(_:_:)`: `GET /api/v2/quotes`
- `convert(quoteId:_:_:)`: `POST /api/v2/quotes/{quoteId}/convert`
- `delete(quoteId:_:_:)`: `POST /api/v2/quotes/{quoteId}/delete`
- `editCreateSubscriptionQuoteForItems(quoteId:_:_:)`: `POST /api/v2/quotes/{quoteId}/edit_create_subscription_quote_for_items`
- `editForChargeItemsAndCharges(quoteId:_:_:)`: `POST /api/v2/quotes/{quoteId}/edit_for_charge_items_and_charges`
- `pdf(quoteId:_:_:)`: `POST /api/v2/quotes/{quoteId}/pdf`

### `ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges`

- `create(_:_:)`: `POST /api/v2/quotes/create_for_charge_items_and_charges`

### `ChargebeeContracts4.Quotes.QuoteEntitlements`

- `list(quoteId:_:_:)`: `GET /api/v2/quotes/{quoteId}/quote_entitlements`

### `ChargebeeContracts4.Quotes.QuoteLineGroups`

- `list(quoteId:_:_:)`: `GET /api/v2/quotes/{quoteId}/quote_line_groups`

### `ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems`

- `create(_:_:)`: `POST /api/v2/quotes/update_subscription_quote_for_items`

### `ChargebeeContracts4.Transactions`

- `list(_:_:)`: `GET /api/v2/transactions`
- `reconcile(transactionId:_:_:)`: `POST /api/v2/transactions/{transactionId}/reconcile`
- `get(transactionId:_:)`: `GET /api/v2/transactions/{transactionId}`
- `refund(transactionId:_:_:)`: `POST /api/v2/transactions/{transactionId}/refund`
- `recordRefund(transactionId:_:_:)`: `POST /api/v2/transactions/{transactionId}/record_refund`
- `void(transactionId:_:)`: `POST /api/v2/transactions/{transactionId}/void`
- `deleteOfflineTransaction(transactionId:_:_:)`: `POST /api/v2/transactions/{transactionId}/delete_offline_transaction`

### `ChargebeeContracts4.Transactions.CreateAuthorization`

- `create(_:_:)`: `POST /api/v2/transactions/create_authorization`

### `ChargebeeContracts5.Addresses`

- `get(_:_:)`: `GET /api/v2/addresses`
- `update(_:_:)`: `POST /api/v2/addresses`

### `ChargebeeContracts5.Comments`

- `delete(commentId:_:)`: `POST /api/v2/comments/{commentId}/delete`
- `get(commentId:_:)`: `GET /api/v2/comments/{commentId}`
- `list(_:_:)`: `GET /api/v2/comments`
- `create(_:_:)`: `POST /api/v2/comments`

### `ChargebeeContracts5.CouponCodes`

- `list(_:_:)`: `GET /api/v2/coupon_codes`
- `get(couponCodeCode:_:)`: `GET /api/v2/coupon_codes/{couponCodeCode}`
- `archive(couponCodeCode:_:)`: `POST /api/v2/coupon_codes/{couponCodeCode}/archive`

### `ChargebeeContracts5.CouponSets`

- `list(_:_:)`: `GET /api/v2/coupon_sets`
- `create(_:_:)`: `POST /api/v2/coupon_sets`
- `update(couponSetId:_:_:)`: `POST /api/v2/coupon_sets/{couponSetId}/update`
- `get(couponSetId:_:)`: `GET /api/v2/coupon_sets/{couponSetId}`
- `addCouponCodes(couponSetId:_:_:)`: `POST /api/v2/coupon_sets/{couponSetId}/add_coupon_codes`
- `deleteUnusedCouponCodes(couponSetId:_:)`: `POST /api/v2/coupon_sets/{couponSetId}/delete_unused_coupon_codes`
- `delete(couponSetId:_:)`: `POST /api/v2/coupon_sets/{couponSetId}/delete`

### `ChargebeeContracts5.Coupons`

- `list(_:_:)`: `GET /api/v2/coupons`
- `updateForItems(couponId:_:_:)`: `POST /api/v2/coupons/{couponId}/update_for_items`
- `unarchive(couponId:_:)`: `POST /api/v2/coupons/{couponId}/unarchive`
- `delete(couponId:_:)`: `POST /api/v2/coupons/{couponId}/delete`
- `get(couponId:_:)`: `GET /api/v2/coupons/{couponId}`

### `ChargebeeContracts5.Coupons.Copy`

- `create(_:_:)`: `POST /api/v2/coupons/copy`

### `ChargebeeContracts5.Coupons.CreateForItems`

- `create(_:_:)`: `POST /api/v2/coupons/create_for_items`

### `ChargebeeContracts5.Events`

- `list(_:_:)`: `GET /api/v2/events`
- `get(eventId:_:)`: `GET /api/v2/events/{eventId}`

### `ChargebeeContracts5.Exports`

- `get(exportId:_:)`: `GET /api/v2/exports/{exportId}`

### `ChargebeeContracts5.Exports.AttachedItems`

- `create(_:_:)`: `POST /api/v2/exports/attached_items`

### `ChargebeeContracts5.Exports.Coupons`

- `create(_:_:)`: `POST /api/v2/exports/coupons`

### `ChargebeeContracts5.Exports.CreditNotes`

- `create(_:_:)`: `POST /api/v2/exports/credit_notes`

### `ChargebeeContracts5.Exports.Customers`

- `create(_:_:)`: `POST /api/v2/exports/customers`

### `ChargebeeContracts5.Exports.DeferredRevenue`

- `create(_:_:)`: `POST /api/v2/exports/deferred_revenue`

### `ChargebeeContracts5.Exports.DifferentialPrices`

- `create(_:_:)`: `POST /api/v2/exports/differential_prices`

### `ChargebeeContracts5.Exports.Entitlements`

- `create(_:_:)`: `POST /api/v2/exports/entitlements`

### `ChargebeeContracts5.Exports.Features`

- `create(_:_:)`: `POST /api/v2/exports/features`

### `ChargebeeContracts5.Exports.Invoices`

- `create(_:_:)`: `POST /api/v2/exports/invoices`

### `ChargebeeContracts5.Exports.ItemFamilies`

- `create(_:_:)`: `POST /api/v2/exports/item_families`

### `ChargebeeContracts5.Exports.ItemPrices`

- `create(_:_:)`: `POST /api/v2/exports/item_prices`

### `ChargebeeContracts5.Exports.Items`

- `create(_:_:)`: `POST /api/v2/exports/items`

### `ChargebeeContracts5.Exports.Orders`

- `create(_:_:)`: `POST /api/v2/exports/orders`

### `ChargebeeContracts5.Exports.PriceVariants`

- `create(_:_:)`: `POST /api/v2/exports/price_variants`

### `ChargebeeContracts5.Exports.Ramps`

- `create(_:_:)`: `POST /api/v2/exports/ramps`

### `ChargebeeContracts5.Exports.RevenueRecognition`

- `create(_:_:)`: `POST /api/v2/exports/revenue_recognition`

### `ChargebeeContracts5.Exports.Subscriptions`

- `create(_:_:)`: `POST /api/v2/exports/subscriptions`

### `ChargebeeContracts5.Exports.Transactions`

- `create(_:_:)`: `POST /api/v2/exports/transactions`

### `ChargebeeContracts5.PortalSessions`

- `create(_:_:)`: `POST /api/v2/portal_sessions`
- `activate(portalSessionId:_:_:)`: `POST /api/v2/portal_sessions/{portalSessionId}/activate`
- `logout(portalSessionId:_:)`: `POST /api/v2/portal_sessions/{portalSessionId}/logout`
- `get(portalSessionId:_:)`: `GET /api/v2/portal_sessions/{portalSessionId}`

### `ChargebeeContracts5.ResourceMigrations.RetrieveLatest`

- `get(_:_:)`: `GET /api/v2/resource_migrations/retrieve_latest`

### `ChargebeeContracts5.SiteMigrationDetails`

- `list(_:_:)`: `GET /api/v2/site_migration_details`

### `ChargebeeContracts5.TimeMachines`

- `get(timeMachineName:_:)`: `GET /api/v2/time_machines/{timeMachineName}`
- `travelForward(timeMachineName:_:_:)`: `POST /api/v2/time_machines/{timeMachineName}/travel_forward`
- `startAfresh(timeMachineName:_:_:)`: `POST /api/v2/time_machines/{timeMachineName}/start_afresh`

### `ChargebeeContracts5.Usages`

- `list(_:_:)`: `GET /api/v2/usages`

### `ChargebeeContracts5.Usages.Pdf`

- `create(_:_:)`: `POST /api/v2/usages/pdf`

### `ChargebeeContracts6.AttachedItems`

- `get(attachedItemId:_:_:)`: `GET /api/v2/attached_items/{attachedItemId}`
- `update(attachedItemId:_:_:)`: `POST /api/v2/attached_items/{attachedItemId}`
- `delete(attachedItemId:_:_:)`: `POST /api/v2/attached_items/{attachedItemId}/delete`

### `ChargebeeContracts6.Configurations`

- `get(_:)`: `GET /api/v2/configurations`

### `ChargebeeContracts6.CreditUnits`

- `list(_:_:)`: `GET /api/v2/credit_units`
- `create(_:_:)`: `POST /api/v2/credit_units`
- `archiveCommand(creditUnitId:_:)`: `POST /api/v2/credit_units/{creditUnitId}/archive_command`
- `update(creditUnitId:_:_:)`: `POST /api/v2/credit_units/{creditUnitId}`
- `reactivateCommand(creditUnitId:_:)`: `POST /api/v2/credit_units/{creditUnitId}/reactivate_command`

### `ChargebeeContracts6.CustomFieldConfigs`

- `list(_:_:)`: `GET /api/v2/custom_field_configs`

### `ChargebeeContracts6.CustomFieldConfigs.Retrieve`

- `get(_:_:)`: `GET /api/v2/custom_field_configs/retrieve`

### `ChargebeeContracts6.DifferentialPrices`

- `delete(differentialPriceId:_:_:)`: `POST /api/v2/differential_prices/{differentialPriceId}/delete`
- `list(_:_:)`: `GET /api/v2/differential_prices`
- `get(differentialPriceId:_:_:)`: `GET /api/v2/differential_prices/{differentialPriceId}`
- `update(differentialPriceId:_:_:)`: `POST /api/v2/differential_prices/{differentialPriceId}`

### `ChargebeeContracts6.Features`

- `list(_:_:)`: `GET /api/v2/features`
- `create(_:_:)`: `POST /api/v2/features`
- `delete(featureId:_:)`: `POST /api/v2/features/{featureId}/delete`
- `get(featureId:_:)`: `GET /api/v2/features/{featureId}`
- `update(featureId:_:_:)`: `POST /api/v2/features/{featureId}`
- `archiveCommand(featureId:_:)`: `POST /api/v2/features/{featureId}/archive_command`
- `activateCommand(featureId:_:)`: `POST /api/v2/features/{featureId}/activate_command`
- `reactivateCommand(featureId:_:)`: `POST /api/v2/features/{featureId}/reactivate_command`

### `ChargebeeContracts6.Features.ItemEntitlements`

- `list(featureId:_:_:)`: `GET /api/v2/features/{featureId}/item_entitlements`
- `create(featureId:_:_:)`: `POST /api/v2/features/{featureId}/item_entitlements`

### `ChargebeeContracts6.FullExports.Status`

- `get(_:_:)`: `GET /api/v2/full_exports/status`

### `ChargebeeContracts6.ItemFamilies`

- `delete(itemFamilyId:_:)`: `POST /api/v2/item_families/{itemFamilyId}/delete`
- `list(_:_:)`: `GET /api/v2/item_families`
- `create(_:_:)`: `POST /api/v2/item_families`
- `get(itemFamilyId:_:)`: `GET /api/v2/item_families/{itemFamilyId}`
- `update(itemFamilyId:_:_:)`: `POST /api/v2/item_families/{itemFamilyId}`

### `ChargebeeContracts6.ItemPrices`

- `get(itemPriceId:_:)`: `GET /api/v2/item_prices/{itemPriceId}`
- `update(itemPriceId:_:_:)`: `POST /api/v2/item_prices/{itemPriceId}`
- `delete(itemPriceId:_:)`: `POST /api/v2/item_prices/{itemPriceId}/delete`
- `list(_:_:)`: `GET /api/v2/item_prices`
- `create(_:_:)`: `POST /api/v2/item_prices`
- `differentialPrices(itemPriceId:_:_:)`: `POST /api/v2/item_prices/{itemPriceId}/differential_prices`

### `ChargebeeContracts6.ItemPrices.ApplicableItemPrices`

- `list(itemPriceId:_:_:)`: `GET /api/v2/item_prices/{itemPriceId}/applicable_item_prices`

### `ChargebeeContracts6.ItemPrices.ApplicableItems`

- `list(itemPriceId:_:_:)`: `GET /api/v2/item_prices/{itemPriceId}/applicable_items`

### `ChargebeeContracts6.Items`

- `list(_:_:)`: `GET /api/v2/items`
- `create(_:_:)`: `POST /api/v2/items`
- `delete(itemId:_:)`: `POST /api/v2/items/{itemId}/delete`
- `get(itemId:_:)`: `GET /api/v2/items/{itemId}`
- `update(itemId:_:_:)`: `POST /api/v2/items/{itemId}`

### `ChargebeeContracts6.Items.AttachedItems`

- `list(itemId:_:_:)`: `GET /api/v2/items/{itemId}/attached_items`
- `create(itemId:_:_:)`: `POST /api/v2/items/{itemId}/attached_items`

### `ChargebeeContracts6.Items.ItemEntitlements`

- `list(itemId:_:_:)`: `GET /api/v2/items/{itemId}/item_entitlements`
- `create(itemId:_:_:)`: `POST /api/v2/items/{itemId}/item_entitlements`

### `ChargebeeContracts6.PaymentIntents`

- `get(paymentIntentId:_:)`: `GET /api/v2/payment_intents/{paymentIntentId}`
- `update(paymentIntentId:_:_:)`: `POST /api/v2/payment_intents/{paymentIntentId}`
- `create(_:_:)`: `POST /api/v2/payment_intents`

### `ChargebeeContracts6.PriceRamps`

- `list(_:_:)`: `GET /api/v2/price_ramps`
- `create(_:_:)`: `POST /api/v2/price_ramps`
- `delete(priceRampId:_:)`: `POST /api/v2/price_ramps/{priceRampId}/delete`
- `get(priceRampId:_:)`: `GET /api/v2/price_ramps/{priceRampId}`
- `update(priceRampId:_:_:)`: `POST /api/v2/price_ramps/{priceRampId}`

### `ChargebeeContracts6.PriceVariants`

- `delete(priceVariantId:_:)`: `POST /api/v2/price_variants/{priceVariantId}/delete`
- `list(_:_:)`: `GET /api/v2/price_variants`
- `create(_:_:)`: `POST /api/v2/price_variants`
- `get(priceVariantId:_:)`: `GET /api/v2/price_variants/{priceVariantId}`
- `update(priceVariantId:_:_:)`: `POST /api/v2/price_variants/{priceVariantId}`

### `ChargebeeContracts6.Products`

- `get(productId:_:)`: `GET /api/v2/products/{productId}`
- `update(productId:_:_:)`: `POST /api/v2/products/{productId}`
- `delete(productId:_:)`: `POST /api/v2/products/{productId}/delete`
- `updateOptions(productId:_:_:)`: `POST /api/v2/products/{productId}/update_options`
- `list(_:_:)`: `GET /api/v2/products`
- `create(_:_:)`: `POST /api/v2/products`

### `ChargebeeContracts6.Products.Variants`

- `list(productId:_:_:)`: `GET /api/v2/products/{productId}/variants`
- `create(productId:_:_:)`: `POST /api/v2/products/{productId}/variants`

### `ChargebeeContracts6.Variants`

- `get(productVariantId:_:)`: `GET /api/v2/variants/{productVariantId}`
- `update(productVariantId:_:_:)`: `POST /api/v2/variants/{productVariantId}`
- `delete(productVariantId:_:)`: `POST /api/v2/variants/{productVariantId}/delete`

### `ChargebeeContracts7.BusinessEntities`

- `get(businessEntityId:_:)`: `GET /api/v2/business_entities/{businessEntityId}`
- `update(businessEntityId:_:_:)`: `POST /api/v2/business_entities/{businessEntityId}`
- `list(_:_:)`: `GET /api/v2/business_entities`
- `create(_:_:)`: `POST /api/v2/business_entities`

### `ChargebeeContracts7.BusinessEntities.Transfers`

- `list(_:_:)`: `GET /api/v2/business_entities/transfers`
- `create(_:_:)`: `POST /api/v2/business_entities/transfers`

### `ChargebeeContracts7.CsvTaxRules`

- `create(_:_:)`: `POST /api/v2/csv_tax_rules`

### `ChargebeeContracts7.Currencies`

- `addSchedule(siteCurrencyId:_:_:)`: `POST /api/v2/currencies/{siteCurrencyId}/add_schedule`
- `create(_:_:)`: `POST /api/v2/currencies`
- `get(siteCurrencyId:_:)`: `GET /api/v2/currencies/{siteCurrencyId}`
- `update(siteCurrencyId:_:_:)`: `POST /api/v2/currencies/{siteCurrencyId}`
- `removeSchedule(siteCurrencyId:_:)`: `POST /api/v2/currencies/{siteCurrencyId}/remove_schedule`

### `ChargebeeContracts7.Currencies.List`

- `get(_:_:)`: `GET /api/v2/currencies/list`

### `ChargebeeContracts7.Entitlements`

- `list(_:_:)`: `GET /api/v2/entitlements`
- `create(_:_:)`: `POST /api/v2/entitlements`

### `ChargebeeContracts7.InAppSubscriptions`

- `retrieve(inAppSubscriptionAppId:_:_:)`: `POST /api/v2/in_app_subscriptions/{inAppSubscriptionAppId}/retrieve`
- `importReceipt(inAppSubscriptionAppId:_:_:)`: `POST /api/v2/in_app_subscriptions/{inAppSubscriptionAppId}/import_receipt`
- `importSubscription(inAppSubscriptionAppId:_:_:)`: `POST /api/v2/in_app_subscriptions/{inAppSubscriptionAppId}/import_subscription`
- `processPurchaseCommand(inAppSubscriptionAppId:_:_:)`: `POST /api/v2/in_app_subscriptions/{inAppSubscriptionAppId}/process_purchase_command`

### `ChargebeeContracts7.InvoiceRetryContexts`

- `list(_:_:)`: `GET /api/v2/invoice_retry_contexts`

### `ChargebeeContracts7.Meters`

- `list(_:_:)`: `GET /api/v2/meters`

### `ChargebeeContracts7.NonSubscriptions`

- `oneTimePurchase(nonSubscriptionAppId:_:_:)`: `POST /api/v2/non_subscriptions/{nonSubscriptionAppId}/one_time_purchase`

### `ChargebeeContracts7.OmnichannelOneTimeOrders`

- `list(_:_:)`: `GET /api/v2/omnichannel_one_time_orders`
- `get(omnichannelOneTimeOrderId:_:)`: `GET /api/v2/omnichannel_one_time_orders/{omnichannelOneTimeOrderId}`

### `ChargebeeContracts7.OmnichannelSubscriptionItems.ScheduledChanges`

- `list(omnichannelSubscriptionItemId:_:_:)`: `GET /api/v2/omnichannel_subscription_items/{omnichannelSubscriptionItemId}/scheduled_changes`

### `ChargebeeContracts7.OmnichannelSubscriptions`

- `move(omnichannelSubscriptionId:_:_:)`: `POST /api/v2/omnichannel_subscriptions/{omnichannelSubscriptionId}/move`
- `get(omnichannelSubscriptionId:_:)`: `GET /api/v2/omnichannel_subscriptions/{omnichannelSubscriptionId}`
- `list(_:_:)`: `GET /api/v2/omnichannel_subscriptions`

### `ChargebeeContracts7.OmnichannelSubscriptions.OmnichannelTransactions`

- `list(omnichannelSubscriptionId:_:_:)`: `GET /api/v2/omnichannel_subscriptions/{omnichannelSubscriptionId}/omnichannel_transactions`

### `ChargebeeContracts7.OrganizationDetails`

- `list(_:_:)`: `GET /api/v2/organization_details`
- `create(_:_:)`: `POST /api/v2/organization_details`
- `get(organizationDetailId:_:)`: `GET /api/v2/organization_details/{organizationDetailId}`

### `ChargebeeContracts7.PaymentScheduleSchemes`

- `get(paymentScheduleSchemeId:_:)`: `GET /api/v2/payment_schedule_schemes/{paymentScheduleSchemeId}`
- `list(_:_:)`: `GET /api/v2/payment_schedule_schemes`
- `create(_:_:)`: `POST /api/v2/payment_schedule_schemes`
- `delete(paymentScheduleSchemeId:_:)`: `POST /api/v2/payment_schedule_schemes/{paymentScheduleSchemeId}/delete`

### `ChargebeeContracts7.PaymentVouchers`

- `get(paymentVoucherId:_:)`: `GET /api/v2/payment_vouchers/{paymentVoucherId}`
- `create(_:_:)`: `POST /api/v2/payment_vouchers`

### `ChargebeeContracts7.Pc2MigrationItemFamilies`

- `delete(pc2MigrationItemFamilyId:_:)`: `POST /api/v2/pc2_migration_item_families/{pc2MigrationItemFamilyId}/delete`
- `get(pc2MigrationItemFamilyId:_:)`: `GET /api/v2/pc2_migration_item_families/{pc2MigrationItemFamilyId}`
- `update(pc2MigrationItemFamilyId:_:_:)`: `POST /api/v2/pc2_migration_item_families/{pc2MigrationItemFamilyId}`
- `list(_:_:)`: `GET /api/v2/pc2_migration_item_families`
- `create(_:_:)`: `POST /api/v2/pc2_migration_item_families`

### `ChargebeeContracts7.Pc2MigrationItemPrices`

- `list(_:_:)`: `GET /api/v2/pc2_migration_item_prices`
- `delete(pc2MigrationItemPriceId:_:)`: `POST /api/v2/pc2_migration_item_prices/{pc2MigrationItemPriceId}/delete`
- `get(pc2MigrationItemPriceId:_:)`: `GET /api/v2/pc2_migration_item_prices/{pc2MigrationItemPriceId}`
- `update(pc2MigrationItemPriceId:_:_:)`: `POST /api/v2/pc2_migration_item_prices/{pc2MigrationItemPriceId}`

### `ChargebeeContracts7.Pc2MigrationItems`

- `get(pc2MigrationItemId:_:)`: `GET /api/v2/pc2_migration_items/{pc2MigrationItemId}`
- `update(pc2MigrationItemId:_:_:)`: `POST /api/v2/pc2_migration_items/{pc2MigrationItemId}`
- `delete(pc2MigrationItemId:_:)`: `POST /api/v2/pc2_migration_items/{pc2MigrationItemId}/delete`
- `list(_:_:)`: `GET /api/v2/pc2_migration_items`
- `create(_:_:)`: `POST /api/v2/pc2_migration_items`

### `ChargebeeContracts7.Pc2MigrationItems.ApplicableItems`

- `list(_:_:)`: `GET /api/v2/pc2_migration_items/applicable_items`

### `ChargebeeContracts7.Pc2Migrations`

- `contactSupport(pc2MigrationId:_:)`: `POST /api/v2/pc2_migrations/{pc2MigrationId}/contact_support`
- `get(pc2MigrationId:_:)`: `GET /api/v2/pc2_migrations/{pc2MigrationId}`
- `create(_:)`: `POST /api/v2/pc2_migrations`
- `initiate(pc2MigrationId:_:)`: `POST /api/v2/pc2_migrations/{pc2MigrationId}/initiate`

### `ChargebeeContracts7.Preferences`

- `list(_:_:)`: `GET /api/v2/preferences`
- `create(_:_:)`: `POST /api/v2/preferences`

### `ChargebeeContracts7.Preferences.Definitions`

- `list(_:_:)`: `GET /api/v2/preferences/definitions`

### `ChargebeeContracts7.PricingPageSessions.CreateForExistingSubscription`

- `create(_:_:)`: `POST /api/v2/pricing_page_sessions/create_for_existing_subscription`

### `ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription`

- `create(_:_:)`: `POST /api/v2/pricing_page_sessions/create_for_new_subscription`

### `ChargebeeContracts7.Purchases`

- `create(_:_:)`: `POST /api/v2/purchases`

### `ChargebeeContracts7.Purchases.Estimate`

- `create(_:_:)`: `POST /api/v2/purchases/estimate`

### `ChargebeeContracts7.Ramps`

- `get(rampId:_:)`: `GET /api/v2/ramps/{rampId}`
- `list(_:_:)`: `GET /api/v2/ramps`
- `update(rampId:_:_:)`: `POST /api/v2/ramps/{rampId}/update`
- `delete(rampId:_:)`: `POST /api/v2/ramps/{rampId}/delete`

### `ChargebeeContracts7.RecordedPurchases`

- `get(recordedPurchaseId:_:)`: `GET /api/v2/recorded_purchases/{recordedPurchaseId}`
- `create(_:_:)`: `POST /api/v2/recorded_purchases`

### `ChargebeeContracts7.RetrySegments`

- `list(_:_:)`: `GET /api/v2/retry_segments`
- `get(retrySegmentId:_:)`: `GET /api/v2/retry_segments/{retrySegmentId}`

### `ChargebeeContracts7.Rules`

- `get(ruleId:_:)`: `GET /api/v2/rules/{ruleId}`

### `ChargebeeContracts7.SitePcMetaRecords`

- `list(_:_:)`: `GET /api/v2/site_pc_meta_records`

### `ChargebeeContracts7.UsageEvents`

- `create(_:_:)`: `POST //{site}.ingest.chargebee.com/api/v2/usage_events`

### `ChargebeeContracts8.Alerts`

- `get(alertId:_:)`: `GET /api/v2/alerts/{alertId}`
- `update(alertId:_:_:)`: `POST /api/v2/alerts/{alertId}`
- `delete(alertId:_:)`: `POST /api/v2/alerts/{alertId}/delete`
- `list(_:_:)`: `GET /api/v2/alerts`
- `create(_:_:)`: `POST /api/v2/alerts`

### `ChargebeeContracts8.Alerts.AlertStatuses`

- `list(alertId:_:_:)`: `GET /api/v2/alerts/{alertId}/alert_statuses`

### `ChargebeeContracts8.Batch.UsageEvents`

- `create(_:_:)`: `POST //{site}.ingest.chargebee.com/api/v2/batch/usage_events`

### `ChargebeeContracts8.BusinessRules`

- `deleteDraft(businessRuleId:_:)`: `POST /api/v2/business_rules/{businessRuleId}/delete_draft`
- `release(businessRuleId:_:)`: `POST /api/v2/business_rules/{businessRuleId}/release`
- `activate(businessRuleId:_:)`: `POST /api/v2/business_rules/{businessRuleId}/activate`
- `delete(businessRuleId:_:)`: `POST /api/v2/business_rules/{businessRuleId}/delete`
- `deactivate(businessRuleId:_:)`: `POST /api/v2/business_rules/{businessRuleId}/deactivate`
- `get(businessRuleId:_:)`: `GET /api/v2/business_rules/{businessRuleId}`
- `list(_:_:)`: `GET /api/v2/business_rules`
- `create(_:_:)`: `POST /api/v2/business_rules`

### `ChargebeeContracts8.BusinessRules.ApplyRules`

- `create(_:_:)`: `POST /api/v2/business_rules/apply_rules`

### `ChargebeeContracts8.BusinessRules.Draft`

- `get(businessRuleId:_:)`: `GET /api/v2/business_rules/{businessRuleId}/draft`
- `update(businessRuleId:_:_:)`: `POST /api/v2/business_rules/{businessRuleId}/draft`

### `ChargebeeContracts8.BusinessRulesets`

- `get(businessRulesetId:_:)`: `GET /api/v2/business_rulesets/{businessRulesetId}`
- `update(businessRulesetId:_:_:)`: `POST /api/v2/business_rulesets/{businessRulesetId}`
- `removeRules(businessRulesetId:_:_:)`: `POST /api/v2/business_rulesets/{businessRulesetId}/remove_rules`
- `delete(businessRulesetId:_:)`: `POST /api/v2/business_rulesets/{businessRulesetId}/delete`
- `deactivate(businessRulesetId:_:)`: `POST /api/v2/business_rulesets/{businessRulesetId}/deactivate`
- `list(_:_:)`: `GET /api/v2/business_rulesets`
- `create(_:_:)`: `POST /api/v2/business_rulesets`
- `activate(businessRulesetId:_:)`: `POST /api/v2/business_rulesets/{businessRulesetId}/activate`
- `addRules(businessRulesetId:_:_:)`: `POST /api/v2/business_rulesets/{businessRulesetId}/add_rules`

### `ChargebeeContracts8.BusinessRulesets.Rules`

- `get(businessRulesetId:_:_:)`: `GET /api/v2/business_rulesets/{businessRulesetId}/rules`

### `ChargebeeContracts8.CollectionsPaymentPromises`

- `list(_:_:)`: `GET /api/v2/collections_payment_promises`
- `create(_:_:)`: `POST /api/v2/collections_payment_promises`
- `cancel(collectionsPaymentPromiseId:_:)`: `POST /api/v2/collections_payment_promises/{collectionsPaymentPromiseId}/cancel`
- `get(collectionsPaymentPromiseId:_:)`: `GET /api/v2/collections_payment_promises/{collectionsPaymentPromiseId}`
- `update(collectionsPaymentPromiseId:_:_:)`: `POST /api/v2/collections_payment_promises/{collectionsPaymentPromiseId}`

### `ChargebeeContracts8.Einvoices`

- `list(_:_:)`: `GET /api/v2/einvoices`
- `get(einvoiceId:_:)`: `GET /api/v2/einvoices/{einvoiceId}`

### `ChargebeeContracts8.GrantBlocks`

- `list(_:_:)`: `GET /api/v2/grant_blocks`

### `ChargebeeContracts8.LedgerAccountBalances`

- `list(_:_:)`: `GET /api/v2/ledger_account_balances`

### `ChargebeeContracts8.LedgerAccountBalances.UpdateOverdraftLimit`

- `create(_:_:)`: `POST /api/v2/ledger_account_balances/update_overdraft_limit`

### `ChargebeeContracts8.LedgerEntries`

- `list(_:_:)`: `GET /api/v2/ledger_entries`

### `ChargebeeContracts8.LedgerOperations`

- `list(_:_:)`: `GET /api/v2/ledger_operations`
- `get(ledgerOperationId:_:)`: `GET /api/v2/ledger_operations/{ledgerOperationId}`

### `ChargebeeContracts8.LedgerOperations.Allocate`

- `create(_:_:)`: `POST /api/v2/ledger_operations/allocate`

### `ChargebeeContracts8.LedgerOperations.Authorize`

- `create(_:_:)`: `POST /api/v2/ledger_operations/authorize`

### `ChargebeeContracts8.LedgerOperations.Capture`

- `create(_:_:)`: `POST /api/v2/ledger_operations/capture`

### `ChargebeeContracts8.LedgerOperations.CaptureAuthorization`

- `create(_:_:)`: `POST /api/v2/ledger_operations/capture_authorization`

### `ChargebeeContracts8.LedgerOperations.ReleaseAuthorization`

- `create(_:_:)`: `POST /api/v2/ledger_operations/release_authorization`

### `ChargebeeContracts8.MeteredFeatures`

- `reactivateCommand(meteredFeatureId:_:)`: `POST /api/v2/metered_features/{meteredFeatureId}/reactivate_command`
- `delete(meteredFeatureId:_:)`: `POST /api/v2/metered_features/{meteredFeatureId}/delete`
- `create(_:_:)`: `POST /api/v2/metered_features`
- `archiveCommand(meteredFeatureId:_:)`: `POST /api/v2/metered_features/{meteredFeatureId}/archive_command`
- `cancelScheduledCreditRateChange(meteredFeatureId:_:_:)`: `POST /api/v2/metered_features/{meteredFeatureId}/cancel_scheduled_credit_rate_change`
- `updateCreditRate(meteredFeatureId:_:_:)`: `POST /api/v2/metered_features/{meteredFeatureId}/update_credit_rate`
- `createCreditRate(meteredFeatureId:_:_:)`: `POST /api/v2/metered_features/{meteredFeatureId}/create_credit_rate`
- `removeCreditRateOverride(meteredFeatureId:_:_:)`: `POST /api/v2/metered_features/{meteredFeatureId}/remove_credit_rate_override`
- `setCreditRateOverride(meteredFeatureId:_:_:)`: `POST /api/v2/metered_features/{meteredFeatureId}/set_credit_rate_override`
- `cancelScheduledCreditRateOverrideChange(meteredFeatureId:_:_:)`: `POST /api/v2/metered_features/{meteredFeatureId}/cancel_scheduled_credit_rate_override_change`

### `ChargebeeContracts8.MeteredFeatures.CreditRate`

- `get(meteredFeatureId:_:)`: `GET /api/v2/metered_features/{meteredFeatureId}/credit_rate`

### `ChargebeeContracts8.MeteredFeatures.CreditRateOverride`

- `get(meteredFeatureId:_:_:)`: `GET /api/v2/metered_features/{meteredFeatureId}/credit_rate_override`

### `ChargebeeContracts8.MeteredFeatures.CreditRateVersions`

- `list(meteredFeatureId:_:_:)`: `GET /api/v2/metered_features/{meteredFeatureId}/credit_rate_versions`

### `ChargebeeContracts8.MeteredFeatures.MeterConfigurations`

- `list(meteredFeatureId:_:_:)`: `GET /api/v2/metered_features/{meteredFeatureId}/meter_configurations`
- `create(meteredFeatureId:_:_:)`: `POST /api/v2/metered_features/{meteredFeatureId}/meter_configurations`

### `ChargebeeContracts8.MeteredFeatures.MeterConfigurations.Remove`

- `create(meteredFeatureId:_:_:)`: `POST /api/v2/metered_features/{meteredFeatureId}/meter_configurations/remove`

### `ChargebeeContracts8.OfferEvents`

- `create(_:_:)`: `POST //{site}.grow.chargebee.com/api/v2/offer_events`

### `ChargebeeContracts8.OfferFulfillments`

- `create(_:_:)`: `POST //{site}.grow.chargebee.com/api/v2/offer_fulfillments`
- `get(offerFulfillmentId:_:)`: `GET //{site}.grow.chargebee.com/api/v2/offer_fulfillments/{offerFulfillmentId}`
- `update(offerFulfillmentId:_:_:)`: `POST //{site}.grow.chargebee.com/api/v2/offer_fulfillments/{offerFulfillmentId}`

### `ChargebeeContracts8.PersonalizedOffers`

- `create(_:_:)`: `POST //{site}.grow.chargebee.com/api/v2/personalized_offers`

### `ChargebeeContracts8.PromotionalGrants`

- `create(_:_:)`: `POST /api/v2/promotional_grants`

### `ChargebeeContracts8.UsageFiles.ProcessingStatus`

- `get(usageFileId:_:)`: `GET //{site}.file-ingest.chargebee.com/api/v2/usage_files/{usageFileId}/processing_status`

### `ChargebeeContracts8.UsageFiles.UploadUrl`

- `create(_:_:)`: `POST //{site}.file-ingest.chargebee.com/api/v2/usage_files/upload_url`

### `ChargebeeContracts8.WebhookEndpoints`

- `delete(webhookEndpointId:_:)`: `POST /api/v2/webhook_endpoints/{webhookEndpointId}/delete`
- `get(webhookEndpointId:_:)`: `GET /api/v2/webhook_endpoints/{webhookEndpointId}`
- `update(webhookEndpointId:_:_:)`: `POST /api/v2/webhook_endpoints/{webhookEndpointId}`
- `list(_:_:)`: `GET /api/v2/webhook_endpoints`
- `create(_:_:)`: `POST /api/v2/webhook_endpoints`

## Laws

- `Chargebee.API.Laws.reads(_:)`

## Left out

- Idempotency keys: Chargebee's description does not state the header `chargebee-idempotency-key`. Set it on the HTTP client where a call must not run twice.
- Checking that a webhook comes from your site. The payload of each event is a type, such as `Chargebee.SubscriptionPauseScheduledEvent`.
- Some values go as JSON text inside a form field. At the top of a request they are `Chargebee.Encoded` values; within an object, such as `billingAddress`, they are a `String` in which you write the JSON.
- A list filter such as `in` is the text Chargebee reads, such as `["a","b"]`.

## Notice

`Tests/Fixtures/openapi.json` is Chargebee's own description, 520 operations, copied unchanged from [chargebee/openapi](https://github.com/chargebee/openapi/blob/c839114bd09dcbe907c62e914059a2015442ad9b/spec/chargebee_api_v2_pc_v2_spec.json). It keeps its own licence, the MIT License in `Tests/Fixtures/LICENSE`; the licences of this package cover only what we add. This package is independent of Chargebee, which neither makes nor endorses it.

The generated code follows Chargebee's own client where the description differs from it: see `Tests/Fixtures/NOTICE.md`. `swift run --traits Generator "Chargebee Generator" generate` writes the code again, and `coverage` in the place of `generate` lists what is missing.
