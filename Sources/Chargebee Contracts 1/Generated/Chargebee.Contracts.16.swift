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

extension ChargebeeContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subscriptions: Subscriptions.Interface, Sendable {
        public protocol Interface {
            var retrieveAdvanceInvoiceSchedule: ChargebeeContracts1.Subscriptions.RetrieveAdvanceInvoiceSchedule { get }
            var retrieveWithScheduledChanges: ChargebeeContracts1.Subscriptions.RetrieveWithScheduledChanges { get }
            var discounts: ChargebeeContracts1.Subscriptions.Discounts { get }
            var contractTerms: ChargebeeContracts1.Subscriptions.ContractTerms { get }
            var scheduledChanges: ChargebeeContracts1.Subscriptions.ScheduledChanges { get }
            var renewalEstimate: ChargebeeContracts1.Subscriptions.RenewalEstimate { get }
            var usages: ChargebeeContracts1.Subscriptions.Usages { get }
            var subscriptionEntitlements: ChargebeeContracts1.Subscriptions.SubscriptionEntitlements { get }
            var entitlementOverrides: ChargebeeContracts1.Subscriptions.EntitlementOverrides { get }
            var usageSummary: ChargebeeContracts1.Subscriptions.UsageSummary { get }
            var usageCharges: ChargebeeContracts1.Subscriptions.UsageCharges { get }
            var applicableAlerts: ChargebeeContracts1.Subscriptions.ApplicableAlerts { get }
            var alertStatuses: ChargebeeContracts1.Subscriptions.AlertStatuses { get }
            var creditRates: ChargebeeContracts1.Subscriptions.CreditRates { get }
            func removeAdvanceInvoiceSchedule(
                subscriptionId: String,
                _ headers: ChargebeeContracts1.Subscriptions.Request.RemoveAdvanceInvoiceScheduleHeaders,
                _ request: ChargebeeContracts1.Subscriptions.Request.RemoveAdvanceInvoiceSchedule
            ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.RemoveAdvanceInvoiceSchedule
            func updateForItems(
                subscriptionId: String,
                _ headers: ChargebeeContracts1.Subscriptions.Request.UpdateForItemsHeaders,
                _ request: ChargebeeContracts1.Subscriptions.Request.UpdateForItems
            ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.UpdateForItems
            func removeCoupons(
                subscriptionId: String,
                _ headers: ChargebeeContracts1.Subscriptions.Request.RemoveCouponsHeaders,
                _ request: ChargebeeContracts1.Subscriptions.Request.RemoveCoupons
            ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.RemoveCoupons
            func resume(
                subscriptionId: String,
                _ headers: ChargebeeContracts1.Subscriptions.Request.ResumeHeaders,
                _ request: ChargebeeContracts1.Subscriptions.Request.Resume
            ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.Resume
            func cancelForItems(
                subscriptionId: String,
                _ headers: ChargebeeContracts1.Subscriptions.Request.CancelForItemsHeaders,
                _ request: ChargebeeContracts1.Subscriptions.Request.CancelForItems
            ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.CancelForItems
            func regenerateInvoice(
                subscriptionId: String,
                _ headers: ChargebeeContracts1.Subscriptions.Request.RegenerateInvoiceHeaders,
                _ request: ChargebeeContracts1.Subscriptions.Request.RegenerateInvoice
            ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.RegenerateInvoice
            func list(
                _ query: ChargebeeContracts1.Subscriptions.Request.ListQuery,
                _ headers: ChargebeeContracts1.Subscriptions.Request.ListHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.List
            func move(
                subscriptionId: String,
                _ headers: ChargebeeContracts1.Subscriptions.Request.MoveHeaders,
                _ request: ChargebeeContracts1.Subscriptions.Request.Move
            ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.Move
            func removeScheduledCancellation(
                subscriptionId: String,
                _ headers: ChargebeeContracts1.Subscriptions.Request.RemoveScheduledCancellationHeaders,
                _ request: ChargebeeContracts1.Subscriptions.Request.RemoveScheduledCancellation
            ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.RemoveScheduledCancellation
            func reactivate(
                subscriptionId: String,
                _ headers: ChargebeeContracts1.Subscriptions.Request.ReactivateHeaders,
                _ request: ChargebeeContracts1.Subscriptions.Request.Reactivate
            ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.Reactivate
            func chargeFutureRenewals(
                subscriptionId: String,
                _ headers: ChargebeeContracts1.Subscriptions.Request.ChargeFutureRenewalsHeaders,
                _ request: ChargebeeContracts1.Subscriptions.Request.ChargeFutureRenewals
            ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.ChargeFutureRenewals
            func addChargeAtTermEnd(
                subscriptionId: String,
                _ headers: ChargebeeContracts1.Subscriptions.Request.AddChargeAtTermEndHeaders,
                _ request: ChargebeeContracts1.Subscriptions.Request.AddChargeAtTermEnd
            ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.AddChargeAtTermEnd
            func removeScheduledChanges(
                subscriptionId: String,
                _ headers: ChargebeeContracts1.Subscriptions.Request.RemoveScheduledChangesHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.RemoveScheduledChanges
            func changeTermEnd(
                subscriptionId: String,
                _ headers: ChargebeeContracts1.Subscriptions.Request.ChangeTermEndHeaders,
                _ request: ChargebeeContracts1.Subscriptions.Request.ChangeTermEnd
            ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.ChangeTermEnd
            func delete(subscriptionId: String, _ headers: ChargebeeContracts1.Subscriptions.Request.DeleteHeaders) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.Delete
            func importUnbilledCharges(
                subscriptionId: String,
                _ headers: ChargebeeContracts1.Subscriptions.Request.ImportUnbilledChargesHeaders,
                _ request: ChargebeeContracts1.Subscriptions.Request.ImportUnbilledCharges
            ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.ImportUnbilledCharges
            func removeScheduledResumption(
                subscriptionId: String,
                _ headers: ChargebeeContracts1.Subscriptions.Request.RemoveScheduledResumptionHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.RemoveScheduledResumption
            func get(subscriptionId: String, _ headers: ChargebeeContracts1.Subscriptions.Request.GetHeaders) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.Get
            func importContractTerm(
                subscriptionId: String,
                _ headers: ChargebeeContracts1.Subscriptions.Request.ImportContractTermHeaders,
                _ request: ChargebeeContracts1.Subscriptions.Request.ImportContractTerm
            ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.ImportContractTerm
            func overrideBillingProfile(
                subscriptionId: String,
                _ headers: ChargebeeContracts1.Subscriptions.Request.OverrideBillingProfileHeaders,
                _ request: ChargebeeContracts1.Subscriptions.Request.OverrideBillingProfile
            ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.OverrideBillingProfile
            func removeScheduledPause(
                subscriptionId: String,
                _ headers: ChargebeeContracts1.Subscriptions.Request.RemoveScheduledPauseHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.RemoveScheduledPause
            func editAdvanceInvoiceSchedule(
                subscriptionId: String,
                _ headers: ChargebeeContracts1.Subscriptions.Request.EditAdvanceInvoiceScheduleHeaders,
                _ request: ChargebeeContracts1.Subscriptions.Request.EditAdvanceInvoiceSchedule
            ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.EditAdvanceInvoiceSchedule
            func pause(
                subscriptionId: String,
                _ headers: ChargebeeContracts1.Subscriptions.Request.PauseHeaders,
                _ request: ChargebeeContracts1.Subscriptions.Request.Pause
            ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.Pause
            func updateScheduledChanges(
                subscriptionId: String,
                _ headers: ChargebeeContracts1.Subscriptions.Request.UpdateScheduledChangesHeaders,
                _ request: ChargebeeContracts1.Subscriptions.Request.UpdateScheduledChanges
            ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.UpdateScheduledChanges
            func cancelSubscriptionForItemsEstimate(
                subscriptionId: String,
                _ headers: ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimateHeaders,
                _ request: ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimate
            ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.CancelSubscriptionForItemsEstimate
            func resumeSubscriptionEstimate(
                subscriptionId: String,
                _ headers: ChargebeeContracts1.Subscriptions.Request.ResumeSubscriptionEstimateHeaders,
                _ request: ChargebeeContracts1.Subscriptions.Request.ResumeSubscriptionEstimate
            ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.ResumeSubscriptionEstimate
            func regenerateInvoiceEstimate(
                subscriptionId: String,
                _ headers: ChargebeeContracts1.Subscriptions.Request.RegenerateInvoiceEstimateHeaders,
                _ request: ChargebeeContracts1.Subscriptions.Request.RegenerateInvoiceEstimate
            ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.RegenerateInvoiceEstimate
            func changeTermEndEstimate(
                subscriptionId: String,
                _ headers: ChargebeeContracts1.Subscriptions.Request.ChangeTermEndEstimateHeaders,
                _ request: ChargebeeContracts1.Subscriptions.Request.ChangeTermEndEstimate
            ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.ChangeTermEndEstimate
            func pauseSubscriptionEstimate(
                subscriptionId: String,
                _ headers: ChargebeeContracts1.Subscriptions.Request.PauseSubscriptionEstimateHeaders,
                _ request: ChargebeeContracts1.Subscriptions.Request.PauseSubscriptionEstimate
            ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.PauseSubscriptionEstimate
            func advanceInvoiceEstimate(
                subscriptionId: String,
                _ headers: ChargebeeContracts1.Subscriptions.Request.AdvanceInvoiceEstimateHeaders,
                _ request: ChargebeeContracts1.Subscriptions.Request.AdvanceInvoiceEstimate
            ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.AdvanceInvoiceEstimate
            func deleteUsage(
                subscriptionId: String,
                _ headers: ChargebeeContracts1.Subscriptions.Request.DeleteUsageHeaders,
                _ request: ChargebeeContracts1.Subscriptions.Request.DeleteUsage
            ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.DeleteUsage
            func createRamp(
                subscriptionId: String,
                _ headers: ChargebeeContracts1.Subscriptions.Request.CreateRampHeaders,
                _ request: ChargebeeContracts1.Subscriptions.Request.CreateRamp
            ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.CreateRamp
        }
    }
}

extension ChargebeeContracts1.Subscriptions: HTTP.Interface {}

extension ChargebeeContracts1.Subscriptions.RemoveAdvanceInvoiceSchedule: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/subscriptions"
        \.subscriptionId
        "remove_advance_invoice_schedule"
        HTTP.Header.record(ChargebeeContracts1.Subscriptions.Request.RemoveAdvanceInvoiceScheduleHeaders.self)
        HTTP.Body.form(ChargebeeContracts1.Subscriptions.Request.RemoveAdvanceInvoiceSchedule.self)
    }
}

extension ChargebeeContracts1.Subscriptions.UpdateForItems: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/subscriptions"
        \.subscriptionId
        "update_for_items"
        HTTP.Header.record(ChargebeeContracts1.Subscriptions.Request.UpdateForItemsHeaders.self)
        HTTP.Body.form(ChargebeeContracts1.Subscriptions.Request.UpdateForItems.self)
    }
}

extension ChargebeeContracts1.Subscriptions.RemoveCoupons: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/subscriptions"
        \.subscriptionId
        "remove_coupons"
        HTTP.Header.record(ChargebeeContracts1.Subscriptions.Request.RemoveCouponsHeaders.self)
        HTTP.Body.form(ChargebeeContracts1.Subscriptions.Request.RemoveCoupons.self)
    }
}

extension ChargebeeContracts1.Subscriptions.Resume: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/subscriptions"
        \.subscriptionId
        "resume"
        HTTP.Header.record(ChargebeeContracts1.Subscriptions.Request.ResumeHeaders.self)
        HTTP.Body.form(ChargebeeContracts1.Subscriptions.Request.Resume.self)
    }
}

extension ChargebeeContracts1.Subscriptions.CancelForItems: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/subscriptions"
        \.subscriptionId
        "cancel_for_items"
        HTTP.Header.record(ChargebeeContracts1.Subscriptions.Request.CancelForItemsHeaders.self)
        HTTP.Body.form(ChargebeeContracts1.Subscriptions.Request.CancelForItems.self)
    }
}

extension ChargebeeContracts1.Subscriptions.RegenerateInvoice: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/subscriptions"
        \.subscriptionId
        "regenerate_invoice"
        HTTP.Header.record(ChargebeeContracts1.Subscriptions.Request.RegenerateInvoiceHeaders.self)
        HTTP.Body.form(ChargebeeContracts1.Subscriptions.Request.RegenerateInvoice.self)
    }
}

extension ChargebeeContracts1.Subscriptions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/subscriptions"
        HTTP.Query.form(ChargebeeContracts1.Subscriptions.Request.ListQuery.self)
        HTTP.Header.record(ChargebeeContracts1.Subscriptions.Request.ListHeaders.self)
    }
}

extension ChargebeeContracts1.Subscriptions.Move: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/subscriptions"
        \.subscriptionId
        "move"
        HTTP.Header.record(ChargebeeContracts1.Subscriptions.Request.MoveHeaders.self)
        HTTP.Body.form(ChargebeeContracts1.Subscriptions.Request.Move.self)
    }
}

extension ChargebeeContracts1.Subscriptions.RemoveScheduledCancellation: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/subscriptions"
        \.subscriptionId
        "remove_scheduled_cancellation"
        HTTP.Header.record(ChargebeeContracts1.Subscriptions.Request.RemoveScheduledCancellationHeaders.self)
        HTTP.Body.form(ChargebeeContracts1.Subscriptions.Request.RemoveScheduledCancellation.self)
    }
}

extension ChargebeeContracts1.Subscriptions.Reactivate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/subscriptions"
        \.subscriptionId
        "reactivate"
        HTTP.Header.record(ChargebeeContracts1.Subscriptions.Request.ReactivateHeaders.self)
        HTTP.Body.form(ChargebeeContracts1.Subscriptions.Request.Reactivate.self)
    }
}

extension ChargebeeContracts1.Subscriptions.ChargeFutureRenewals: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/subscriptions"
        \.subscriptionId
        "charge_future_renewals"
        HTTP.Header.record(ChargebeeContracts1.Subscriptions.Request.ChargeFutureRenewalsHeaders.self)
        HTTP.Body.form(ChargebeeContracts1.Subscriptions.Request.ChargeFutureRenewals.self)
    }
}

extension ChargebeeContracts1.Subscriptions.AddChargeAtTermEnd: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/subscriptions"
        \.subscriptionId
        "add_charge_at_term_end"
        HTTP.Header.record(ChargebeeContracts1.Subscriptions.Request.AddChargeAtTermEndHeaders.self)
        HTTP.Body.form(ChargebeeContracts1.Subscriptions.Request.AddChargeAtTermEnd.self)
    }
}

extension ChargebeeContracts1.Subscriptions.RemoveScheduledChanges: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/subscriptions"
        \.subscriptionId
        "remove_scheduled_changes"
        HTTP.Header.record(ChargebeeContracts1.Subscriptions.Request.RemoveScheduledChangesHeaders.self)
    }
}

extension ChargebeeContracts1.Subscriptions.ChangeTermEnd: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/subscriptions"
        \.subscriptionId
        "change_term_end"
        HTTP.Header.record(ChargebeeContracts1.Subscriptions.Request.ChangeTermEndHeaders.self)
        HTTP.Body.form(ChargebeeContracts1.Subscriptions.Request.ChangeTermEnd.self)
    }
}

extension ChargebeeContracts1.Subscriptions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/subscriptions"
        \.subscriptionId
        "delete"
        HTTP.Header.record(ChargebeeContracts1.Subscriptions.Request.DeleteHeaders.self)
    }
}

extension ChargebeeContracts1.Subscriptions.ImportUnbilledCharges: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/subscriptions"
        \.subscriptionId
        "import_unbilled_charges"
        HTTP.Header.record(ChargebeeContracts1.Subscriptions.Request.ImportUnbilledChargesHeaders.self)
        HTTP.Body.form(ChargebeeContracts1.Subscriptions.Request.ImportUnbilledCharges.self)
    }
}

extension ChargebeeContracts1.Subscriptions.RemoveScheduledResumption: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/subscriptions"
        \.subscriptionId
        "remove_scheduled_resumption"
        HTTP.Header.record(ChargebeeContracts1.Subscriptions.Request.RemoveScheduledResumptionHeaders.self)
    }
}

extension ChargebeeContracts1.Subscriptions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/subscriptions"
        \.subscriptionId
        HTTP.Header.record(ChargebeeContracts1.Subscriptions.Request.GetHeaders.self)
    }
}

extension ChargebeeContracts1.Subscriptions.ImportContractTerm: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/subscriptions"
        \.subscriptionId
        "import_contract_term"
        HTTP.Header.record(ChargebeeContracts1.Subscriptions.Request.ImportContractTermHeaders.self)
        HTTP.Body.form(ChargebeeContracts1.Subscriptions.Request.ImportContractTerm.self)
    }
}

extension ChargebeeContracts1.Subscriptions.OverrideBillingProfile: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/subscriptions"
        \.subscriptionId
        "override_billing_profile"
        HTTP.Header.record(ChargebeeContracts1.Subscriptions.Request.OverrideBillingProfileHeaders.self)
        HTTP.Body.form(ChargebeeContracts1.Subscriptions.Request.OverrideBillingProfile.self)
    }
}

