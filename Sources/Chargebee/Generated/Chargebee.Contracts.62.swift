public import Chargebee_Calls_1
public import Chargebee_Contracts_8
public import Coder
public import Decimal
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
        version: Int64,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.MeteredFeatures.Reply.CancelScheduledCreditRateChange {
        try await self.contract.meteredFeatures.cancelScheduledCreditRateChange(
            meteredFeatureId: self.meteredFeatureId,
            ChargebeeContracts8.MeteredFeatures.Request.CancelScheduledCreditRateChangeHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts8.MeteredFeatures.Request.CancelScheduledCreditRateChange(version: version)
        )
    }

    public func updateCreditRate(
        changeOption: ChargebeeContracts8.MeteredFeatures.Request.UpdateCreditRate.ChangeOption,
        effectiveFrom: Int64? = nil,
        conversionModel: ChargebeeContracts8.MeteredFeatures.Request.UpdateCreditRate.ConversionModel? = nil,
        packageSize: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
        creditCost: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
        note: String? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.MeteredFeatures.Reply.UpdateCreditRate {
        try await self.contract.meteredFeatures.updateCreditRate(
            meteredFeatureId: self.meteredFeatureId,
            ChargebeeContracts8.MeteredFeatures.Request.UpdateCreditRateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts8.MeteredFeatures.Request.UpdateCreditRate(
                changeOption: changeOption,
                effectiveFrom: effectiveFrom,
                conversionModel: conversionModel,
                packageSize: packageSize,
                creditCost: creditCost,
                note: note
            )
        )
    }

    public func createCreditRate(
        creditUnitId: String,
        conversionModel: ChargebeeContracts8.MeteredFeatures.Request.CreateCreditRate.ConversionModel,
        creditCost: Coder::Coder.Text<Decimal::Decimal.Format128>,
        packageSize: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
        note: String? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.MeteredFeatures.Reply.CreateCreditRate {
        try await self.contract.meteredFeatures.createCreditRate(
            meteredFeatureId: self.meteredFeatureId,
            ChargebeeContracts8.MeteredFeatures.Request.CreateCreditRateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts8.MeteredFeatures.Request.CreateCreditRate(creditUnitId: creditUnitId, conversionModel: conversionModel, creditCost: creditCost, packageSize: packageSize, note: note)
        )
    }

    public func removeCreditRateOverride(
        subscriptionId: String,
        note: String? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.MeteredFeatures.Reply.RemoveCreditRateOverride {
        try await self.contract.meteredFeatures.removeCreditRateOverride(
            meteredFeatureId: self.meteredFeatureId,
            ChargebeeContracts8.MeteredFeatures.Request.RemoveCreditRateOverrideHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts8.MeteredFeatures.Request.RemoveCreditRateOverride(subscriptionId: subscriptionId, note: note)
        )
    }

    public func setCreditRateOverride(
        subscriptionId: String,
        conversionModel: ChargebeeContracts8.MeteredFeatures.Request.SetCreditRateOverride.ConversionModel,
        creditCost: Coder::Coder.Text<Decimal::Decimal.Format128>,
        packageSize: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
        effectiveFrom: Int64? = nil,
        note: String? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.MeteredFeatures.Reply.SetCreditRateOverride {
        try await self.contract.meteredFeatures.setCreditRateOverride(
            meteredFeatureId: self.meteredFeatureId,
            ChargebeeContracts8.MeteredFeatures.Request.SetCreditRateOverrideHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts8.MeteredFeatures.Request.SetCreditRateOverride(
                subscriptionId: subscriptionId,
                conversionModel: conversionModel,
                creditCost: creditCost,
                packageSize: packageSize,
                effectiveFrom: effectiveFrom,
                note: note
            )
        )
    }

    public func cancelScheduledCreditRateOverrideChange(
        subscriptionId: String,
        version: Int64,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.MeteredFeatures.Reply.CancelScheduledCreditRateOverrideChange {
        try await self.contract.meteredFeatures.cancelScheduledCreditRateOverrideChange(
            meteredFeatureId: self.meteredFeatureId,
            ChargebeeContracts8.MeteredFeatures.Request.CancelScheduledCreditRateOverrideChangeHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts8.MeteredFeatures.Request.CancelScheduledCreditRateOverrideChange(subscriptionId: subscriptionId, version: version)
        )
    }
}
