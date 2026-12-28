public import Chargebee_Contracts_1
public import Chargebee_Types
public import Coder
public import Email

extension Chargebee.Path {
    public struct Subscription: Sendable {
        package let contract: ChargebeeContracts.API
        package let subscriptionId: String
    }
}

extension Chargebee.Path {
    public func subscription(_ subscriptionId: String) -> Chargebee.Path.Subscription { .init(contract: contract, subscriptionId: subscriptionId) }
}

extension Chargebee.Path.Subscription {
    public func removeAdvanceInvoiceSchedule(
        _ headers: ChargebeeContracts1.Subscriptions.Request.RemoveAdvanceInvoiceScheduleHeaders,
        _ request: ChargebeeContracts1.Subscriptions.Request.RemoveAdvanceInvoiceSchedule
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.RemoveAdvanceInvoiceSchedule {
        try await self.contract.subscriptions.removeAdvanceInvoiceSchedule(subscriptionId: self.subscriptionId, headers, request)
    }

    public func updateForItems(
        _ headers: ChargebeeContracts1.Subscriptions.Request.UpdateForItemsHeaders,
        _ request: ChargebeeContracts1.Subscriptions.Request.UpdateForItems
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.UpdateForItems {
        try await self.contract.subscriptions.updateForItems(subscriptionId: self.subscriptionId, headers, request)
    }

    public func removeCoupons(
        _ headers: ChargebeeContracts1.Subscriptions.Request.RemoveCouponsHeaders,
        _ request: ChargebeeContracts1.Subscriptions.Request.RemoveCoupons
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.RemoveCoupons {
        try await self.contract.subscriptions.removeCoupons(subscriptionId: self.subscriptionId, headers, request)
    }

    public func resume(
        _ headers: ChargebeeContracts1.Subscriptions.Request.ResumeHeaders,
        _ request: ChargebeeContracts1.Subscriptions.Request.Resume
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.Resume {
        try await self.contract.subscriptions.resume(subscriptionId: self.subscriptionId, headers, request)
    }

    public func cancelForItems(
        _ headers: ChargebeeContracts1.Subscriptions.Request.CancelForItemsHeaders,
        _ request: ChargebeeContracts1.Subscriptions.Request.CancelForItems
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.CancelForItems {
        try await self.contract.subscriptions.cancelForItems(subscriptionId: self.subscriptionId, headers, request)
    }

    public func regenerateInvoice(
        _ headers: ChargebeeContracts1.Subscriptions.Request.RegenerateInvoiceHeaders,
        _ request: ChargebeeContracts1.Subscriptions.Request.RegenerateInvoice
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.RegenerateInvoice {
        try await self.contract.subscriptions.regenerateInvoice(subscriptionId: self.subscriptionId, headers, request)
    }

    public func move(
        _ headers: ChargebeeContracts1.Subscriptions.Request.MoveHeaders,
        _ request: ChargebeeContracts1.Subscriptions.Request.Move
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.Move {
        try await self.contract.subscriptions.move(subscriptionId: self.subscriptionId, headers, request)
    }

    public func removeScheduledCancellation(
        _ headers: ChargebeeContracts1.Subscriptions.Request.RemoveScheduledCancellationHeaders,
        _ request: ChargebeeContracts1.Subscriptions.Request.RemoveScheduledCancellation
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.RemoveScheduledCancellation {
        try await self.contract.subscriptions.removeScheduledCancellation(subscriptionId: self.subscriptionId, headers, request)
    }

    public func reactivate(
        _ headers: ChargebeeContracts1.Subscriptions.Request.ReactivateHeaders,
        _ request: ChargebeeContracts1.Subscriptions.Request.Reactivate
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.Reactivate {
        try await self.contract.subscriptions.reactivate(subscriptionId: self.subscriptionId, headers, request)
    }

    public func chargeFutureRenewals(
        _ headers: ChargebeeContracts1.Subscriptions.Request.ChargeFutureRenewalsHeaders,
        _ request: ChargebeeContracts1.Subscriptions.Request.ChargeFutureRenewals
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.ChargeFutureRenewals {
        try await self.contract.subscriptions.chargeFutureRenewals(subscriptionId: self.subscriptionId, headers, request)
    }

    public func addChargeAtTermEnd(
        _ headers: ChargebeeContracts1.Subscriptions.Request.AddChargeAtTermEndHeaders,
        _ request: ChargebeeContracts1.Subscriptions.Request.AddChargeAtTermEnd
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.AddChargeAtTermEnd {
        try await self.contract.subscriptions.addChargeAtTermEnd(subscriptionId: self.subscriptionId, headers, request)
    }

    public func removeScheduledChanges(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.RemoveScheduledChanges {
        try await self.contract.subscriptions.removeScheduledChanges(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.Request.RemoveScheduledChangesHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func changeTermEnd(
        _ headers: ChargebeeContracts1.Subscriptions.Request.ChangeTermEndHeaders,
        _ request: ChargebeeContracts1.Subscriptions.Request.ChangeTermEnd
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.ChangeTermEnd {
        try await self.contract.subscriptions.changeTermEnd(subscriptionId: self.subscriptionId, headers, request)
    }

    public func delete(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.Delete {
        try await self.contract.subscriptions.delete(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.Request.DeleteHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func importUnbilledCharges(
        _ headers: ChargebeeContracts1.Subscriptions.Request.ImportUnbilledChargesHeaders,
        _ request: ChargebeeContracts1.Subscriptions.Request.ImportUnbilledCharges
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.ImportUnbilledCharges {
        try await self.contract.subscriptions.importUnbilledCharges(subscriptionId: self.subscriptionId, headers, request)
    }

    public func removeScheduledResumption(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.RemoveScheduledResumption {
        try await self.contract.subscriptions.removeScheduledResumption(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.Request.RemoveScheduledResumptionHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.Get {
        try await self.contract.subscriptions.get(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func importContractTerm(
        _ headers: ChargebeeContracts1.Subscriptions.Request.ImportContractTermHeaders,
        _ request: ChargebeeContracts1.Subscriptions.Request.ImportContractTerm
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.ImportContractTerm {
        try await self.contract.subscriptions.importContractTerm(subscriptionId: self.subscriptionId, headers, request)
    }

    public func overrideBillingProfile(
        _ headers: ChargebeeContracts1.Subscriptions.Request.OverrideBillingProfileHeaders,
        _ request: ChargebeeContracts1.Subscriptions.Request.OverrideBillingProfile
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.OverrideBillingProfile {
        try await self.contract.subscriptions.overrideBillingProfile(subscriptionId: self.subscriptionId, headers, request)
    }

    public func removeScheduledPause(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.RemoveScheduledPause {
        try await self.contract.subscriptions.removeScheduledPause(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.Request.RemoveScheduledPauseHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func editAdvanceInvoiceSchedule(
        _ headers: ChargebeeContracts1.Subscriptions.Request.EditAdvanceInvoiceScheduleHeaders,
        _ request: ChargebeeContracts1.Subscriptions.Request.EditAdvanceInvoiceSchedule
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.EditAdvanceInvoiceSchedule {
        try await self.contract.subscriptions.editAdvanceInvoiceSchedule(subscriptionId: self.subscriptionId, headers, request)
    }

    public func pause(
        _ headers: ChargebeeContracts1.Subscriptions.Request.PauseHeaders,
        _ request: ChargebeeContracts1.Subscriptions.Request.Pause
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.Pause {
        try await self.contract.subscriptions.pause(subscriptionId: self.subscriptionId, headers, request)
    }

    public func updateScheduledChanges(
        _ headers: ChargebeeContracts1.Subscriptions.Request.UpdateScheduledChangesHeaders,
        _ request: ChargebeeContracts1.Subscriptions.Request.UpdateScheduledChanges
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.UpdateScheduledChanges {
        try await self.contract.subscriptions.updateScheduledChanges(subscriptionId: self.subscriptionId, headers, request)
    }

    public func cancelSubscriptionForItemsEstimate(
        _ headers: ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimateHeaders,
        _ request: ChargebeeContracts1.Subscriptions.Request.CancelSubscriptionForItemsEstimate
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.CancelSubscriptionForItemsEstimate {
        try await self.contract.subscriptions.cancelSubscriptionForItemsEstimate(subscriptionId: self.subscriptionId, headers, request)
    }

    public func resumeSubscriptionEstimate(
        _ headers: ChargebeeContracts1.Subscriptions.Request.ResumeSubscriptionEstimateHeaders,
        _ request: ChargebeeContracts1.Subscriptions.Request.ResumeSubscriptionEstimate
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.ResumeSubscriptionEstimate {
        try await self.contract.subscriptions.resumeSubscriptionEstimate(subscriptionId: self.subscriptionId, headers, request)
    }

    public func regenerateInvoiceEstimate(
        _ headers: ChargebeeContracts1.Subscriptions.Request.RegenerateInvoiceEstimateHeaders,
        _ request: ChargebeeContracts1.Subscriptions.Request.RegenerateInvoiceEstimate
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.RegenerateInvoiceEstimate {
        try await self.contract.subscriptions.regenerateInvoiceEstimate(subscriptionId: self.subscriptionId, headers, request)
    }

    public func changeTermEndEstimate(
        _ headers: ChargebeeContracts1.Subscriptions.Request.ChangeTermEndEstimateHeaders,
        _ request: ChargebeeContracts1.Subscriptions.Request.ChangeTermEndEstimate
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.ChangeTermEndEstimate {
        try await self.contract.subscriptions.changeTermEndEstimate(subscriptionId: self.subscriptionId, headers, request)
    }

    public func pauseSubscriptionEstimate(
        _ headers: ChargebeeContracts1.Subscriptions.Request.PauseSubscriptionEstimateHeaders,
        _ request: ChargebeeContracts1.Subscriptions.Request.PauseSubscriptionEstimate
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.PauseSubscriptionEstimate {
        try await self.contract.subscriptions.pauseSubscriptionEstimate(subscriptionId: self.subscriptionId, headers, request)
    }

    public func advanceInvoiceEstimate(
        _ headers: ChargebeeContracts1.Subscriptions.Request.AdvanceInvoiceEstimateHeaders,
        _ request: ChargebeeContracts1.Subscriptions.Request.AdvanceInvoiceEstimate
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.AdvanceInvoiceEstimate {
        try await self.contract.subscriptions.advanceInvoiceEstimate(subscriptionId: self.subscriptionId, headers, request)
    }

    public func deleteUsage(
        _ headers: ChargebeeContracts1.Subscriptions.Request.DeleteUsageHeaders,
        _ request: ChargebeeContracts1.Subscriptions.Request.DeleteUsage
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.DeleteUsage {
        try await self.contract.subscriptions.deleteUsage(subscriptionId: self.subscriptionId, headers, request)
    }

    public func createRamp(
        _ headers: ChargebeeContracts1.Subscriptions.Request.CreateRampHeaders,
        _ request: ChargebeeContracts1.Subscriptions.Request.CreateRamp
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.CreateRamp {
        try await self.contract.subscriptions.createRamp(subscriptionId: self.subscriptionId, headers, request)
    }
}