extension ChargebeeContracts1.Subscriptions.RemoveScheduledPause: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/subscriptions"
        \.subscriptionId
        "remove_scheduled_pause"
        HTTP.Header.record(ChargebeeContracts1.Subscriptions.Request.RemoveScheduledPauseHeaders.self)
    }
}

extension ChargebeeContracts1.Subscriptions.EditAdvanceInvoiceSchedule: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/subscriptions"
        \.subscriptionId
        "edit_advance_invoice_schedule"
        HTTP.Header.record(ChargebeeContracts1.Subscriptions.Request.EditAdvanceInvoiceScheduleHeaders.self)
        HTTP.Body.form(ChargebeeContracts1.Subscriptions.Request.EditAdvanceInvoiceSchedule.self)
    }
}

extension ChargebeeContracts1.Subscriptions.Pause: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/subscriptions"
        \.subscriptionId
        "pause"
        HTTP.Header.record(ChargebeeContracts1.Subscriptions.Request.PauseHeaders.self)
        HTTP.Body.form(ChargebeeContracts1.Subscriptions.Request.Pause.self)
    }
}

extension ChargebeeContracts1.Subscriptions.UpdateScheduledChanges: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/subscriptions"
        \.subscriptionId
        "update_scheduled_changes"
        HTTP.Header.record(ChargebeeContracts1.Subscriptions.Request.UpdateScheduledChangesHeaders.self)
        HTTP.Body.form(ChargebeeContracts1.Subscriptions.Request.UpdateScheduledChanges.self)
    }
}

extension ChargebeeContracts1.Subscriptions.CancelSubscriptionForItemsEstimate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/subscriptions"
        \.subscriptionId
        "cancel_subscription_for_items_estimate"
        HTTP.Header.record(ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimateHeaders.self)
        HTTP.Body.form(ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimate.self)
    }
}

extension ChargebeeContracts1.Subscriptions.ResumeSubscriptionEstimate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/subscriptions"
        \.subscriptionId
        "resume_subscription_estimate"
        HTTP.Header.record(ChargebeeContracts1.Subscriptions.Request.ResumeSubscriptionEstimateHeaders.self)
        HTTP.Body.form(ChargebeeContracts1.Subscriptions.Request.ResumeSubscriptionEstimate.self)
    }
}

extension ChargebeeContracts1.Subscriptions.RegenerateInvoiceEstimate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/subscriptions"
        \.subscriptionId
        "regenerate_invoice_estimate"
        HTTP.Header.record(ChargebeeContracts1.Subscriptions.Request.RegenerateInvoiceEstimateHeaders.self)
        HTTP.Body.form(ChargebeeContracts1.Subscriptions.Request.RegenerateInvoiceEstimate.self)
    }
}

extension ChargebeeContracts1.Subscriptions.ChangeTermEndEstimate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/subscriptions"
        \.subscriptionId
        "change_term_end_estimate"
        HTTP.Header.record(ChargebeeContracts1.Subscriptions.Request.ChangeTermEndEstimateHeaders.self)
        HTTP.Body.form(ChargebeeContracts1.Subscriptions.Request.ChangeTermEndEstimate.self)
    }
}

extension ChargebeeContracts1.Subscriptions.PauseSubscriptionEstimate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/subscriptions"
        \.subscriptionId
        "pause_subscription_estimate"
        HTTP.Header.record(ChargebeeContracts1.Subscriptions.Request.PauseSubscriptionEstimateHeaders.self)
        HTTP.Body.form(ChargebeeContracts1.Subscriptions.Request.PauseSubscriptionEstimate.self)
    }
}

extension ChargebeeContracts1.Subscriptions.AdvanceInvoiceEstimate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/subscriptions"
        \.subscriptionId
        "advance_invoice_estimate"
        HTTP.Header.record(ChargebeeContracts1.Subscriptions.Request.AdvanceInvoiceEstimateHeaders.self)
        HTTP.Body.form(ChargebeeContracts1.Subscriptions.Request.AdvanceInvoiceEstimate.self)
    }
}

extension ChargebeeContracts1.Subscriptions.DeleteUsage: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/subscriptions"
        \.subscriptionId
        "delete_usage"
        HTTP.Header.record(ChargebeeContracts1.Subscriptions.Request.DeleteUsageHeaders.self)
        HTTP.Body.form(ChargebeeContracts1.Subscriptions.Request.DeleteUsage.self)
    }
}

extension ChargebeeContracts1.Subscriptions.CreateRamp: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/subscriptions"
        \.subscriptionId
        "create_ramp"
        HTTP.Header.record(ChargebeeContracts1.Subscriptions.Request.CreateRampHeaders.self)
        HTTP.Body.form(ChargebeeContracts1.Subscriptions.Request.CreateRamp.self)
    }
}

extension ChargebeeContracts1.Subscriptions {
    public enum Request {}
}

extension ChargebeeContracts1.Subscriptions.Request {
    public struct RemoveAdvanceInvoiceScheduleHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts1.Subscriptions.Request {
    @Form(keys: .snake)
    public struct RemoveAdvanceInvoiceSchedule: Hashable, Sendable, Form.Coded {
        public var specificDatesSchedule: ChargebeeContracts1.Subscriptions.Request.RemoveAdvanceInvoiceSchedule.SpecificDatesSchedule?

