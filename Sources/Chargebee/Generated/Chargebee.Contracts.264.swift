public import Chargebee_Contracts_8
public import Chargebee_Types
public import Coder
public import Email

extension Chargebee.Path {
    public struct MeteredFeature: Sendable {
        package let contract: ChargebeeContracts.API
        package let meteredFeatureId: String
    }
}

extension Chargebee.Path {
    public func meteredFeature(_ meteredFeatureId: String) -> Chargebee.Path.MeteredFeature { .init(contract: contract, meteredFeatureId: meteredFeatureId) }
}

extension Chargebee.Path.MeteredFeature {
    public func reactivateCommand(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.MeteredFeatures.Reply.ReactivateCommand {
        try await self.contract.meteredFeatures.reactivateCommand(
            meteredFeatureId: self.meteredFeatureId,
            ChargebeeContracts8.MeteredFeatures.Request.ReactivateCommandHeaders(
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

    public func delete(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.MeteredFeatures.Reply.Delete {
        try await self.contract.meteredFeatures.delete(
            meteredFeatureId: self.meteredFeatureId,
            ChargebeeContracts8.MeteredFeatures.Request.DeleteHeaders(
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

    public func archiveCommand(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.MeteredFeatures.Reply.ArchiveCommand {
        try await self.contract.meteredFeatures.archiveCommand(
            meteredFeatureId: self.meteredFeatureId,
            ChargebeeContracts8.MeteredFeatures.Request.ArchiveCommandHeaders(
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

    public func cancelScheduledCreditRateChange(
        _ headers: ChargebeeContracts8.MeteredFeatures.Request.CancelScheduledCreditRateChangeHeaders,
        _ request: ChargebeeContracts8.MeteredFeatures.Request.CancelScheduledCreditRateChange
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.MeteredFeatures.Reply.CancelScheduledCreditRateChange {
        try await self.contract.meteredFeatures.cancelScheduledCreditRateChange(meteredFeatureId: self.meteredFeatureId, headers, request)
    }

    public func updateCreditRate(
        _ headers: ChargebeeContracts8.MeteredFeatures.Request.UpdateCreditRateHeaders,
        _ request: ChargebeeContracts8.MeteredFeatures.Request.UpdateCreditRate
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.MeteredFeatures.Reply.UpdateCreditRate {
        try await self.contract.meteredFeatures.updateCreditRate(meteredFeatureId: self.meteredFeatureId, headers, request)
    }

    public func createCreditRate(
        _ headers: ChargebeeContracts8.MeteredFeatures.Request.CreateCreditRateHeaders,
        _ request: ChargebeeContracts8.MeteredFeatures.Request.CreateCreditRate
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.MeteredFeatures.Reply.CreateCreditRate {
        try await self.contract.meteredFeatures.createCreditRate(meteredFeatureId: self.meteredFeatureId, headers, request)
    }

    public func removeCreditRateOverride(
        _ headers: ChargebeeContracts8.MeteredFeatures.Request.RemoveCreditRateOverrideHeaders,
        _ request: ChargebeeContracts8.MeteredFeatures.Request.RemoveCreditRateOverride
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.MeteredFeatures.Reply.RemoveCreditRateOverride {
        try await self.contract.meteredFeatures.removeCreditRateOverride(meteredFeatureId: self.meteredFeatureId, headers, request)
    }

    public func setCreditRateOverride(
        _ headers: ChargebeeContracts8.MeteredFeatures.Request.SetCreditRateOverrideHeaders,
        _ request: ChargebeeContracts8.MeteredFeatures.Request.SetCreditRateOverride
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.MeteredFeatures.Reply.SetCreditRateOverride {
        try await self.contract.meteredFeatures.setCreditRateOverride(meteredFeatureId: self.meteredFeatureId, headers, request)
    }

    public func cancelScheduledCreditRateOverrideChange(
        _ headers: ChargebeeContracts8.MeteredFeatures.Request.CancelScheduledCreditRateOverrideChangeHeaders,
        _ request: ChargebeeContracts8.MeteredFeatures.Request.CancelScheduledCreditRateOverrideChange
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.MeteredFeatures.Reply.CancelScheduledCreditRateOverrideChange {
        try await self.contract.meteredFeatures.cancelScheduledCreditRateOverrideChange(meteredFeatureId: self.meteredFeatureId, headers, request)
    }
}