        public init(specificDatesSchedule: ChargebeeContracts1.Subscriptions.Request.RemoveAdvanceInvoiceSchedule.SpecificDatesSchedule? = nil) {
            self.specificDatesSchedule = specificDatesSchedule
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request {
    public struct UpdateForItemsHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts1.Subscriptions.Request {
    @Form(keys: .snake)
    public struct UpdateForItems: Hashable, Sendable, Form.Coded {
        public var mandatoryItemsToRemove: [String]?
        public var replaceItemsList: Bool?
        public var netTermDays: Int32?
        public var invoiceDate: Int64?
        public var startDate: Int64?
        public var trialEnd: Int64?
        public var billingCycles: Int32?
        public var termsToCharge: Int32?
        public var reactivateFrom: Int64?
        public var billingAlignmentMode: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.BillingAlignmentMode?
        public var autoCollection: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.AutoCollection?
        public var offlinePaymentMethod: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.OfflinePaymentMethod?
        public var poNumber: String?
        public var couponIds: [String]?
        public var replaceCouponList: Bool?
        public var prorate: Bool?
        public var endOfTerm: Bool?
        public var forceTermReset: Bool?
        public var reactivate: Bool?
        public var tokenId: String?
        public var invoiceNotes: String?
        public var metaData: Chargebee.Encoded<JSON>?
        public var invoiceImmediately: Bool?
        public var overrideRelationship: Bool?
        public var changesScheduledAt: Int64?
        public var changeOption: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.ChangeOption?
        public var contractTermBillingCycleOnRenewal: Int32?
        public var freePeriod: Int32?
        public var freePeriodUnit: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.FreePeriodUnit?
        public var createPendingInvoices: Bool?
        public var autoCloseInvoices: Bool?
        public var trialEndAction: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.TrialEndAction?
        public var paymentInitiator: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.PaymentInitiator?
        public var invoiceUsages: Bool?
        public var card: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.Card?
        public var paymentMethod: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.PaymentMethod?
        public var paymentIntent: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.PaymentIntent?
        public var billingAddress: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.BillingAddress?
        public var shippingAddress: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.ShippingAddress?
        public var statementDescriptor: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.StatementDescriptor?
        public var customer: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.Customer?
        public var contractTerm: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.ContractTerm?
        public var billingOverride: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.BillingOverride?
        public var subscriptionItems: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.SubscriptionItems?
        public var discounts: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.Discounts?
        public var itemTiers: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.ItemTiers?
        @Remaining
        public var additional: [String: String]

        @inline(never)
        public init(
            mandatoryItemsToRemove: [String]? = nil,
            replaceItemsList: Bool? = nil,
            netTermDays: Int32? = nil,
            invoiceDate: Int64? = nil,
            startDate: Int64? = nil,
            trialEnd: Int64? = nil,
            billingCycles: Int32? = nil,
            termsToCharge: Int32? = nil,
            reactivateFrom: Int64? = nil,
            billingAlignmentMode: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.BillingAlignmentMode? = nil,
            autoCollection: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.AutoCollection? = nil,
            offlinePaymentMethod: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.OfflinePaymentMethod? = nil,
            poNumber: String? = nil,
            couponIds: [String]? = nil,
            replaceCouponList: Bool? = nil,
            prorate: Bool? = nil,
            endOfTerm: Bool? = nil,
            forceTermReset: Bool? = nil,
            reactivate: Bool? = nil,
            tokenId: String? = nil,
            invoiceNotes: String? = nil,
            metaData: Chargebee.Encoded<JSON>? = nil,
            invoiceImmediately: Bool? = nil,
            overrideRelationship: Bool? = nil,
            changesScheduledAt: Int64? = nil,
            changeOption: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.ChangeOption? = nil,
            contractTermBillingCycleOnRenewal: Int32? = nil,
            freePeriod: Int32? = nil,
            freePeriodUnit: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.FreePeriodUnit? = nil,
            createPendingInvoices: Bool? = nil,
            autoCloseInvoices: Bool? = nil,
            trialEndAction: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.TrialEndAction? = nil,
            paymentInitiator: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.PaymentInitiator? = nil,
            invoiceUsages: Bool? = nil,
            card: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.Card? = nil,
            paymentMethod: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.PaymentMethod? = nil,
            paymentIntent: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.PaymentIntent? = nil,
            billingAddress: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.BillingAddress? = nil,
            shippingAddress: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.ShippingAddress? = nil,
            statementDescriptor: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.StatementDescriptor? = nil,
            customer: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.Customer? = nil,
            contractTerm: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.ContractTerm? = nil,
            billingOverride: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.BillingOverride? = nil,
            subscriptionItems: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.SubscriptionItems? = nil,
            discounts: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.Discounts? = nil,
            itemTiers: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.ItemTiers? = nil,
            additional: [String: String] = [:]
        ) {
            self.mandatoryItemsToRemove = mandatoryItemsToRemove
            self.replaceItemsList = replaceItemsList
            self.netTermDays = netTermDays
            self.invoiceDate = invoiceDate
            self.startDate = startDate
            self.trialEnd = trialEnd
            self.billingCycles = billingCycles
            self.termsToCharge = termsToCharge
            self.reactivateFrom = reactivateFrom
            self.billingAlignmentMode = billingAlignmentMode
            self.autoCollection = autoCollection
            self.offlinePaymentMethod = offlinePaymentMethod
            self.poNumber = poNumber
            self.couponIds = couponIds
            self.replaceCouponList = replaceCouponList
            self.prorate = prorate
            self.endOfTerm = endOfTerm
            self.forceTermReset = forceTermReset
            self.reactivate = reactivate
            self.tokenId = tokenId
            self.invoiceNotes = invoiceNotes
            self.metaData = metaData
            self.invoiceImmediately = invoiceImmediately
            self.overrideRelationship = overrideRelationship
            self.changesScheduledAt = changesScheduledAt
            self.changeOption = changeOption
            self.contractTermBillingCycleOnRenewal = contractTermBillingCycleOnRenewal
            self.freePeriod = freePeriod
            self.freePeriodUnit = freePeriodUnit
            self.createPendingInvoices = createPendingInvoices
            self.autoCloseInvoices = autoCloseInvoices
            self.trialEndAction = trialEndAction
            self.paymentInitiator = paymentInitiator
            self.invoiceUsages = invoiceUsages
            self.card = card
            self.paymentMethod = paymentMethod
            self.paymentIntent = paymentIntent
            self.billingAddress = billingAddress
            self.shippingAddress = shippingAddress
            self.statementDescriptor = statementDescriptor
            self.customer = customer
            self.contractTerm = contractTerm
            self.billingOverride = billingOverride
            self.subscriptionItems = subscriptionItems
            self.discounts = discounts
            self.itemTiers = itemTiers
            self.additional = additional
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request {
    public struct RemoveCouponsHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts1.Subscriptions.Request {
    @Form(keys: .snake)
    public struct RemoveCoupons: Hashable, Sendable, Form.Coded {
        public var couponIds: [String]?

        public init(couponIds: [String]? = nil) {
            self.couponIds = couponIds
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request {
    public struct ResumeHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts1.Subscriptions.Request {
    @Form(keys: .snake)
    public struct Resume: Hashable, Sendable, Form.Coded {
        public var resumeOption: ChargebeeContracts1.Subscriptions.Request.Resume.ResumeOption?
        public var resumeDate: Int64?
        public var chargesHandling: ChargebeeContracts1.Subscriptions.Request.Resume.ChargesHandling?
        public var unpaidInvoicesHandling: ChargebeeContracts1.Subscriptions.Request.Resume.UnpaidInvoicesHandling?
        public var paymentInitiator: ChargebeeContracts1.Subscriptions.Request.Resume.PaymentInitiator?
        public var paymentIntent: ChargebeeContracts1.Subscriptions.Request.Resume.PaymentIntent?

        public init(
            resumeOption: ChargebeeContracts1.Subscriptions.Request.Resume.ResumeOption? = nil,
            resumeDate: Int64? = nil,
            chargesHandling: ChargebeeContracts1.Subscriptions.Request.Resume.ChargesHandling? = nil,
            unpaidInvoicesHandling: ChargebeeContracts1.Subscriptions.Request.Resume.UnpaidInvoicesHandling? = nil,
            paymentInitiator: ChargebeeContracts1.Subscriptions.Request.Resume.PaymentInitiator? = nil,
            paymentIntent: ChargebeeContracts1.Subscriptions.Request.Resume.PaymentIntent? = nil
        ) {
            self.resumeOption = resumeOption
            self.resumeDate = resumeDate
            self.chargesHandling = chargesHandling
            self.unpaidInvoicesHandling = unpaidInvoicesHandling
            self.paymentInitiator = paymentInitiator
            self.paymentIntent = paymentIntent
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request {
    public struct CancelForItemsHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts1.Subscriptions.Request {
    @Form(keys: .snake)
    public struct CancelForItems: Hashable, Sendable, Form.Coded {
        public var cancelOption: ChargebeeContracts1.Subscriptions.Request.CancelForItems.CancelOption?
        public var endOfTerm: Bool?
        public var cancelAt: Int64?
        public var creditOptionForCurrentTermCharges: ChargebeeContracts1.Subscriptions.Request.CancelForItems.CreditOptionForCurrentTermCharges?
        public var unbilledChargesOption: ChargebeeContracts1.Subscriptions.Request.CancelForItems.UnbilledChargesOption?
        public var accountReceivablesHandling: ChargebeeContracts1.Subscriptions.Request.CancelForItems.AccountReceivablesHandling?
        public var refundableCreditsHandling: ChargebeeContracts1.Subscriptions.Request.CancelForItems.RefundableCreditsHandling?
        public var contractTermCancelOption: ChargebeeContracts1.Subscriptions.Request.CancelForItems.ContractTermCancelOption?
        public var invoiceDate: Int64?
        public var includeCancellationDayInBilling: Bool?
        public var cancelReasonCode: String?
        public var decommissioned: Bool?
        public var subscriptionItems: ChargebeeContracts1.Subscriptions.Request.CancelForItems.SubscriptionItems?

        public init(
            cancelOption: ChargebeeContracts1.Subscriptions.Request.CancelForItems.CancelOption? = nil,
            endOfTerm: Bool? = nil,
            cancelAt: Int64? = nil,
            creditOptionForCurrentTermCharges: ChargebeeContracts1.Subscriptions.Request.CancelForItems.CreditOptionForCurrentTermCharges? = nil,
            unbilledChargesOption: ChargebeeContracts1.Subscriptions.Request.CancelForItems.UnbilledChargesOption? = nil,
            accountReceivablesHandling: ChargebeeContracts1.Subscriptions.Request.CancelForItems.AccountReceivablesHandling? = nil,
            refundableCreditsHandling: ChargebeeContracts1.Subscriptions.Request.CancelForItems.RefundableCreditsHandling? = nil,
            contractTermCancelOption: ChargebeeContracts1.Subscriptions.Request.CancelForItems.ContractTermCancelOption? = nil,
            invoiceDate: Int64? = nil,
            includeCancellationDayInBilling: Bool? = nil,
            cancelReasonCode: String? = nil,
            decommissioned: Bool? = nil,
            subscriptionItems: ChargebeeContracts1.Subscriptions.Request.CancelForItems.SubscriptionItems? = nil
        ) {
            self.cancelOption = cancelOption
            self.endOfTerm = endOfTerm
            self.cancelAt = cancelAt
            self.creditOptionForCurrentTermCharges = creditOptionForCurrentTermCharges
            self.unbilledChargesOption = unbilledChargesOption
            self.accountReceivablesHandling = accountReceivablesHandling
            self.refundableCreditsHandling = refundableCreditsHandling
            self.contractTermCancelOption = contractTermCancelOption
            self.invoiceDate = invoiceDate
            self.includeCancellationDayInBilling = includeCancellationDayInBilling
            self.cancelReasonCode = cancelReasonCode
            self.decommissioned = decommissioned
            self.subscriptionItems = subscriptionItems
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request {
    public struct RegenerateInvoiceHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts1.Subscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RegenerateInvoice: Hashable, Sendable, Form.Coded {
        public var dateFrom: Int64?
        public var dateTo: Int64?
        public var prorate: Bool?
        public var invoiceImmediately: Bool?

        public init(dateFrom: Int64? = nil, dateTo: Int64? = nil, prorate: Bool? = nil, invoiceImmediately: Bool? = nil) {
            self.dateFrom = dateFrom
            self.dateTo = dateTo
            self.prorate = prorate
            self.invoiceImmediately = invoiceImmediately
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var offset: String?
        public var includeDeleted: Bool?
        public var id: ChargebeeContracts1.Subscriptions.Request.ListQuery.Id?
        public var customerId: ChargebeeContracts1.Subscriptions.Request.ListQuery.CustomerId?
        public var itemId: ChargebeeContracts1.Subscriptions.Request.ListQuery.ItemId?
        public var itemPriceId: ChargebeeContracts1.Subscriptions.Request.ListQuery.ItemPriceId?
        public var status: ChargebeeContracts1.Subscriptions.Request.ListQuery.Status?
        public var cancelReason: ChargebeeContracts1.Subscriptions.Request.ListQuery.CancelReason?
        public var cancelReasonCode: ChargebeeContracts1.Subscriptions.Request.ListQuery.CancelReasonCode?
        public var remainingBillingCycles: ChargebeeContracts1.Subscriptions.Request.ListQuery.RemainingBillingCycles?
        public var createdAt: ChargebeeContracts1.Subscriptions.Request.ListQuery.CreatedAt?
        public var activatedAt: ChargebeeContracts1.Subscriptions.Request.ListQuery.ActivatedAt?
        public var nextBillingAt: ChargebeeContracts1.Subscriptions.Request.ListQuery.NextBillingAt?
        public var cancelledAt: ChargebeeContracts1.Subscriptions.Request.ListQuery.CancelledAt?
        public var hasScheduledChanges: ChargebeeContracts1.Subscriptions.Request.ListQuery.HasScheduledChanges?
        public var updatedAt: ChargebeeContracts1.Subscriptions.Request.ListQuery.UpdatedAt?
        public var offlinePaymentMethod: ChargebeeContracts1.Subscriptions.Request.ListQuery.OfflinePaymentMethod?
        public var autoCloseInvoices: ChargebeeContracts1.Subscriptions.Request.ListQuery.AutoCloseInvoices?
        public var overrideRelationship: ChargebeeContracts1.Subscriptions.Request.ListQuery.OverrideRelationship?
        public var sortBy: ChargebeeContracts1.Subscriptions.Request.ListQuery.SortBy?
        public var businessEntityId: ChargebeeContracts1.Subscriptions.Request.ListQuery.BusinessEntityId?
        public var channel: ChargebeeContracts1.Subscriptions.Request.ListQuery.Channel?
        public var decommissioned: ChargebeeContracts1.Subscriptions.Request.ListQuery.Decommissioned?

        @inline(never)
        public init(
            limit: Int32? = nil,
            offset: String? = nil,
            includeDeleted: Bool? = nil,
            id: ChargebeeContracts1.Subscriptions.Request.ListQuery.Id? = nil,
            customerId: ChargebeeContracts1.Subscriptions.Request.ListQuery.CustomerId? = nil,
            itemId: ChargebeeContracts1.Subscriptions.Request.ListQuery.ItemId? = nil,
            itemPriceId: ChargebeeContracts1.Subscriptions.Request.ListQuery.ItemPriceId? = nil,
            status: ChargebeeContracts1.Subscriptions.Request.ListQuery.Status? = nil,
            cancelReason: ChargebeeContracts1.Subscriptions.Request.ListQuery.CancelReason? = nil,
            cancelReasonCode: ChargebeeContracts1.Subscriptions.Request.ListQuery.CancelReasonCode? = nil,
            remainingBillingCycles: ChargebeeContracts1.Subscriptions.Request.ListQuery.RemainingBillingCycles? = nil,
            createdAt: ChargebeeContracts1.Subscriptions.Request.ListQuery.CreatedAt? = nil,
            activatedAt: ChargebeeContracts1.Subscriptions.Request.ListQuery.ActivatedAt? = nil,
            nextBillingAt: ChargebeeContracts1.Subscriptions.Request.ListQuery.NextBillingAt? = nil,
            cancelledAt: ChargebeeContracts1.Subscriptions.Request.ListQuery.CancelledAt? = nil,
            hasScheduledChanges: ChargebeeContracts1.Subscriptions.Request.ListQuery.HasScheduledChanges? = nil,
            updatedAt: ChargebeeContracts1.Subscriptions.Request.ListQuery.UpdatedAt? = nil,
            offlinePaymentMethod: ChargebeeContracts1.Subscriptions.Request.ListQuery.OfflinePaymentMethod? = nil,
            autoCloseInvoices: ChargebeeContracts1.Subscriptions.Request.ListQuery.AutoCloseInvoices? = nil,
            overrideRelationship: ChargebeeContracts1.Subscriptions.Request.ListQuery.OverrideRelationship? = nil,
            sortBy: ChargebeeContracts1.Subscriptions.Request.ListQuery.SortBy? = nil,
            businessEntityId: ChargebeeContracts1.Subscriptions.Request.ListQuery.BusinessEntityId? = nil,
            channel: ChargebeeContracts1.Subscriptions.Request.ListQuery.Channel? = nil,
            decommissioned: ChargebeeContracts1.Subscriptions.Request.ListQuery.Decommissioned? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.includeDeleted = includeDeleted
            self.id = id
            self.customerId = customerId
            self.itemId = itemId
            self.itemPriceId = itemPriceId
            self.status = status
            self.cancelReason = cancelReason
            self.cancelReasonCode = cancelReasonCode
            self.remainingBillingCycles = remainingBillingCycles
            self.createdAt = createdAt
            self.activatedAt = activatedAt
            self.nextBillingAt = nextBillingAt
            self.cancelledAt = cancelledAt
            self.hasScheduledChanges = hasScheduledChanges
            self.updatedAt = updatedAt
            self.offlinePaymentMethod = offlinePaymentMethod
            self.autoCloseInvoices = autoCloseInvoices
            self.overrideRelationship = overrideRelationship
            self.sortBy = sortBy
            self.businessEntityId = businessEntityId
            self.channel = channel
            self.decommissioned = decommissioned
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request {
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

extension ChargebeeContracts1.Subscriptions.Request {
    public struct MoveHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts1.Subscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Move: Hashable, Sendable, Form.Coded {
        public var toCustomerId: String
        public var copyPaymentSource: Bool?

        public init(toCustomerId: String, copyPaymentSource: Bool? = nil) {
            self.toCustomerId = toCustomerId
            self.copyPaymentSource = copyPaymentSource
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request {
    public struct RemoveScheduledCancellationHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts1.Subscriptions.Request {
    @Form(keys: .snake)
    public struct RemoveScheduledCancellation: Hashable, Sendable, Form.Coded {
        public var billingCycles: Int32?
        public var contractTermBillingCycleOnRenewal: Int32?
        public var contractTerm: ChargebeeContracts1.Subscriptions.Request.RemoveScheduledCancellation.ContractTerm?

        public init(
            billingCycles: Int32? = nil,
            contractTermBillingCycleOnRenewal: Int32? = nil,
            contractTerm: ChargebeeContracts1.Subscriptions.Request.RemoveScheduledCancellation.ContractTerm? = nil
        ) {
            self.billingCycles = billingCycles
            self.contractTermBillingCycleOnRenewal = contractTermBillingCycleOnRenewal
            self.contractTerm = contractTerm
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request {
    public struct ReactivateHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts1.Subscriptions.Request {
    @Form(keys: .snake)
    public struct Reactivate: Hashable, Sendable, Form.Coded {
        public var trialEnd: Int64?
        public var billingCycles: Int32?
        public var reactivateFrom: Int64?
        public var invoiceImmediately: Bool?
        public var billingAlignmentMode: ChargebeeContracts1.Subscriptions.Request.Reactivate.BillingAlignmentMode?
        public var termsToCharge: Int32?
        public var invoiceDate: Int64?
        public var contractTermBillingCycleOnRenewal: Int32?
        public var paymentInitiator: ChargebeeContracts1.Subscriptions.Request.Reactivate.PaymentInitiator?
        public var contractTerm: ChargebeeContracts1.Subscriptions.Request.Reactivate.ContractTerm?
        public var statementDescriptor: ChargebeeContracts1.Subscriptions.Request.Reactivate.StatementDescriptor?
        public var paymentIntent: ChargebeeContracts1.Subscriptions.Request.Reactivate.PaymentIntent?

        public init(
            trialEnd: Int64? = nil,
            billingCycles: Int32? = nil,
            reactivateFrom: Int64? = nil,
            invoiceImmediately: Bool? = nil,
            billingAlignmentMode: ChargebeeContracts1.Subscriptions.Request.Reactivate.BillingAlignmentMode? = nil,
            termsToCharge: Int32? = nil,
            invoiceDate: Int64? = nil,
            contractTermBillingCycleOnRenewal: Int32? = nil,
            paymentInitiator: ChargebeeContracts1.Subscriptions.Request.Reactivate.PaymentInitiator? = nil,
            contractTerm: ChargebeeContracts1.Subscriptions.Request.Reactivate.ContractTerm? = nil,
            statementDescriptor: ChargebeeContracts1.Subscriptions.Request.Reactivate.StatementDescriptor? = nil,
            paymentIntent: ChargebeeContracts1.Subscriptions.Request.Reactivate.PaymentIntent? = nil
        ) {
            self.trialEnd = trialEnd
            self.billingCycles = billingCycles
            self.reactivateFrom = reactivateFrom
            self.invoiceImmediately = invoiceImmediately
            self.billingAlignmentMode = billingAlignmentMode
            self.termsToCharge = termsToCharge
            self.invoiceDate = invoiceDate
            self.contractTermBillingCycleOnRenewal = contractTermBillingCycleOnRenewal
            self.paymentInitiator = paymentInitiator
            self.contractTerm = contractTerm
            self.statementDescriptor = statementDescriptor
            self.paymentIntent = paymentIntent
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request {
    public struct ChargeFutureRenewalsHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts1.Subscriptions.Request {
    @Form(keys: .snake)
    public struct ChargeFutureRenewals: Hashable, Sendable, Form.Coded {
        public var termsToCharge: Int32?
        public var invoiceImmediately: Bool?
        public var scheduleType: ChargebeeContracts1.Subscriptions.Request.ChargeFutureRenewals.ScheduleType?
        public var fixedIntervalSchedule: ChargebeeContracts1.Subscriptions.Request.ChargeFutureRenewals.FixedIntervalSchedule?
        public var specificDatesSchedule: ChargebeeContracts1.Subscriptions.Request.ChargeFutureRenewals.SpecificDatesSchedule?

        public init(
            termsToCharge: Int32? = nil,
            invoiceImmediately: Bool? = nil,
            scheduleType: ChargebeeContracts1.Subscriptions.Request.ChargeFutureRenewals.ScheduleType? = nil,
            fixedIntervalSchedule: ChargebeeContracts1.Subscriptions.Request.ChargeFutureRenewals.FixedIntervalSchedule? = nil,
            specificDatesSchedule: ChargebeeContracts1.Subscriptions.Request.ChargeFutureRenewals.SpecificDatesSchedule? = nil
        ) {
            self.termsToCharge = termsToCharge
            self.invoiceImmediately = invoiceImmediately
            self.scheduleType = scheduleType
            self.fixedIntervalSchedule = fixedIntervalSchedule
            self.specificDatesSchedule = specificDatesSchedule
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request {
    public struct AddChargeAtTermEndHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts1.Subscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AddChargeAtTermEnd: Hashable, Sendable, Form.Coded {
        public var description: String
        public var amount: Int64?
        public var amountInDecimal: String?
        public var avalaraSaleType: ChargebeeContracts1.Subscriptions.Request.AddChargeAtTermEnd.AvalaraSaleType?
        public var avalaraTransactionType: Int32?
        public var avalaraServiceType: Int32?
        public var dateFrom: Int64?
        public var dateTo: Int64?

        public init(
            description: String,
            amount: Int64? = nil,
            amountInDecimal: String? = nil,
            avalaraSaleType: ChargebeeContracts1.Subscriptions.Request.AddChargeAtTermEnd.AvalaraSaleType? = nil,
            avalaraTransactionType: Int32? = nil,
            avalaraServiceType: Int32? = nil,
            dateFrom: Int64? = nil,
            dateTo: Int64? = nil
        ) {
            self.description = description
            self.amount = amount
            self.amountInDecimal = amountInDecimal
            self.avalaraSaleType = avalaraSaleType
            self.avalaraTransactionType = avalaraTransactionType
            self.avalaraServiceType = avalaraServiceType
            self.dateFrom = dateFrom
            self.dateTo = dateTo
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request {
    public struct RemoveScheduledChangesHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts1.Subscriptions.Request {
    public struct ChangeTermEndHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts1.Subscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ChangeTermEnd: Hashable, Sendable, Form.Coded {
        public var termEndsAt: Int64
        public var prorate: Bool?
        public var invoiceImmediately: Bool?

        public init(termEndsAt: Int64, prorate: Bool? = nil, invoiceImmediately: Bool? = nil) {
            self.termEndsAt = termEndsAt
            self.prorate = prorate
            self.invoiceImmediately = invoiceImmediately
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request {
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

extension ChargebeeContracts1.Subscriptions.Request {
    public struct ImportUnbilledChargesHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts1.Subscriptions.Request {
    @Form(keys: .snake)
    public struct ImportUnbilledCharges: Hashable, Sendable, Form.Coded {
        public var unbilledCharges: ChargebeeContracts1.Subscriptions.Request.ImportUnbilledCharges.UnbilledCharges?
        public var discounts: ChargebeeContracts1.Subscriptions.Request.ImportUnbilledCharges.Discounts?
        public var tiers: ChargebeeContracts1.Subscriptions.Request.ImportUnbilledCharges.Tiers?

        public init(
            unbilledCharges: ChargebeeContracts1.Subscriptions.Request.ImportUnbilledCharges.UnbilledCharges? = nil,
            discounts: ChargebeeContracts1.Subscriptions.Request.ImportUnbilledCharges.Discounts? = nil,
            tiers: ChargebeeContracts1.Subscriptions.Request.ImportUnbilledCharges.Tiers? = nil
        ) {
            self.unbilledCharges = unbilledCharges
            self.discounts = discounts
            self.tiers = tiers
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request {
    public struct RemoveScheduledResumptionHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts1.Subscriptions.Request {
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

extension ChargebeeContracts1.Subscriptions.Request {
    public struct ImportContractTermHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts1.Subscriptions.Request {
    @Form(keys: .snake)
    public struct ImportContractTerm: Hashable, Sendable, Form.Coded {
        public var contractTermBillingCycleOnRenewal: Int32?
        public var contractTerm: ChargebeeContracts1.Subscriptions.Request.ImportContractTerm.ContractTerm?

        public init(contractTermBillingCycleOnRenewal: Int32? = nil, contractTerm: ChargebeeContracts1.Subscriptions.Request.ImportContractTerm.ContractTerm? = nil) {
            self.contractTermBillingCycleOnRenewal = contractTermBillingCycleOnRenewal
            self.contractTerm = contractTerm
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request {
    public struct OverrideBillingProfileHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts1.Subscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct OverrideBillingProfile: Hashable, Sendable, Form.Coded {
        public var paymentSourceId: String?
        public var autoCollection: ChargebeeContracts1.Subscriptions.Request.OverrideBillingProfile.AutoCollection?

        public init(paymentSourceId: String? = nil, autoCollection: ChargebeeContracts1.Subscriptions.Request.OverrideBillingProfile.AutoCollection? = nil) {
            self.paymentSourceId = paymentSourceId
            self.autoCollection = autoCollection
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request {
    public struct RemoveScheduledPauseHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts1.Subscriptions.Request {
    public struct EditAdvanceInvoiceScheduleHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts1.Subscriptions.Request {
    @Form(keys: .snake)
    public struct EditAdvanceInvoiceSchedule: Hashable, Sendable, Form.Coded {
        public var termsToCharge: Int32?
        public var scheduleType: ChargebeeContracts1.Subscriptions.Request.EditAdvanceInvoiceSchedule.ScheduleType?
        public var fixedIntervalSchedule: ChargebeeContracts1.Subscriptions.Request.EditAdvanceInvoiceSchedule.FixedIntervalSchedule?
        public var specificDatesSchedule: ChargebeeContracts1.Subscriptions.Request.EditAdvanceInvoiceSchedule.SpecificDatesSchedule?

        public init(
            termsToCharge: Int32? = nil,
            scheduleType: ChargebeeContracts1.Subscriptions.Request.EditAdvanceInvoiceSchedule.ScheduleType? = nil,
            fixedIntervalSchedule: ChargebeeContracts1.Subscriptions.Request.EditAdvanceInvoiceSchedule.FixedIntervalSchedule? = nil,
            specificDatesSchedule: ChargebeeContracts1.Subscriptions.Request.EditAdvanceInvoiceSchedule.SpecificDatesSchedule? = nil
        ) {
            self.termsToCharge = termsToCharge
            self.scheduleType = scheduleType
            self.fixedIntervalSchedule = fixedIntervalSchedule
            self.specificDatesSchedule = specificDatesSchedule
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request {
    public struct PauseHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts1.Subscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Pause: Hashable, Sendable, Form.Coded {
        public var pauseOption: ChargebeeContracts1.Subscriptions.Request.Pause.PauseOption?
        public var pauseDate: Int64?
        public var unbilledChargesHandling: ChargebeeContracts1.Subscriptions.Request.Pause.UnbilledChargesHandling?
        public var invoiceDunningHandling: ChargebeeContracts1.Subscriptions.Request.Pause.InvoiceDunningHandling?
        public var skipBillingCycles: Int32?
        public var resumeDate: Int64?

        public init(
            pauseOption: ChargebeeContracts1.Subscriptions.Request.Pause.PauseOption? = nil,
            pauseDate: Int64? = nil,
            unbilledChargesHandling: ChargebeeContracts1.Subscriptions.Request.Pause.UnbilledChargesHandling? = nil,
            invoiceDunningHandling: ChargebeeContracts1.Subscriptions.Request.Pause.InvoiceDunningHandling? = nil,
            skipBillingCycles: Int32? = nil,
            resumeDate: Int64? = nil
        ) {
            self.pauseOption = pauseOption
            self.pauseDate = pauseDate
            self.unbilledChargesHandling = unbilledChargesHandling
            self.invoiceDunningHandling = invoiceDunningHandling
            self.skipBillingCycles = skipBillingCycles
            self.resumeDate = resumeDate
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request {
    public struct UpdateScheduledChangesHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts1.Subscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateScheduledChanges: Hashable, Sendable, Form.Coded {
        public var cancelReasonCode: String?
        public var actionType: ChargebeeContracts1.Subscriptions.Request.UpdateScheduledChanges.ActionType?

        public init(cancelReasonCode: String? = nil, actionType: ChargebeeContracts1.Subscriptions.Request.UpdateScheduledChanges.ActionType? = nil) {
            self.cancelReasonCode = cancelReasonCode
            self.actionType = actionType
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request {
    public struct CancelSubscriptionForItemsEstimateHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts1.Subscriptions.Request {
    @Form(keys: .snake)
    public struct CancelSubscriptionForItemsEstimate: Hashable, Sendable, Form.Coded {
        public var cancelOption: ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimate.CancelOption?
        public var endOfTerm: Bool?
        public var cancelAt: Int64?
        public var creditOptionForCurrentTermCharges: ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimate.CreditOptionForCurrentTermCharges?
        public var unbilledChargesOption: ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimate.UnbilledChargesOption?
        public var accountReceivablesHandling: ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimate.AccountReceivablesHandling?
        public var refundableCreditsHandling: ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimate.RefundableCreditsHandling?
        public var contractTermCancelOption: ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimate.ContractTermCancelOption?
        public var invoiceDate: Int64?
        public var includeCancellationDayInBilling: Bool?
        public var cancelReasonCode: String?
        public var subscriptionItems: ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimate.SubscriptionItems?

        public init(
            cancelOption: ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimate.CancelOption? = nil,
            endOfTerm: Bool? = nil,
            cancelAt: Int64? = nil,
            creditOptionForCurrentTermCharges: ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimate.CreditOptionForCurrentTermCharges? = nil,
            unbilledChargesOption: ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimate.UnbilledChargesOption? = nil,
            accountReceivablesHandling: ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimate.AccountReceivablesHandling? = nil,
            refundableCreditsHandling: ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimate.RefundableCreditsHandling? = nil,
            contractTermCancelOption: ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimate.ContractTermCancelOption? = nil,
            invoiceDate: Int64? = nil,
            includeCancellationDayInBilling: Bool? = nil,
            cancelReasonCode: String? = nil,
            subscriptionItems: ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimate.SubscriptionItems? = nil
        ) {
            self.cancelOption = cancelOption
            self.endOfTerm = endOfTerm
            self.cancelAt = cancelAt
            self.creditOptionForCurrentTermCharges = creditOptionForCurrentTermCharges
            self.unbilledChargesOption = unbilledChargesOption
            self.accountReceivablesHandling = accountReceivablesHandling
            self.refundableCreditsHandling = refundableCreditsHandling
            self.contractTermCancelOption = contractTermCancelOption
            self.invoiceDate = invoiceDate
            self.includeCancellationDayInBilling = includeCancellationDayInBilling
            self.cancelReasonCode = cancelReasonCode
            self.subscriptionItems = subscriptionItems
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request {
    public struct ResumeSubscriptionEstimateHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts1.Subscriptions.Request {
    @Form(keys: .snake)
    public struct ResumeSubscriptionEstimate: Hashable, Sendable, Form.Coded {
        public var resumeOption: ChargebeeContracts1.Subscriptions.Request.ResumeSubscriptionEstimate.ResumeOption?
        public var chargesHandling: ChargebeeContracts1.Subscriptions.Request.ResumeSubscriptionEstimate.ChargesHandling?
        public var subscription: ChargebeeContracts1.Subscriptions.Request.ResumeSubscriptionEstimate.Subscription?

        public init(
            resumeOption: ChargebeeContracts1.Subscriptions.Request.ResumeSubscriptionEstimate.ResumeOption? = nil,
            chargesHandling: ChargebeeContracts1.Subscriptions.Request.ResumeSubscriptionEstimate.ChargesHandling? = nil,
            subscription: ChargebeeContracts1.Subscriptions.Request.ResumeSubscriptionEstimate.Subscription? = nil
        ) {
            self.resumeOption = resumeOption
            self.chargesHandling = chargesHandling
            self.subscription = subscription
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request {
    public struct RegenerateInvoiceEstimateHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts1.Subscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RegenerateInvoiceEstimate: Hashable, Sendable, Form.Coded {
        public var dateFrom: Int64?
        public var dateTo: Int64?
        public var prorate: Bool?
        public var invoiceImmediately: Bool?

        public init(dateFrom: Int64? = nil, dateTo: Int64? = nil, prorate: Bool? = nil, invoiceImmediately: Bool? = nil) {
            self.dateFrom = dateFrom
            self.dateTo = dateTo
            self.prorate = prorate
            self.invoiceImmediately = invoiceImmediately
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request {
    public struct ChangeTermEndEstimateHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts1.Subscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ChangeTermEndEstimate: Hashable, Sendable, Form.Coded {
        public var termEndsAt: Int64
        public var prorate: Bool?
        public var invoiceImmediately: Bool?

        public init(termEndsAt: Int64, prorate: Bool? = nil, invoiceImmediately: Bool? = nil) {
            self.termEndsAt = termEndsAt
            self.prorate = prorate
            self.invoiceImmediately = invoiceImmediately
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request {
    public struct PauseSubscriptionEstimateHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts1.Subscriptions.Request {
    @Form(keys: .snake)
    public struct PauseSubscriptionEstimate: Hashable, Sendable, Form.Coded {
        public var pauseOption: ChargebeeContracts1.Subscriptions.Request.PauseSubscriptionEstimate.PauseOption?
        public var unbilledChargesHandling: ChargebeeContracts1.Subscriptions.Request.PauseSubscriptionEstimate.UnbilledChargesHandling?
        public var subscription: ChargebeeContracts1.Subscriptions.Request.PauseSubscriptionEstimate.Subscription?

        public init(
            pauseOption: ChargebeeContracts1.Subscriptions.Request.PauseSubscriptionEstimate.PauseOption? = nil,
            unbilledChargesHandling: ChargebeeContracts1.Subscriptions.Request.PauseSubscriptionEstimate.UnbilledChargesHandling? = nil,
            subscription: ChargebeeContracts1.Subscriptions.Request.PauseSubscriptionEstimate.Subscription? = nil
        ) {
            self.pauseOption = pauseOption
            self.unbilledChargesHandling = unbilledChargesHandling
            self.subscription = subscription
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request {
    public struct AdvanceInvoiceEstimateHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts1.Subscriptions.Request {
    @Form(keys: .snake)
    public struct AdvanceInvoiceEstimate: Hashable, Sendable, Form.Coded {
        public var termsToCharge: Int32?
        public var invoiceImmediately: Bool?
        public var scheduleType: ChargebeeContracts1.Subscriptions.Request.AdvanceInvoiceEstimate.ScheduleType?
        public var fixedIntervalSchedule: ChargebeeContracts1.Subscriptions.Request.AdvanceInvoiceEstimate.FixedIntervalSchedule?
        public var specificDatesSchedule: ChargebeeContracts1.Subscriptions.Request.AdvanceInvoiceEstimate.SpecificDatesSchedule?

        public init(
            termsToCharge: Int32? = nil,
            invoiceImmediately: Bool? = nil,
            scheduleType: ChargebeeContracts1.Subscriptions.Request.AdvanceInvoiceEstimate.ScheduleType? = nil,
            fixedIntervalSchedule: ChargebeeContracts1.Subscriptions.Request.AdvanceInvoiceEstimate.FixedIntervalSchedule? = nil,
            specificDatesSchedule: ChargebeeContracts1.Subscriptions.Request.AdvanceInvoiceEstimate.SpecificDatesSchedule? = nil
        ) {
            self.termsToCharge = termsToCharge
            self.invoiceImmediately = invoiceImmediately
            self.scheduleType = scheduleType
            self.fixedIntervalSchedule = fixedIntervalSchedule
            self.specificDatesSchedule = specificDatesSchedule
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request {
    public struct DeleteUsageHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts1.Subscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteUsage: Hashable, Sendable, Form.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request {
    public struct CreateRampHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts1.Subscriptions.Request {
    @Form(keys: .snake)
    public struct CreateRamp: Hashable, Sendable, Form.Coded {
        public var effectiveFrom: Int64
        public var description: String?
        public var couponsToRemove: [String]?
        public var discountsToRemove: [String]?
        public var itemsToRemove: [String]?
        public var billingConfiguration: ChargebeeContracts1.Subscriptions.Request.CreateRamp.BillingConfiguration?
        public var contractTerm: ChargebeeContracts1.Subscriptions.Request.CreateRamp.ContractTerm?
        public var itemsToAdd: ChargebeeContracts1.Subscriptions.Request.CreateRamp.ItemsToAdd?
        public var itemsToUpdate: ChargebeeContracts1.Subscriptions.Request.CreateRamp.ItemsToUpdate?
        public var itemTiers: ChargebeeContracts1.Subscriptions.Request.CreateRamp.ItemTiers?
        public var couponsToAdd: ChargebeeContracts1.Subscriptions.Request.CreateRamp.CouponsToAdd?
        public var discountsToAdd: ChargebeeContracts1.Subscriptions.Request.CreateRamp.DiscountsToAdd?

        public init(
            effectiveFrom: Int64,
            description: String? = nil,
            couponsToRemove: [String]? = nil,
            discountsToRemove: [String]? = nil,
            itemsToRemove: [String]? = nil,
            billingConfiguration: ChargebeeContracts1.Subscriptions.Request.CreateRamp.BillingConfiguration? = nil,
            contractTerm: ChargebeeContracts1.Subscriptions.Request.CreateRamp.ContractTerm? = nil,
            itemsToAdd: ChargebeeContracts1.Subscriptions.Request.CreateRamp.ItemsToAdd? = nil,
            itemsToUpdate: ChargebeeContracts1.Subscriptions.Request.CreateRamp.ItemsToUpdate? = nil,
            itemTiers: ChargebeeContracts1.Subscriptions.Request.CreateRamp.ItemTiers? = nil,
            couponsToAdd: ChargebeeContracts1.Subscriptions.Request.CreateRamp.CouponsToAdd? = nil,
            discountsToAdd: ChargebeeContracts1.Subscriptions.Request.CreateRamp.DiscountsToAdd? = nil
        ) {
            self.effectiveFrom = effectiveFrom
            self.description = description
            self.couponsToRemove = couponsToRemove
            self.discountsToRemove = discountsToRemove
            self.itemsToRemove = itemsToRemove
            self.billingConfiguration = billingConfiguration
            self.contractTerm = contractTerm
            self.itemsToAdd = itemsToAdd
            self.itemsToUpdate = itemsToUpdate
            self.itemTiers = itemTiers
            self.couponsToAdd = couponsToAdd
            self.discountsToAdd = discountsToAdd
        }
    }
}

extension ChargebeeContracts1.Subscriptions {
    public enum Reply {}
}

extension ChargebeeContracts1.Subscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveAdvanceInvoiceSchedule: Hashable, Sendable, JSON.Coded {
        public var subscription: Chargebee.Subscription
        public var advanceInvoiceSchedules: [Chargebee.AdvanceInvoiceSchedule]?

        @inline(never)
        public init(subscription: Chargebee.Subscription, advanceInvoiceSchedules: [Chargebee.AdvanceInvoiceSchedule]? = nil) {
            self.subscription = subscription
            self.advanceInvoiceSchedules = advanceInvoiceSchedules
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateForItems: Hashable, Sendable, JSON.Coded {
        public var subscription: Chargebee.Subscription
        public var customer: Chargebee.Customer
        public var card: Chargebee.Card?
        public var invoice: Chargebee.Invoice?
        public var unbilledCharges: [Chargebee.UnbilledCharge]?
        public var creditNotes: [Chargebee.CreditNote]?

        @inline(never)
        public init(
            subscription: Chargebee.Subscription,
            customer: Chargebee.Customer,
            card: Chargebee.Card? = nil,
            invoice: Chargebee.Invoice? = nil,
            unbilledCharges: [Chargebee.UnbilledCharge]? = nil,
            creditNotes: [Chargebee.CreditNote]? = nil
        ) {
            self.subscription = subscription
            self.customer = customer
            self.card = card
            self.invoice = invoice
            self.unbilledCharges = unbilledCharges
            self.creditNotes = creditNotes
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveCoupons: Hashable, Sendable, JSON.Coded {
        public var subscription: Chargebee.Subscription
        public var customer: Chargebee.Customer
        public var card: Chargebee.Card?

        @inline(never)
        public init(subscription: Chargebee.Subscription, customer: Chargebee.Customer, card: Chargebee.Card? = nil) {
            self.subscription = subscription
            self.customer = customer
            self.card = card
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resume: Hashable, Sendable, JSON.Coded {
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

extension ChargebeeContracts1.Subscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelForItems: Hashable, Sendable, JSON.Coded {
        public var subscription: Chargebee.Subscription
        public var customer: Chargebee.Customer
        public var card: Chargebee.Card?
        public var invoice: Chargebee.Invoice?
        public var unbilledCharges: [Chargebee.UnbilledCharge]?
        public var creditNotes: [Chargebee.CreditNote]?

        @inline(never)
        public init(
            subscription: Chargebee.Subscription,
            customer: Chargebee.Customer,
            card: Chargebee.Card? = nil,
            invoice: Chargebee.Invoice? = nil,
            unbilledCharges: [Chargebee.UnbilledCharge]? = nil,
            creditNotes: [Chargebee.CreditNote]? = nil
        ) {
            self.subscription = subscription
            self.customer = customer
            self.card = card
            self.invoice = invoice
            self.unbilledCharges = unbilledCharges
            self.creditNotes = creditNotes
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegenerateInvoice: Hashable, Sendable, JSON.Coded {
        public var invoice: Chargebee.Invoice?
        public var unbilledCharges: [Chargebee.UnbilledCharge]?

        @inline(never)
        public init(invoice: Chargebee.Invoice? = nil, unbilledCharges: [Chargebee.UnbilledCharge]? = nil) {
            self.invoice = invoice
            self.unbilledCharges = unbilledCharges
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts1.Subscriptions.Reply.List.ListValue]
        public var nextOffset: String?

        public init(list: [ChargebeeContracts1.Subscriptions.Reply.List.ListValue], nextOffset: String? = nil) {
            self.list = list
            self.nextOffset = nextOffset
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Move: Hashable, Sendable, JSON.Coded {
        public var subscription: Chargebee.Subscription

        @inline(never)
        public init(subscription: Chargebee.Subscription) {
            self.subscription = subscription
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveScheduledCancellation: Hashable, Sendable, JSON.Coded {
        public var subscription: Chargebee.Subscription
        public var customer: Chargebee.Customer
        public var card: Chargebee.Card?

        @inline(never)
        public init(subscription: Chargebee.Subscription, customer: Chargebee.Customer, card: Chargebee.Card? = nil) {
            self.subscription = subscription
            self.customer = customer
            self.card = card
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reactivate: Hashable, Sendable, JSON.Coded {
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

extension ChargebeeContracts1.Subscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChargeFutureRenewals: Hashable, Sendable, JSON.Coded {
        public var subscription: Chargebee.Subscription
        public var customer: Chargebee.Customer
        public var card: Chargebee.Card?
        public var invoice: Chargebee.Invoice?
        public var advanceInvoiceSchedules: [Chargebee.AdvanceInvoiceSchedule]?

        @inline(never)
        public init(
            subscription: Chargebee.Subscription,
            customer: Chargebee.Customer,
            card: Chargebee.Card? = nil,
            invoice: Chargebee.Invoice? = nil,
            advanceInvoiceSchedules: [Chargebee.AdvanceInvoiceSchedule]? = nil
        ) {
            self.subscription = subscription
            self.customer = customer
            self.card = card
            self.invoice = invoice
            self.advanceInvoiceSchedules = advanceInvoiceSchedules
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddChargeAtTermEnd: Hashable, Sendable, JSON.Coded {
        public var estimate: Chargebee.Estimate

        @inline(never)
        public init(estimate: Chargebee.Estimate) {
            self.estimate = estimate
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveScheduledChanges: Hashable, Sendable, JSON.Coded {
        public var subscription: Chargebee.Subscription
        public var customer: Chargebee.Customer
        public var card: Chargebee.Card?
        public var creditNotes: [Chargebee.CreditNote]?

        @inline(never)
        public init(subscription: Chargebee.Subscription, customer: Chargebee.Customer, card: Chargebee.Card? = nil, creditNotes: [Chargebee.CreditNote]? = nil) {
            self.subscription = subscription
            self.customer = customer
            self.card = card
            self.creditNotes = creditNotes
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChangeTermEnd: Hashable, Sendable, JSON.Coded {
        public var subscription: Chargebee.Subscription
        public var customer: Chargebee.Customer
        public var card: Chargebee.Card?
        public var invoice: Chargebee.Invoice?
        public var unbilledCharges: [Chargebee.UnbilledCharge]?
        public var creditNotes: [Chargebee.CreditNote]?

        @inline(never)
        public init(
            subscription: Chargebee.Subscription,
            customer: Chargebee.Customer,
            card: Chargebee.Card? = nil,
            invoice: Chargebee.Invoice? = nil,
            unbilledCharges: [Chargebee.UnbilledCharge]? = nil,
            creditNotes: [Chargebee.CreditNote]? = nil
        ) {
            self.subscription = subscription
            self.customer = customer
            self.card = card
            self.invoice = invoice
            self.unbilledCharges = unbilledCharges
            self.creditNotes = creditNotes
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var subscription: Chargebee.Subscription
        public var customer: Chargebee.Customer
        public var card: Chargebee.Card?

        @inline(never)
        public init(subscription: Chargebee.Subscription, customer: Chargebee.Customer, card: Chargebee.Card? = nil) {
            self.subscription = subscription
            self.customer = customer
            self.card = card
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportUnbilledCharges: Hashable, Sendable, JSON.Coded {
        public var unbilledCharges: [Chargebee.UnbilledCharge]

        public init(unbilledCharges: [Chargebee.UnbilledCharge]) {
            self.unbilledCharges = unbilledCharges
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveScheduledResumption: Hashable, Sendable, JSON.Coded {
        public var subscription: Chargebee.Subscription
        public var customer: Chargebee.Customer
        public var card: Chargebee.Card?

        @inline(never)
        public init(subscription: Chargebee.Subscription, customer: Chargebee.Customer, card: Chargebee.Card? = nil) {
            self.subscription = subscription
            self.customer = customer
            self.card = card
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var subscription: Chargebee.Subscription
        public var customer: Chargebee.Customer
        public var card: Chargebee.Card?

        @inline(never)
        public init(subscription: Chargebee.Subscription, customer: Chargebee.Customer, card: Chargebee.Card? = nil) {
            self.subscription = subscription
            self.customer = customer
            self.card = card
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportContractTerm: Hashable, Sendable, JSON.Coded {
        public var contractTerm: Chargebee.ContractTerm

        public init(contractTerm: Chargebee.ContractTerm) {
            self.contractTerm = contractTerm
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OverrideBillingProfile: Hashable, Sendable, JSON.Coded {
        public var subscription: Chargebee.Subscription
        public var paymentSource: Chargebee.PaymentSource?

        @inline(never)
        public init(subscription: Chargebee.Subscription, paymentSource: Chargebee.PaymentSource? = nil) {
            self.subscription = subscription
            self.paymentSource = paymentSource
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveScheduledPause: Hashable, Sendable, JSON.Coded {
        public var subscription: Chargebee.Subscription
        public var customer: Chargebee.Customer
        public var card: Chargebee.Card?

        @inline(never)
        public init(subscription: Chargebee.Subscription, customer: Chargebee.Customer, card: Chargebee.Card? = nil) {
            self.subscription = subscription
            self.customer = customer
            self.card = card
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EditAdvanceInvoiceSchedule: Hashable, Sendable, JSON.Coded {
        public var advanceInvoiceSchedules: [Chargebee.AdvanceInvoiceSchedule]

        public init(advanceInvoiceSchedules: [Chargebee.AdvanceInvoiceSchedule]) {
            self.advanceInvoiceSchedules = advanceInvoiceSchedules
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pause: Hashable, Sendable, JSON.Coded {
        public var subscription: Chargebee.Subscription
        public var customer: Chargebee.Customer
        public var card: Chargebee.Card?
        public var invoice: Chargebee.Invoice?
        public var unbilledCharges: [Chargebee.UnbilledCharge]?
        public var creditNotes: [Chargebee.CreditNote]?

        @inline(never)
        public init(
            subscription: Chargebee.Subscription,
            customer: Chargebee.Customer,
            card: Chargebee.Card? = nil,
            invoice: Chargebee.Invoice? = nil,
            unbilledCharges: [Chargebee.UnbilledCharge]? = nil,
            creditNotes: [Chargebee.CreditNote]? = nil
        ) {
            self.subscription = subscription
            self.customer = customer
            self.card = card
            self.invoice = invoice
            self.unbilledCharges = unbilledCharges
            self.creditNotes = creditNotes
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateScheduledChanges: Hashable, Sendable, JSON.Coded {
        public var subscriptionScheduledChange: Chargebee.SubscriptionScheduledChange

        public init(subscriptionScheduledChange: Chargebee.SubscriptionScheduledChange) {
            self.subscriptionScheduledChange = subscriptionScheduledChange
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelSubscriptionForItemsEstimate: Hashable, Sendable, JSON.Coded {
        public var estimate: Chargebee.Estimate

        @inline(never)
        public init(estimate: Chargebee.Estimate) {
            self.estimate = estimate
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResumeSubscriptionEstimate: Hashable, Sendable, JSON.Coded {
        public var estimate: Chargebee.Estimate

        @inline(never)
        public init(estimate: Chargebee.Estimate) {
            self.estimate = estimate
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegenerateInvoiceEstimate: Hashable, Sendable, JSON.Coded {
        public var estimate: Chargebee.Estimate

        @inline(never)
        public init(estimate: Chargebee.Estimate) {
            self.estimate = estimate
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChangeTermEndEstimate: Hashable, Sendable, JSON.Coded {
        public var estimate: Chargebee.Estimate

        @inline(never)
        public init(estimate: Chargebee.Estimate) {
            self.estimate = estimate
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PauseSubscriptionEstimate: Hashable, Sendable, JSON.Coded {
        public var estimate: Chargebee.Estimate

        @inline(never)
        public init(estimate: Chargebee.Estimate) {
            self.estimate = estimate
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvanceInvoiceEstimate: Hashable, Sendable, JSON.Coded {
        public var estimate: Chargebee.Estimate

        @inline(never)
        public init(estimate: Chargebee.Estimate) {
            self.estimate = estimate
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteUsage: Hashable, Sendable, JSON.Coded {
        public var usage: Chargebee.Usage

        public init(usage: Chargebee.Usage) {
            self.usage = usage
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateRamp: Hashable, Sendable, JSON.Coded {
        public var ramp: Chargebee.Ramp

        public init(ramp: Chargebee.Ramp) {
            self.ramp = ramp
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request.RemoveAdvanceInvoiceScheduleHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.RemoveAdvanceInvoiceScheduleHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.RemoveAdvanceInvoiceSchedule {
    @Form(keys: .snake)
    public struct SpecificDatesSchedule: Hashable, Sendable, Form.Coded {
        public var id: [String]?

        public init(id: [String]? = nil) {
            self.id = id
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItemsHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItemsHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems.BillingAlignmentMode {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems.AutoCollection {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems.OfflinePaymentMethod {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems.ChangeOption {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems.FreePeriodUnit {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems.TrialEndAction {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems.PaymentInitiator {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems.Card.PreferredScheme {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems.Card {
    public enum PreferredScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cartesBancaires = "cartes_bancaires"
        case mastercard
        case visa
        case dankort
    }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems.PaymentMethod.TypeValue {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems.PaymentMethod {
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

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems.PaymentIntent.PaymentMethodType {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems.PaymentIntent {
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

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems.BillingAddress.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems.BillingAddress {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems.ShippingAddress.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems.ShippingAddress {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems.Customer.EinvoicingMethod {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems.Customer {
    public enum EinvoicingMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case manual
        case siteDefault = "site_default"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems.ContractTerm.ActionAtTermEnd {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems.ContractTerm {
    public enum ActionAtTermEnd: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case renew
        case evergreen
        case cancel
        case renewOnce = "renew_once"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems.SubscriptionItems.ChargeOnEvent {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems.SubscriptionItems.ChargeOnOption {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems.SubscriptionItems.ProrationType {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems.SubscriptionItems.UsageAccumulationResetFrequency {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems.SubscriptionItems {
    public enum ChargeOnEvent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case subscriptionCreation = "subscription_creation"
        case subscriptionTrialStart = "subscription_trial_start"
        case planActivation = "plan_activation"
        case subscriptionActivation = "subscription_activation"
        case contractTermination = "contract_termination"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems.SubscriptionItems {
    public enum ChargeOnOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case immediately
        case onEvent = "on_event"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems.SubscriptionItems {
    public enum ProrationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fullTerm = "full_term"
        case partialTerm = "partial_term"
        case none
    }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems.SubscriptionItems {
    public enum UsageAccumulationResetFrequency: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case never
        case subscriptionBillingFrequency = "subscription_billing_frequency"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems.Discounts.ApplyOn {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems.Discounts.DurationType {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems.Discounts.PeriodUnit {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems.Discounts.OperationType {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems.Discounts {
    public enum ApplyOn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoiceAmount = "invoice_amount"
        case specificItemPrice = "specific_item_price"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems.Discounts {
    public enum DurationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case oneTime = "one_time"
        case forever
        case limitedPeriod = "limited_period"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems.Discounts {
    public enum PeriodUnit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
        case year
    }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems.Discounts {
    public enum OperationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case add
        case remove
    }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems.ItemTiers.PricingType {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems.ItemTiers {
    public enum PricingType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case perUnit = "per_unit"
        case flatFee = "flat_fee"
        case package
    }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems {
    public enum BillingAlignmentMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case immediate
        case delayed
    }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems {
    public enum AutoCollection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case on
        case off
    }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems {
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

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems {
    public enum ChangeOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case immediately
        case endOfTerm = "end_of_term"
        case specificDate = "specific_date"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems {
    public enum FreePeriodUnit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
        case year
    }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems {
    public enum TrialEndAction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case siteDefault = "site_default"
        case planDefault = "plan_default"
        case activateSubscription = "activate_subscription"
        case cancelSubscription = "cancel_subscription"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems {
    public enum PaymentInitiator: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case customer
        case merchant
    }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems {
    @Form(keys: .snake)
    public struct Card: Hashable, Sendable, Form.Coded {
        public var gatewayAccountId: String?
        public var firstName: String?
        public var lastName: String?
        public var number: String?
        public var expiryMonth: Int32?
        public var expiryYear: Int32?
        public var cvv: String?
        public var preferredScheme: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.Card.PreferredScheme?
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
            preferredScheme: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.Card.PreferredScheme? = nil,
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

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems {
    @Form(keys: .snake)
    public struct PaymentMethod: Hashable, Sendable, Form.Coded {
        public var type: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.PaymentMethod.TypeValue?
        public var gatewayAccountId: String?
        public var referenceId: String?
        public var tmpToken: String?
        public var issuingCountry: String?
        public var additionalInformation: String?

        public init(
            type: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.PaymentMethod.TypeValue? = nil,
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

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems {
    @Form(keys: .snake)
    public struct PaymentIntent: Hashable, Sendable, Form.Coded {
        public var id: String?
        public var gatewayAccountId: String?
        public var gwToken: String?
        public var paymentMethodType: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.PaymentIntent.PaymentMethodType?
        public var referenceId: String?
        public var additionalInformation: String?

        public init(
            id: String? = nil,
            gatewayAccountId: String? = nil,
            gwToken: String? = nil,
            paymentMethodType: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.PaymentIntent.PaymentMethodType? = nil,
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

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems {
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
        public var validationStatus: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.BillingAddress.ValidationStatus?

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
            validationStatus: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.BillingAddress.ValidationStatus? = nil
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

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems {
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
        public var validationStatus: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.ShippingAddress.ValidationStatus?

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
            validationStatus: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.ShippingAddress.ValidationStatus? = nil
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

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems {
    @Form(keys: .snake)
    public struct StatementDescriptor: Hashable, Sendable, Form.Coded {
        public var descriptor: String?

        public init(descriptor: String? = nil) {
            self.descriptor = descriptor
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems {
    @Form(keys: .snake)
    public struct Customer: Hashable, Sendable, Form.Coded {
        public var vatNumber: String?
        public var vatNumberPrefix: String?
        public var entityIdentifierScheme: String?
        public var isEinvoiceEnabled: Bool?
        public var einvoicingMethod: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.Customer.EinvoicingMethod?
        public var entityIdentifierStandard: String?
        public var businessCustomerWithoutVatNumber: Bool?
        public var registeredForGst: Bool?

        public init(
            vatNumber: String? = nil,
            vatNumberPrefix: String? = nil,
            entityIdentifierScheme: String? = nil,
            isEinvoiceEnabled: Bool? = nil,
            einvoicingMethod: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.Customer.EinvoicingMethod? = nil,
            entityIdentifierStandard: String? = nil,
            businessCustomerWithoutVatNumber: Bool? = nil,
            registeredForGst: Bool? = nil
        ) {
            self.vatNumber = vatNumber
            self.vatNumberPrefix = vatNumberPrefix
            self.entityIdentifierScheme = entityIdentifierScheme
            self.isEinvoiceEnabled = isEinvoiceEnabled
            self.einvoicingMethod = einvoicingMethod
            self.entityIdentifierStandard = entityIdentifierStandard
            self.businessCustomerWithoutVatNumber = businessCustomerWithoutVatNumber
            self.registeredForGst = registeredForGst
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems {
    @Form(keys: .snake)
    public struct ContractTerm: Hashable, Sendable, Form.Coded {
        public var actionAtTermEnd: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.ContractTerm.ActionAtTermEnd?
        public var cancellationCutoffPeriod: Int32?

        public init(actionAtTermEnd: ChargebeeContracts1.Subscriptions.Request.UpdateForItems.ContractTerm.ActionAtTermEnd? = nil, cancellationCutoffPeriod: Int32? = nil) {
            self.actionAtTermEnd = actionAtTermEnd
            self.cancellationCutoffPeriod = cancellationCutoffPeriod
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems {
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

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems {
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
        public var chargeOnEvent: [ChargebeeContracts1.Subscriptions.Request.UpdateForItems.SubscriptionItems.ChargeOnEvent]?
        public var chargeOnce: [Bool]?
        public var chargeOnOption: [ChargebeeContracts1.Subscriptions.Request.UpdateForItems.SubscriptionItems.ChargeOnOption]?
        public var description: [String]?
        public var prorationType: [ChargebeeContracts1.Subscriptions.Request.UpdateForItems.SubscriptionItems.ProrationType]?
        public var usageAccumulationResetFrequency: [ChargebeeContracts1.Subscriptions.Request.UpdateForItems.SubscriptionItems.UsageAccumulationResetFrequency]?

        public init(
            itemPriceId: [String],
            quantity: [Int32]? = nil,
            quantityInDecimal: [String]? = nil,
            unitPrice: [Int64]? = nil,
            unitPriceInDecimal: [String]? = nil,
            billingCycles: [Int32]? = nil,
            trialEnd: [Int64]? = nil,
            servicePeriodDays: [Int32]? = nil,
            chargeOnEvent: [ChargebeeContracts1.Subscriptions.Request.UpdateForItems.SubscriptionItems.ChargeOnEvent]? = nil,
            chargeOnce: [Bool]? = nil,
            chargeOnOption: [ChargebeeContracts1.Subscriptions.Request.UpdateForItems.SubscriptionItems.ChargeOnOption]? = nil,
            description: [String]? = nil,
            prorationType: [ChargebeeContracts1.Subscriptions.Request.UpdateForItems.SubscriptionItems.ProrationType]? = nil,
            usageAccumulationResetFrequency: [ChargebeeContracts1.Subscriptions.Request.UpdateForItems.SubscriptionItems.UsageAccumulationResetFrequency]? = nil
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
            self.description = description
            self.prorationType = prorationType
            self.usageAccumulationResetFrequency = usageAccumulationResetFrequency
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var durationType: [ChargebeeContracts1.Subscriptions.Request.UpdateForItems.Discounts.DurationType]
        public var operationType: [ChargebeeContracts1.Subscriptions.Request.UpdateForItems.Discounts.OperationType]
        public var applyOn: [ChargebeeContracts1.Subscriptions.Request.UpdateForItems.Discounts.ApplyOn]?
        public var percentage: [Double]?
        public var amount: [Int64]?
        public var period: [Int32]?
        public var periodUnit: [ChargebeeContracts1.Subscriptions.Request.UpdateForItems.Discounts.PeriodUnit]?
        public var includedInMrr: [Bool]?
        public var itemPriceId: [String]?
        public var quantity: [Int32]?
        public var id: [String]?
        public var description: [String]?

        public init(
            durationType: [ChargebeeContracts1.Subscriptions.Request.UpdateForItems.Discounts.DurationType],
            operationType: [ChargebeeContracts1.Subscriptions.Request.UpdateForItems.Discounts.OperationType],
            applyOn: [ChargebeeContracts1.Subscriptions.Request.UpdateForItems.Discounts.ApplyOn]? = nil,
            percentage: [Double]? = nil,
            amount: [Int64]? = nil,
            period: [Int32]? = nil,
            periodUnit: [ChargebeeContracts1.Subscriptions.Request.UpdateForItems.Discounts.PeriodUnit]? = nil,
            includedInMrr: [Bool]? = nil,
            itemPriceId: [String]? = nil,
            quantity: [Int32]? = nil,
            id: [String]? = nil,
            description: [String]? = nil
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
            self.description = description
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateForItems {
    @Form(keys: .snake)
    public struct ItemTiers: Hashable, Sendable, Form.Coded {
        public var itemPriceId: [String]?
        public var startingUnit: [Int32]?
        public var endingUnit: [Int32]?
        public var price: [Int64]?
        public var startingUnitInDecimal: [String]?
        public var endingUnitInDecimal: [String]?
        public var priceInDecimal: [String]?
        public var pricingType: [ChargebeeContracts1.Subscriptions.Request.UpdateForItems.ItemTiers.PricingType]?
        public var packageSize: [Int32]?

        public init(
            itemPriceId: [String]? = nil,
            startingUnit: [Int32]? = nil,
            endingUnit: [Int32]? = nil,
            price: [Int64]? = nil,
            startingUnitInDecimal: [String]? = nil,
            endingUnitInDecimal: [String]? = nil,
            priceInDecimal: [String]? = nil,
            pricingType: [ChargebeeContracts1.Subscriptions.Request.UpdateForItems.ItemTiers.PricingType]? = nil,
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

extension ChargebeeContracts1.Subscriptions.Request.RemoveCouponsHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.RemoveCouponsHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.ResumeHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.ResumeHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.Resume.ResumeOption {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.Resume.ChargesHandling {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.Resume.UnpaidInvoicesHandling {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.Resume.PaymentInitiator {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.Resume.PaymentIntent.PaymentMethodType {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.Resume.PaymentIntent {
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

extension ChargebeeContracts1.Subscriptions.Request.Resume {
    public enum ResumeOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case immediately
        case specificDate = "specific_date"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.Resume {
    public enum ChargesHandling: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoiceImmediately = "invoice_immediately"
        case addToUnbilledCharges = "add_to_unbilled_charges"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.Resume {
    public enum UnpaidInvoicesHandling: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case noAction = "no_action"
        case schedulePaymentCollection = "schedule_payment_collection"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.Resume {
    public enum PaymentInitiator: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case customer
        case merchant
    }
}

extension ChargebeeContracts1.Subscriptions.Request.Resume {
    @Form(keys: .snake)
    public struct PaymentIntent: Hashable, Sendable, Form.Coded {
        public var id: String?
        public var gatewayAccountId: String?
        public var gwToken: String?
        public var paymentMethodType: ChargebeeContracts1.Subscriptions.Request.Resume.PaymentIntent.PaymentMethodType?
        public var referenceId: String?
        public var additionalInformation: String?

        public init(
            id: String? = nil,
            gatewayAccountId: String? = nil,
            gwToken: String? = nil,
            paymentMethodType: ChargebeeContracts1.Subscriptions.Request.Resume.PaymentIntent.PaymentMethodType? = nil,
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

extension ChargebeeContracts1.Subscriptions.Request.CancelForItemsHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.CancelForItemsHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.CancelForItems.CancelOption {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.CancelForItems.CreditOptionForCurrentTermCharges {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.CancelForItems.UnbilledChargesOption {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.CancelForItems.AccountReceivablesHandling {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.CancelForItems.RefundableCreditsHandling {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.CancelForItems.ContractTermCancelOption {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.CancelForItems {
    public enum CancelOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case immediately
        case endOfTerm = "end_of_term"
        case specificDate = "specific_date"
        case endOfBillingTerm = "end_of_billing_term"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.CancelForItems {
    public enum CreditOptionForCurrentTermCharges: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case prorate
        case full
        case consumptionBased = "consumption_based"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.CancelForItems {
    public enum UnbilledChargesOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoice
        case delete
    }
}

extension ChargebeeContracts1.Subscriptions.Request.CancelForItems {
    public enum AccountReceivablesHandling: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case noAction = "no_action"
        case schedulePaymentCollection = "schedule_payment_collection"
        case writeOff = "write_off"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.CancelForItems {
    public enum RefundableCreditsHandling: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case noAction = "no_action"
        case scheduleRefund = "schedule_refund"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.CancelForItems {
    public enum ContractTermCancelOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case terminateImmediately = "terminate_immediately"
        case endOfContractTerm = "end_of_contract_term"
        case specificDate = "specific_date"
        case endOfSubscriptionBillingTerm = "end_of_subscription_billing_term"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.CancelForItems {
    @Form(keys: .snake)
    public struct SubscriptionItems: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts1.Subscriptions.Request.RegenerateInvoiceHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.RegenerateInvoiceHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.Status.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.Status.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.Status.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.Status.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.Status {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case future
        case inTrial = "in_trial"
        case active
        case nonRenewing = "non_renewing"
        case paused
        case cancelled
        case transferred
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.Status {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case future
        case inTrial = "in_trial"
        case active
        case nonRenewing = "non_renewing"
        case paused
        case cancelled
        case transferred
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.Status {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case future
        case inTrial = "in_trial"
        case active
        case nonRenewing = "non_renewing"
        case paused
        case cancelled
        case transferred
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.Status {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case future
        case inTrial = "in_trial"
        case active
        case nonRenewing = "non_renewing"
        case paused
        case cancelled
        case transferred
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.CancelReason.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.CancelReason.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.CancelReason.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.CancelReason.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.CancelReason.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.CancelReason {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notPaid = "not_paid"
        case noCard = "no_card"
        case fraudReviewFailed = "fraud_review_failed"
        case nonCompliantEuCustomer = "non_compliant_eu_customer"
        case taxCalculationFailed = "tax_calculation_failed"
        case currencyIncompatibleWithGateway = "currency_incompatible_with_gateway"
        case nonCompliantCustomer = "non_compliant_customer"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.CancelReason {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notPaid = "not_paid"
        case noCard = "no_card"
        case fraudReviewFailed = "fraud_review_failed"
        case nonCompliantEuCustomer = "non_compliant_eu_customer"
        case taxCalculationFailed = "tax_calculation_failed"
        case currencyIncompatibleWithGateway = "currency_incompatible_with_gateway"
        case nonCompliantCustomer = "non_compliant_customer"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.CancelReason {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notPaid = "not_paid"
        case noCard = "no_card"
        case fraudReviewFailed = "fraud_review_failed"
        case nonCompliantEuCustomer = "non_compliant_eu_customer"
        case taxCalculationFailed = "tax_calculation_failed"
        case currencyIncompatibleWithGateway = "currency_incompatible_with_gateway"
        case nonCompliantCustomer = "non_compliant_customer"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.CancelReason {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notPaid = "not_paid"
        case noCard = "no_card"
        case fraudReviewFailed = "fraud_review_failed"
        case nonCompliantEuCustomer = "non_compliant_eu_customer"
        case taxCalculationFailed = "tax_calculation_failed"
        case currencyIncompatibleWithGateway = "currency_incompatible_with_gateway"
        case nonCompliantCustomer = "non_compliant_customer"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.CancelReason {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.RemainingBillingCycles.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.RemainingBillingCycles {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.ActivatedAt.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.ActivatedAt {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.HasScheduledChanges.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.HasScheduledChanges {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.OfflinePaymentMethod.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.OfflinePaymentMethod.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.OfflinePaymentMethod.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.OfflinePaymentMethod.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.OfflinePaymentMethod {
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

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.OfflinePaymentMethod {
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

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.OfflinePaymentMethod {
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

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.OfflinePaymentMethod {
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

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.AutoCloseInvoices.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.AutoCloseInvoices {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.OverrideRelationship.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.OverrideRelationship {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.SortBy.Asc {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.SortBy.Desc {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.SortBy {
    public enum Asc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.SortBy {
    public enum Desc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.Channel.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.Channel.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.Channel.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.Channel.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.Channel {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.Channel {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.Channel {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.Channel {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.Decommissioned.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery.Decommissioned {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery {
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

extension ChargebeeContracts1.Subscriptions.Request.ListQuery {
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

extension ChargebeeContracts1.Subscriptions.Request.ListQuery {
    @Form(keys: .snake)
    public struct ItemId: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts1.Subscriptions.Request.ListQuery {
    @Form(keys: .snake)
    public struct ItemPriceId: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts1.Subscriptions.Request.ListQuery {
    @Form(keys: .snake)
    public struct Status: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts1.Subscriptions.Request.ListQuery.Status.Is?
        public var isNot: ChargebeeContracts1.Subscriptions.Request.ListQuery.Status.IsNot?
        public var `in`: ChargebeeContracts1.Subscriptions.Request.ListQuery.Status.In?
        public var notIn: ChargebeeContracts1.Subscriptions.Request.ListQuery.Status.NotIn?

        public init(
            is: ChargebeeContracts1.Subscriptions.Request.ListQuery.Status.Is? = nil,
            isNot: ChargebeeContracts1.Subscriptions.Request.ListQuery.Status.IsNot? = nil,
            in: ChargebeeContracts1.Subscriptions.Request.ListQuery.Status.In? = nil,
            notIn: ChargebeeContracts1.Subscriptions.Request.ListQuery.Status.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery {
    @Form(keys: .snake)
    public struct CancelReason: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts1.Subscriptions.Request.ListQuery.CancelReason.Is?
        public var isNot: ChargebeeContracts1.Subscriptions.Request.ListQuery.CancelReason.IsNot?
        public var `in`: ChargebeeContracts1.Subscriptions.Request.ListQuery.CancelReason.In?
        public var notIn: ChargebeeContracts1.Subscriptions.Request.ListQuery.CancelReason.NotIn?
        public var isPresent: ChargebeeContracts1.Subscriptions.Request.ListQuery.CancelReason.IsPresent?

        public init(
            is: ChargebeeContracts1.Subscriptions.Request.ListQuery.CancelReason.Is? = nil,
            isNot: ChargebeeContracts1.Subscriptions.Request.ListQuery.CancelReason.IsNot? = nil,
            in: ChargebeeContracts1.Subscriptions.Request.ListQuery.CancelReason.In? = nil,
            notIn: ChargebeeContracts1.Subscriptions.Request.ListQuery.CancelReason.NotIn? = nil,
            isPresent: ChargebeeContracts1.Subscriptions.Request.ListQuery.CancelReason.IsPresent? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
            self.isPresent = isPresent
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery {
    @Form(keys: .snake)
    public struct CancelReasonCode: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts1.Subscriptions.Request.ListQuery {
    @Form(keys: .snake)
    public struct RemainingBillingCycles: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var lt: String?
        public var lte: String?
        public var gt: String?
        public var gte: String?
        public var between: String?
        public var isPresent: ChargebeeContracts1.Subscriptions.Request.ListQuery.RemainingBillingCycles.IsPresent?

        public init(
            is: String? = nil,
            isNot: String? = nil,
            lt: String? = nil,
            lte: String? = nil,
            gt: String? = nil,
            gte: String? = nil,
            between: String? = nil,
            isPresent: ChargebeeContracts1.Subscriptions.Request.ListQuery.RemainingBillingCycles.IsPresent? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.lt = lt
            self.lte = lte
            self.gt = gt
            self.gte = gte
            self.between = between
            self.isPresent = isPresent
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery {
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

extension ChargebeeContracts1.Subscriptions.Request.ListQuery {
    @Form(keys: .snake)
    public struct ActivatedAt: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var before: String?
        public var on: String?
        public var between: String?
        public var isPresent: ChargebeeContracts1.Subscriptions.Request.ListQuery.ActivatedAt.IsPresent?

        public init(
            after: String? = nil,
            before: String? = nil,
            on: String? = nil,
            between: String? = nil,
            isPresent: ChargebeeContracts1.Subscriptions.Request.ListQuery.ActivatedAt.IsPresent? = nil
        ) {
            self.after = after
            self.before = before
            self.on = on
            self.between = between
            self.isPresent = isPresent
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery {
    @Form(keys: .snake)
    public struct NextBillingAt: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts1.Subscriptions.Request.ListQuery {
    @Form(keys: .snake)
    public struct CancelledAt: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts1.Subscriptions.Request.ListQuery {
    @Form(keys: .snake)
    public struct HasScheduledChanges: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts1.Subscriptions.Request.ListQuery.HasScheduledChanges.Is?

        public init(is: ChargebeeContracts1.Subscriptions.Request.ListQuery.HasScheduledChanges.Is? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery {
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

extension ChargebeeContracts1.Subscriptions.Request.ListQuery {
    @Form(keys: .snake)
    public struct OfflinePaymentMethod: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts1.Subscriptions.Request.ListQuery.OfflinePaymentMethod.Is?
        public var isNot: ChargebeeContracts1.Subscriptions.Request.ListQuery.OfflinePaymentMethod.IsNot?
        public var `in`: ChargebeeContracts1.Subscriptions.Request.ListQuery.OfflinePaymentMethod.In?
        public var notIn: ChargebeeContracts1.Subscriptions.Request.ListQuery.OfflinePaymentMethod.NotIn?

        public init(
            is: ChargebeeContracts1.Subscriptions.Request.ListQuery.OfflinePaymentMethod.Is? = nil,
            isNot: ChargebeeContracts1.Subscriptions.Request.ListQuery.OfflinePaymentMethod.IsNot? = nil,
            in: ChargebeeContracts1.Subscriptions.Request.ListQuery.OfflinePaymentMethod.In? = nil,
            notIn: ChargebeeContracts1.Subscriptions.Request.ListQuery.OfflinePaymentMethod.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery {
    @Form(keys: .snake)
    public struct AutoCloseInvoices: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts1.Subscriptions.Request.ListQuery.AutoCloseInvoices.Is?

        public init(is: ChargebeeContracts1.Subscriptions.Request.ListQuery.AutoCloseInvoices.Is? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery {
    @Form(keys: .snake)
    public struct OverrideRelationship: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts1.Subscriptions.Request.ListQuery.OverrideRelationship.Is?

        public init(is: ChargebeeContracts1.Subscriptions.Request.ListQuery.OverrideRelationship.Is? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery {
    @Form(keys: .snake)
    public struct SortBy: Hashable, Sendable, Form.Coded {
        public var asc: ChargebeeContracts1.Subscriptions.Request.ListQuery.SortBy.Asc?
        public var desc: ChargebeeContracts1.Subscriptions.Request.ListQuery.SortBy.Desc?
        @Remaining
        public var additional: [String: String]

        public init(
            asc: ChargebeeContracts1.Subscriptions.Request.ListQuery.SortBy.Asc? = nil,
            desc: ChargebeeContracts1.Subscriptions.Request.ListQuery.SortBy.Desc? = nil,
            additional: [String: String] = [:]
        ) {
            self.asc = asc
            self.desc = desc
            self.additional = additional
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery {
    @Form(keys: .snake)
    public struct BusinessEntityId: Hashable, Sendable, Form.Coded {
        public var `is`: String?

        public init(is: String? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery {
    @Form(keys: .snake)
    public struct Channel: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts1.Subscriptions.Request.ListQuery.Channel.Is?
        public var isNot: ChargebeeContracts1.Subscriptions.Request.ListQuery.Channel.IsNot?
        public var `in`: ChargebeeContracts1.Subscriptions.Request.ListQuery.Channel.In?
        public var notIn: ChargebeeContracts1.Subscriptions.Request.ListQuery.Channel.NotIn?

        public init(
            is: ChargebeeContracts1.Subscriptions.Request.ListQuery.Channel.Is? = nil,
            isNot: ChargebeeContracts1.Subscriptions.Request.ListQuery.Channel.IsNot? = nil,
            in: ChargebeeContracts1.Subscriptions.Request.ListQuery.Channel.In? = nil,
            notIn: ChargebeeContracts1.Subscriptions.Request.ListQuery.Channel.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ListQuery {
    @Form(keys: .snake)
    public struct Decommissioned: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts1.Subscriptions.Request.ListQuery.Decommissioned.Is?

        public init(is: ChargebeeContracts1.Subscriptions.Request.ListQuery.Decommissioned.Is? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ListHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.ListHeaders {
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

extension ChargebeeContracts1.Subscriptions.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListValue: Hashable, Sendable, JSON.Coded {
        public var subscription: Chargebee.Subscription
        public var customer: Chargebee.Customer
        public var card: Chargebee.Card?

        @inline(never)
        public init(subscription: Chargebee.Subscription, customer: Chargebee.Customer, card: Chargebee.Card? = nil) {
            self.subscription = subscription
            self.customer = customer
            self.card = card
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request.MoveHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.MoveHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.RemoveScheduledCancellationHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.RemoveScheduledCancellationHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.RemoveScheduledCancellation.ContractTerm.ActionAtTermEnd {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.RemoveScheduledCancellation.ContractTerm {
    public enum ActionAtTermEnd: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case renew
        case evergreen
        case cancel
    }
}

extension ChargebeeContracts1.Subscriptions.Request.RemoveScheduledCancellation {
    @Form(keys: .snake)
    public struct ContractTerm: Hashable, Sendable, Form.Coded {
        public var actionAtTermEnd: ChargebeeContracts1.Subscriptions.Request.RemoveScheduledCancellation.ContractTerm.ActionAtTermEnd?
        public var cancellationCutoffPeriod: Int32?

        public init(actionAtTermEnd: ChargebeeContracts1.Subscriptions.Request.RemoveScheduledCancellation.ContractTerm.ActionAtTermEnd? = nil, cancellationCutoffPeriod: Int32? = nil) {
            self.actionAtTermEnd = actionAtTermEnd
            self.cancellationCutoffPeriod = cancellationCutoffPeriod
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ReactivateHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.ReactivateHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.Reactivate.BillingAlignmentMode {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.Reactivate.PaymentInitiator {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.Reactivate.ContractTerm.ActionAtTermEnd {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.Reactivate.ContractTerm {
    public enum ActionAtTermEnd: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case renew
        case evergreen
        case cancel
    }
}

extension ChargebeeContracts1.Subscriptions.Request.Reactivate.PaymentIntent.PaymentMethodType {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.Reactivate.PaymentIntent {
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

extension ChargebeeContracts1.Subscriptions.Request.Reactivate {
    public enum BillingAlignmentMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case immediate
        case delayed
    }
}

extension ChargebeeContracts1.Subscriptions.Request.Reactivate {
    public enum PaymentInitiator: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case customer
        case merchant
    }
}

extension ChargebeeContracts1.Subscriptions.Request.Reactivate {
    @Form(keys: .snake)
    public struct ContractTerm: Hashable, Sendable, Form.Coded {
        public var actionAtTermEnd: ChargebeeContracts1.Subscriptions.Request.Reactivate.ContractTerm.ActionAtTermEnd?
        public var cancellationCutoffPeriod: Int32?

        public init(actionAtTermEnd: ChargebeeContracts1.Subscriptions.Request.Reactivate.ContractTerm.ActionAtTermEnd? = nil, cancellationCutoffPeriod: Int32? = nil) {
            self.actionAtTermEnd = actionAtTermEnd
            self.cancellationCutoffPeriod = cancellationCutoffPeriod
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request.Reactivate {
    @Form(keys: .snake)
    public struct StatementDescriptor: Hashable, Sendable, Form.Coded {
        public var descriptor: String?

        public init(descriptor: String? = nil) {
            self.descriptor = descriptor
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request.Reactivate {
    @Form(keys: .snake)
    public struct PaymentIntent: Hashable, Sendable, Form.Coded {
        public var id: String?
        public var gatewayAccountId: String?
        public var gwToken: String?
        public var paymentMethodType: ChargebeeContracts1.Subscriptions.Request.Reactivate.PaymentIntent.PaymentMethodType?
        public var referenceId: String?
        public var additionalInformation: String?

        public init(
            id: String? = nil,
            gatewayAccountId: String? = nil,
            gwToken: String? = nil,
            paymentMethodType: ChargebeeContracts1.Subscriptions.Request.Reactivate.PaymentIntent.PaymentMethodType? = nil,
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

extension ChargebeeContracts1.Subscriptions.Request.ChargeFutureRenewalsHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.ChargeFutureRenewalsHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.ChargeFutureRenewals.ScheduleType {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.ChargeFutureRenewals.FixedIntervalSchedule.EndScheduleOn {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.ChargeFutureRenewals.FixedIntervalSchedule {
    public enum EndScheduleOn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case afterNumberOfIntervals = "after_number_of_intervals"
        case specificDate = "specific_date"
        case subscriptionEnd = "subscription_end"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ChargeFutureRenewals {
    public enum ScheduleType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case immediate
        case specificDates = "specific_dates"
        case fixedIntervals = "fixed_intervals"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ChargeFutureRenewals {
    @Form(keys: .snake)
    public struct FixedIntervalSchedule: Hashable, Sendable, Form.Coded {
        public var numberOfOccurrences: Int32?
        public var daysBeforeRenewal: Int32?
        public var endScheduleOn: ChargebeeContracts1.Subscriptions.Request.ChargeFutureRenewals.FixedIntervalSchedule.EndScheduleOn?
        public var endDate: Int64?

        public init(
            numberOfOccurrences: Int32? = nil,
            daysBeforeRenewal: Int32? = nil,
            endScheduleOn: ChargebeeContracts1.Subscriptions.Request.ChargeFutureRenewals.FixedIntervalSchedule.EndScheduleOn? = nil,
            endDate: Int64? = nil
        ) {
            self.numberOfOccurrences = numberOfOccurrences
            self.daysBeforeRenewal = daysBeforeRenewal
            self.endScheduleOn = endScheduleOn
            self.endDate = endDate
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ChargeFutureRenewals {
    @Form(keys: .snake)
    public struct SpecificDatesSchedule: Hashable, Sendable, Form.Coded {
        public var termsToCharge: [Int32]?
        public var date: [Int64]?

        public init(termsToCharge: [Int32]? = nil, date: [Int64]? = nil) {
            self.termsToCharge = termsToCharge
            self.date = date
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request.AddChargeAtTermEndHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.AddChargeAtTermEndHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.AddChargeAtTermEnd.AvalaraSaleType {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.AddChargeAtTermEnd {
    public enum AvalaraSaleType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case wholesale
        case retail
        case consumed
        case vendorUse = "vendor_use"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.RemoveScheduledChangesHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.RemoveScheduledChangesHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.ChangeTermEndHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.ChangeTermEndHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.DeleteHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.DeleteHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.ImportUnbilledChargesHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.ImportUnbilledChargesHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.ImportUnbilledCharges.UnbilledCharges.EntityType {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.ImportUnbilledCharges.UnbilledCharges {
    public enum EntityType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adhoc
        case planItemPrice = "plan_item_price"
        case addonItemPrice = "addon_item_price"
        case chargeItemPrice = "charge_item_price"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ImportUnbilledCharges.Discounts.EntityType {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.ImportUnbilledCharges.Discounts {
    public enum EntityType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case itemLevelCoupon = "item_level_coupon"
        case documentLevelCoupon = "document_level_coupon"
        case itemLevelDiscount = "item_level_discount"
        case documentLevelDiscount = "document_level_discount"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ImportUnbilledCharges {
    @Form(keys: .snake)
    public struct UnbilledCharges: Hashable, Sendable, Form.Coded {
        public var dateFrom: [Int64]
        public var dateTo: [Int64]
        public var entityType: [ChargebeeContracts1.Subscriptions.Request.ImportUnbilledCharges.UnbilledCharges.EntityType]
        public var id: [String]?
        public var entityId: [String]?
        public var description: [String]?
        public var unitAmount: [Int64]?
        public var quantity: [Int32]?
        public var amount: [Int64]?
        public var unitAmountInDecimal: [String]?
        public var quantityInDecimal: [String]?
        public var amountInDecimal: [String]?
        public var discountAmount: [Int64]?
        public var useForProration: [Bool]?
        public var isAdvanceCharge: [Bool]?

        public init(
            dateFrom: [Int64],
            dateTo: [Int64],
            entityType: [ChargebeeContracts1.Subscriptions.Request.ImportUnbilledCharges.UnbilledCharges.EntityType],
            id: [String]? = nil,
            entityId: [String]? = nil,
            description: [String]? = nil,
            unitAmount: [Int64]? = nil,
            quantity: [Int32]? = nil,
            amount: [Int64]? = nil,
            unitAmountInDecimal: [String]? = nil,
            quantityInDecimal: [String]? = nil,
            amountInDecimal: [String]? = nil,
            discountAmount: [Int64]? = nil,
            useForProration: [Bool]? = nil,
            isAdvanceCharge: [Bool]? = nil
        ) {
            self.dateFrom = dateFrom
            self.dateTo = dateTo
            self.entityType = entityType
            self.id = id
            self.entityId = entityId
            self.description = description
            self.unitAmount = unitAmount
            self.quantity = quantity
            self.amount = amount
            self.unitAmountInDecimal = unitAmountInDecimal
            self.quantityInDecimal = quantityInDecimal
            self.amountInDecimal = amountInDecimal
            self.discountAmount = discountAmount
            self.useForProration = useForProration
            self.isAdvanceCharge = isAdvanceCharge
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ImportUnbilledCharges {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var amount: [Int64]
        public var unbilledChargeId: [String]?
        public var entityType: [ChargebeeContracts1.Subscriptions.Request.ImportUnbilledCharges.Discounts.EntityType]?
        public var entityId: [String]?
        public var description: [String]?

        public init(
            amount: [Int64],
            unbilledChargeId: [String]? = nil,
            entityType: [ChargebeeContracts1.Subscriptions.Request.ImportUnbilledCharges.Discounts.EntityType]? = nil,
            entityId: [String]? = nil,
            description: [String]? = nil
        ) {
            self.amount = amount
            self.unbilledChargeId = unbilledChargeId
            self.entityType = entityType
            self.entityId = entityId
            self.description = description
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ImportUnbilledCharges {
    @Form(keys: .snake)
    public struct Tiers: Hashable, Sendable, Form.Coded {
        public var unbilledChargeId: [String]
        public var startingUnit: [Int32]?
        public var endingUnit: [Int32]?
        public var quantityUsed: [Int32]?
        public var unitAmount: [Int64]?
        public var startingUnitInDecimal: [String]?
        public var endingUnitInDecimal: [String]?
        public var quantityUsedInDecimal: [String]?
        public var unitAmountInDecimal: [String]?

        public init(
            unbilledChargeId: [String],
            startingUnit: [Int32]? = nil,
            endingUnit: [Int32]? = nil,
            quantityUsed: [Int32]? = nil,
            unitAmount: [Int64]? = nil,
            startingUnitInDecimal: [String]? = nil,
            endingUnitInDecimal: [String]? = nil,
            quantityUsedInDecimal: [String]? = nil,
            unitAmountInDecimal: [String]? = nil
        ) {
            self.unbilledChargeId = unbilledChargeId
            self.startingUnit = startingUnit
            self.endingUnit = endingUnit
            self.quantityUsed = quantityUsed
            self.unitAmount = unitAmount
            self.startingUnitInDecimal = startingUnitInDecimal
            self.endingUnitInDecimal = endingUnitInDecimal
            self.quantityUsedInDecimal = quantityUsedInDecimal
            self.unitAmountInDecimal = unitAmountInDecimal
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request.RemoveScheduledResumptionHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.RemoveScheduledResumptionHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.GetHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.GetHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.ImportContractTermHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.ImportContractTermHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.ImportContractTerm.ContractTerm.Status {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.ImportContractTerm.ContractTerm.ActionAtTermEnd {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.ImportContractTerm.ContractTerm {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case completed
        case cancelled
        case terminated
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ImportContractTerm.ContractTerm {
    public enum ActionAtTermEnd: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case renew
        case evergreen
        case cancel
        case renewOnce = "renew_once"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ImportContractTerm {
    @Form(keys: .snake)
    public struct ContractTerm: Hashable, Sendable, Form.Coded {
        public var id: String?
        public var createdAt: Int64?
        public var contractStart: Int64?
        public var contractEnd: Int64?
        public var status: ChargebeeContracts1.Subscriptions.Request.ImportContractTerm.ContractTerm.Status?
        public var totalAmountRaised: Int64?
        public var totalAmountRaisedBeforeTax: Int64?
        public var totalContractValue: Int64?
        public var totalContractValueBeforeTax: Int64?
        public var billingCycle: Int32?
        public var actionAtTermEnd: ChargebeeContracts1.Subscriptions.Request.ImportContractTerm.ContractTerm.ActionAtTermEnd?
        public var cancellationCutoffPeriod: Int32?

        public init(
            id: String? = nil,
            createdAt: Int64? = nil,
            contractStart: Int64? = nil,
            contractEnd: Int64? = nil,
            status: ChargebeeContracts1.Subscriptions.Request.ImportContractTerm.ContractTerm.Status? = nil,
            totalAmountRaised: Int64? = nil,
            totalAmountRaisedBeforeTax: Int64? = nil,
            totalContractValue: Int64? = nil,
            totalContractValueBeforeTax: Int64? = nil,
            billingCycle: Int32? = nil,
            actionAtTermEnd: ChargebeeContracts1.Subscriptions.Request.ImportContractTerm.ContractTerm.ActionAtTermEnd? = nil,
            cancellationCutoffPeriod: Int32? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.contractStart = contractStart
            self.contractEnd = contractEnd
            self.status = status
            self.totalAmountRaised = totalAmountRaised
            self.totalAmountRaisedBeforeTax = totalAmountRaisedBeforeTax
            self.totalContractValue = totalContractValue
            self.totalContractValueBeforeTax = totalContractValueBeforeTax
            self.billingCycle = billingCycle
            self.actionAtTermEnd = actionAtTermEnd
            self.cancellationCutoffPeriod = cancellationCutoffPeriod
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request.OverrideBillingProfileHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.OverrideBillingProfileHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.OverrideBillingProfile.AutoCollection {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.OverrideBillingProfile {
    public enum AutoCollection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case on
        case off
    }
}

extension ChargebeeContracts1.Subscriptions.Request.RemoveScheduledPauseHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.RemoveScheduledPauseHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.EditAdvanceInvoiceScheduleHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.EditAdvanceInvoiceScheduleHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.EditAdvanceInvoiceSchedule.ScheduleType {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.EditAdvanceInvoiceSchedule.FixedIntervalSchedule.EndScheduleOn {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.EditAdvanceInvoiceSchedule.FixedIntervalSchedule {
    public enum EndScheduleOn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case afterNumberOfIntervals = "after_number_of_intervals"
        case specificDate = "specific_date"
        case subscriptionEnd = "subscription_end"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.EditAdvanceInvoiceSchedule {
    public enum ScheduleType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case specificDates = "specific_dates"
        case fixedIntervals = "fixed_intervals"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.EditAdvanceInvoiceSchedule {
    @Form(keys: .snake)
    public struct FixedIntervalSchedule: Hashable, Sendable, Form.Coded {
        public var numberOfOccurrences: Int32?
        public var daysBeforeRenewal: Int32?
        public var endScheduleOn: ChargebeeContracts1.Subscriptions.Request.EditAdvanceInvoiceSchedule.FixedIntervalSchedule.EndScheduleOn?
        public var endDate: Int64?

        public init(
            numberOfOccurrences: Int32? = nil,
            daysBeforeRenewal: Int32? = nil,
            endScheduleOn: ChargebeeContracts1.Subscriptions.Request.EditAdvanceInvoiceSchedule.FixedIntervalSchedule.EndScheduleOn? = nil,
            endDate: Int64? = nil
        ) {
            self.numberOfOccurrences = numberOfOccurrences
            self.daysBeforeRenewal = daysBeforeRenewal
            self.endScheduleOn = endScheduleOn
            self.endDate = endDate
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request.EditAdvanceInvoiceSchedule {
    @Form(keys: .snake)
    public struct SpecificDatesSchedule: Hashable, Sendable, Form.Coded {
        public var id: [String]?
        public var termsToCharge: [Int32]?
        public var date: [Int64]?

        public init(id: [String]? = nil, termsToCharge: [Int32]? = nil, date: [Int64]? = nil) {
            self.id = id
            self.termsToCharge = termsToCharge
            self.date = date
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request.PauseHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.PauseHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.Pause.PauseOption {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.Pause.UnbilledChargesHandling {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.Pause.InvoiceDunningHandling {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.Pause {
    public enum PauseOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case immediately
        case endOfTerm = "end_of_term"
        case specificDate = "specific_date"
        case billingCycles = "billing_cycles"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.Pause {
    public enum UnbilledChargesHandling: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case noAction = "no_action"
        case invoice
    }
}

extension ChargebeeContracts1.Subscriptions.Request.Pause {
    public enum InvoiceDunningHandling: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `continue`
        case stop
    }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateScheduledChangesHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.UpdateScheduledChangesHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.UpdateScheduledChanges.ActionType {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.UpdateScheduledChanges {
    public enum ActionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cancel
        case pause
        case reactivate
    }
}

extension ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimateHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimateHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimate.CancelOption {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimate.CreditOptionForCurrentTermCharges {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimate.UnbilledChargesOption {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimate.AccountReceivablesHandling {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimate.RefundableCreditsHandling {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimate.ContractTermCancelOption {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimate {
    public enum CancelOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case immediately
        case endOfTerm = "end_of_term"
        case specificDate = "specific_date"
        case endOfBillingTerm = "end_of_billing_term"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimate {
    public enum CreditOptionForCurrentTermCharges: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case prorate
        case full
        case consumptionBased = "consumption_based"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimate {
    public enum UnbilledChargesOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoice
        case delete
    }
}

extension ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimate {
    public enum AccountReceivablesHandling: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case noAction = "no_action"
        case schedulePaymentCollection = "schedule_payment_collection"
        case writeOff = "write_off"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimate {
    public enum RefundableCreditsHandling: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case noAction = "no_action"
        case scheduleRefund = "schedule_refund"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimate {
    public enum ContractTermCancelOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case terminateImmediately = "terminate_immediately"
        case endOfContractTerm = "end_of_contract_term"
        case specificDate = "specific_date"
        case endOfSubscriptionBillingTerm = "end_of_subscription_billing_term"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimate {
    @Form(keys: .snake)
    public struct SubscriptionItems: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts1.Subscriptions.Request.ResumeSubscriptionEstimateHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.ResumeSubscriptionEstimateHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.ResumeSubscriptionEstimate.ResumeOption {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.ResumeSubscriptionEstimate.ChargesHandling {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.ResumeSubscriptionEstimate {
    public enum ResumeOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case immediately
        case specificDate = "specific_date"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ResumeSubscriptionEstimate {
    public enum ChargesHandling: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoiceImmediately = "invoice_immediately"
        case addToUnbilledCharges = "add_to_unbilled_charges"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.ResumeSubscriptionEstimate {
    @Form(keys: .snake)
    public struct Subscription: Hashable, Sendable, Form.Coded {
        public var resumeDate: Int64?

        public init(resumeDate: Int64? = nil) {
            self.resumeDate = resumeDate
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request.RegenerateInvoiceEstimateHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.RegenerateInvoiceEstimateHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.ChangeTermEndEstimateHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.ChangeTermEndEstimateHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.PauseSubscriptionEstimateHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.PauseSubscriptionEstimateHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.PauseSubscriptionEstimate.PauseOption {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.PauseSubscriptionEstimate.UnbilledChargesHandling {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.PauseSubscriptionEstimate {
    public enum PauseOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case immediately
        case endOfTerm = "end_of_term"
        case specificDate = "specific_date"
        case billingCycles = "billing_cycles"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.PauseSubscriptionEstimate {
    public enum UnbilledChargesHandling: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case noAction = "no_action"
        case invoice
    }
}

extension ChargebeeContracts1.Subscriptions.Request.PauseSubscriptionEstimate {
    @Form(keys: .snake)
    public struct Subscription: Hashable, Sendable, Form.Coded {
        public var pauseDate: Int64?
        public var resumeDate: Int64?
        public var skipBillingCycles: Int32?

        public init(pauseDate: Int64? = nil, resumeDate: Int64? = nil, skipBillingCycles: Int32? = nil) {
            self.pauseDate = pauseDate
            self.resumeDate = resumeDate
            self.skipBillingCycles = skipBillingCycles
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request.AdvanceInvoiceEstimateHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.AdvanceInvoiceEstimateHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.AdvanceInvoiceEstimate.ScheduleType {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.AdvanceInvoiceEstimate.FixedIntervalSchedule.EndScheduleOn {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.AdvanceInvoiceEstimate.FixedIntervalSchedule {
    public enum EndScheduleOn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case afterNumberOfIntervals = "after_number_of_intervals"
        case specificDate = "specific_date"
        case subscriptionEnd = "subscription_end"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.AdvanceInvoiceEstimate {
    public enum ScheduleType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case immediate
        case specificDates = "specific_dates"
        case fixedIntervals = "fixed_intervals"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.AdvanceInvoiceEstimate {
    @Form(keys: .snake)
    public struct FixedIntervalSchedule: Hashable, Sendable, Form.Coded {
        public var numberOfOccurrences: Int32?
        public var daysBeforeRenewal: Int32?
        public var endScheduleOn: ChargebeeContracts1.Subscriptions.Request.AdvanceInvoiceEstimate.FixedIntervalSchedule.EndScheduleOn?
        public var endDate: Int64?

        public init(
            numberOfOccurrences: Int32? = nil,
            daysBeforeRenewal: Int32? = nil,
            endScheduleOn: ChargebeeContracts1.Subscriptions.Request.AdvanceInvoiceEstimate.FixedIntervalSchedule.EndScheduleOn? = nil,
            endDate: Int64? = nil
        ) {
            self.numberOfOccurrences = numberOfOccurrences
            self.daysBeforeRenewal = daysBeforeRenewal
            self.endScheduleOn = endScheduleOn
            self.endDate = endDate
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request.AdvanceInvoiceEstimate {
    @Form(keys: .snake)
    public struct SpecificDatesSchedule: Hashable, Sendable, Form.Coded {
        public var termsToCharge: [Int32]?
        public var date: [Int64]?

        public init(termsToCharge: [Int32]? = nil, date: [Int64]? = nil) {
            self.termsToCharge = termsToCharge
            self.date = date
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request.DeleteUsageHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.DeleteUsageHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.CreateRampHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.CreateRampHeaders {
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

extension ChargebeeContracts1.Subscriptions.Request.CreateRamp.ContractTerm.ActionAtTermEnd {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.CreateRamp.ContractTerm {
    public enum ActionAtTermEnd: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case renew
        case evergreen
        case cancel
        case renewOnce = "renew_once"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.CreateRamp.ItemsToAdd.ChargeOnEvent {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.CreateRamp.ItemsToAdd.ChargeOnOption {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.CreateRamp.ItemsToAdd.ProrationType {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.CreateRamp.ItemsToAdd {
    public enum ChargeOnEvent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case subscriptionTrialStart = "subscription_trial_start"
        case planActivation = "plan_activation"
        case subscriptionActivation = "subscription_activation"
        case contractTermination = "contract_termination"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.CreateRamp.ItemsToAdd {
    public enum ChargeOnOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case immediately
        case onEvent = "on_event"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.CreateRamp.ItemsToAdd {
    public enum ProrationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fullTerm = "full_term"
        case partialTerm = "partial_term"
        case none
    }
}

extension ChargebeeContracts1.Subscriptions.Request.CreateRamp.ItemsToUpdate.ChargeOnEvent {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.CreateRamp.ItemsToUpdate.ChargeOnOption {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.CreateRamp.ItemsToUpdate.ProrationType {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.CreateRamp.ItemsToUpdate {
    public enum ChargeOnEvent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case subscriptionTrialStart = "subscription_trial_start"
        case planActivation = "plan_activation"
        case subscriptionActivation = "subscription_activation"
        case contractTermination = "contract_termination"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.CreateRamp.ItemsToUpdate {
    public enum ChargeOnOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case immediately
        case onEvent = "on_event"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.CreateRamp.ItemsToUpdate {
    public enum ProrationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fullTerm = "full_term"
        case partialTerm = "partial_term"
        case none
    }
}

extension ChargebeeContracts1.Subscriptions.Request.CreateRamp.ItemTiers.PricingType {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.CreateRamp.ItemTiers {
    public enum PricingType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case perUnit = "per_unit"
        case flatFee = "flat_fee"
        case package
    }
}

extension ChargebeeContracts1.Subscriptions.Request.CreateRamp.DiscountsToAdd.ApplyOn {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.CreateRamp.DiscountsToAdd.DurationType {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.CreateRamp.DiscountsToAdd.PeriodUnit {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.Request.CreateRamp.DiscountsToAdd {
    public enum ApplyOn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoiceAmount = "invoice_amount"
        case specificItemPrice = "specific_item_price"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.CreateRamp.DiscountsToAdd {
    public enum DurationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case oneTime = "one_time"
        case forever
        case limitedPeriod = "limited_period"
    }
}

extension ChargebeeContracts1.Subscriptions.Request.CreateRamp.DiscountsToAdd {
    public enum PeriodUnit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
        case year
    }
}

extension ChargebeeContracts1.Subscriptions.Request.CreateRamp {
    @Form(keys: .snake)
    public struct BillingConfiguration: Hashable, Sendable, Form.Coded {
        public var poNumber: String?

        public init(poNumber: String? = nil) {
            self.poNumber = poNumber
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request.CreateRamp {
    @Form(keys: .snake)
    public struct ContractTerm: Hashable, Sendable, Form.Coded {
        public var actionAtTermEnd: ChargebeeContracts1.Subscriptions.Request.CreateRamp.ContractTerm.ActionAtTermEnd?
        public var cancellationCutoffPeriod: Int32?
        public var renewalBillingCycles: Int32?

        public init(
            actionAtTermEnd: ChargebeeContracts1.Subscriptions.Request.CreateRamp.ContractTerm.ActionAtTermEnd? = nil,
            cancellationCutoffPeriod: Int32? = nil,
            renewalBillingCycles: Int32? = nil
        ) {
            self.actionAtTermEnd = actionAtTermEnd
            self.cancellationCutoffPeriod = cancellationCutoffPeriod
            self.renewalBillingCycles = renewalBillingCycles
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request.CreateRamp {
    @Form(keys: .snake)
    public struct ItemsToAdd: Hashable, Sendable, Form.Coded {
        public var itemPriceId: [String]
        public var quantity: [Int32]?
        public var quantityInDecimal: [String]?
        public var unitPrice: [Int64]?
        public var unitPriceInDecimal: [String]?
        public var billingCycles: [Int32]?
        public var servicePeriodDays: [Int32]?
        public var chargeOnEvent: [ChargebeeContracts1.Subscriptions.Request.CreateRamp.ItemsToAdd.ChargeOnEvent]?
        public var chargeOnce: [Bool]?
        public var chargeOnOption: [ChargebeeContracts1.Subscriptions.Request.CreateRamp.ItemsToAdd.ChargeOnOption]?
        public var description: [String]?
        public var prorationType: [ChargebeeContracts1.Subscriptions.Request.CreateRamp.ItemsToAdd.ProrationType]?

        public init(
            itemPriceId: [String],
            quantity: [Int32]? = nil,
            quantityInDecimal: [String]? = nil,
            unitPrice: [Int64]? = nil,
            unitPriceInDecimal: [String]? = nil,
            billingCycles: [Int32]? = nil,
            servicePeriodDays: [Int32]? = nil,
            chargeOnEvent: [ChargebeeContracts1.Subscriptions.Request.CreateRamp.ItemsToAdd.ChargeOnEvent]? = nil,
            chargeOnce: [Bool]? = nil,
            chargeOnOption: [ChargebeeContracts1.Subscriptions.Request.CreateRamp.ItemsToAdd.ChargeOnOption]? = nil,
            description: [String]? = nil,
            prorationType: [ChargebeeContracts1.Subscriptions.Request.CreateRamp.ItemsToAdd.ProrationType]? = nil
        ) {
            self.itemPriceId = itemPriceId
            self.quantity = quantity
            self.quantityInDecimal = quantityInDecimal
            self.unitPrice = unitPrice
            self.unitPriceInDecimal = unitPriceInDecimal
            self.billingCycles = billingCycles
            self.servicePeriodDays = servicePeriodDays
            self.chargeOnEvent = chargeOnEvent
            self.chargeOnce = chargeOnce
            self.chargeOnOption = chargeOnOption
            self.description = description
            self.prorationType = prorationType
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request.CreateRamp {
    @Form(keys: .snake)
    public struct ItemsToUpdate: Hashable, Sendable, Form.Coded {
        public var itemPriceId: [String]
        public var quantity: [Int32]?
        public var quantityInDecimal: [String]?
        public var unitPrice: [Int64]?
        public var unitPriceInDecimal: [String]?
        public var billingCycles: [Int32]?
        public var servicePeriodDays: [Int32]?
        public var chargeOnEvent: [ChargebeeContracts1.Subscriptions.Request.CreateRamp.ItemsToUpdate.ChargeOnEvent]?
        public var chargeOnce: [Bool]?
        public var chargeOnOption: [ChargebeeContracts1.Subscriptions.Request.CreateRamp.ItemsToUpdate.ChargeOnOption]?
        public var description: [String]?
        public var prorationType: [ChargebeeContracts1.Subscriptions.Request.CreateRamp.ItemsToUpdate.ProrationType]?

        public init(
            itemPriceId: [String],
            quantity: [Int32]? = nil,
            quantityInDecimal: [String]? = nil,
            unitPrice: [Int64]? = nil,
            unitPriceInDecimal: [String]? = nil,
            billingCycles: [Int32]? = nil,
            servicePeriodDays: [Int32]? = nil,
            chargeOnEvent: [ChargebeeContracts1.Subscriptions.Request.CreateRamp.ItemsToUpdate.ChargeOnEvent]? = nil,
            chargeOnce: [Bool]? = nil,
            chargeOnOption: [ChargebeeContracts1.Subscriptions.Request.CreateRamp.ItemsToUpdate.ChargeOnOption]? = nil,
            description: [String]? = nil,
            prorationType: [ChargebeeContracts1.Subscriptions.Request.CreateRamp.ItemsToUpdate.ProrationType]? = nil
        ) {
            self.itemPriceId = itemPriceId
            self.quantity = quantity
            self.quantityInDecimal = quantityInDecimal
            self.unitPrice = unitPrice
            self.unitPriceInDecimal = unitPriceInDecimal
            self.billingCycles = billingCycles
            self.servicePeriodDays = servicePeriodDays
            self.chargeOnEvent = chargeOnEvent
            self.chargeOnce = chargeOnce
            self.chargeOnOption = chargeOnOption
            self.description = description
            self.prorationType = prorationType
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request.CreateRamp {
    @Form(keys: .snake)
    public struct ItemTiers: Hashable, Sendable, Form.Coded {
        public var itemPriceId: [String]?
        public var startingUnit: [Int32]?
        public var endingUnit: [Int32]?
        public var price: [Int64]?
        public var startingUnitInDecimal: [String]?
        public var endingUnitInDecimal: [String]?
        public var priceInDecimal: [String]?
        public var pricingType: [ChargebeeContracts1.Subscriptions.Request.CreateRamp.ItemTiers.PricingType]?
        public var packageSize: [Int32]?

        public init(
            itemPriceId: [String]? = nil,
            startingUnit: [Int32]? = nil,
            endingUnit: [Int32]? = nil,
            price: [Int64]? = nil,
            startingUnitInDecimal: [String]? = nil,
            endingUnitInDecimal: [String]? = nil,
            priceInDecimal: [String]? = nil,
            pricingType: [ChargebeeContracts1.Subscriptions.Request.CreateRamp.ItemTiers.PricingType]? = nil,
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

extension ChargebeeContracts1.Subscriptions.Request.CreateRamp {
    @Form(keys: .snake)
    public struct CouponsToAdd: Hashable, Sendable, Form.Coded {
        public var couponId: [String]?
        public var applyTill: [Int64]?

        public init(couponId: [String]? = nil, applyTill: [Int64]? = nil) {
            self.couponId = couponId
            self.applyTill = applyTill
        }
    }
}

extension ChargebeeContracts1.Subscriptions.Request.CreateRamp {
    @Form(keys: .snake)
    public struct DiscountsToAdd: Hashable, Sendable, Form.Coded {
        public var applyOn: [ChargebeeContracts1.Subscriptions.Request.CreateRamp.DiscountsToAdd.ApplyOn]
        public var durationType: [ChargebeeContracts1.Subscriptions.Request.CreateRamp.DiscountsToAdd.DurationType]
        public var percentage: [Double]?
        public var amount: [Int64]?
        public var quantity: [Int32]?
        public var period: [Int32]?
        public var periodUnit: [ChargebeeContracts1.Subscriptions.Request.CreateRamp.DiscountsToAdd.PeriodUnit]?
        public var includedInMrr: [Bool]?
        public var itemPriceId: [String]?
        public var description: [String]?

        public init(
            applyOn: [ChargebeeContracts1.Subscriptions.Request.CreateRamp.DiscountsToAdd.ApplyOn],
            durationType: [ChargebeeContracts1.Subscriptions.Request.CreateRamp.DiscountsToAdd.DurationType],
            percentage: [Double]? = nil,
            amount: [Int64]? = nil,
            quantity: [Int32]? = nil,
            period: [Int32]? = nil,
            periodUnit: [ChargebeeContracts1.Subscriptions.Request.CreateRamp.DiscountsToAdd.PeriodUnit]? = nil,
            includedInMrr: [Bool]? = nil,
            itemPriceId: [String]? = nil,
            description: [String]? = nil
        ) {
            self.applyOn = applyOn
            self.durationType = durationType
            self.percentage = percentage
            self.amount = amount
            self.quantity = quantity
            self.period = period
            self.periodUnit = periodUnit
            self.includedInMrr = includedInMrr
            self.itemPriceId = itemPriceId
            self.description = description
        }
    }
}
