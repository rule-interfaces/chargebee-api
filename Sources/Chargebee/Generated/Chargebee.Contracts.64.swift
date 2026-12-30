public import Chargebee_Calls_1
public import Chargebee_Contracts_8
public import Coder
public import Email

extension Chargebee.Path.MeteredFeature.MeterConfigurations {
    public struct Remove: Sendable {
        package let contract: ChargebeeContracts.API
        package let meteredFeatureId: String
    }
}

extension Chargebee.Path.MeteredFeature.MeterConfigurations {
    public var remove: Chargebee.Path.MeteredFeature.MeterConfigurations.Remove { .init(contract: contract, meteredFeatureId: meteredFeatureId) }
}

extension Chargebee.Path.MeteredFeature.MeterConfigurations.Remove {
    public func create(
        meterConfigurations: ChargebeeContracts8.MeteredFeatures.MeterConfigurations.Remove.Request.Create.MeterConfigurations? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.MeteredFeatures.MeterConfigurations.Remove.Reply.Create {
        try await self.contract.meteredFeatures.meterConfigurations.remove.create(
            meteredFeatureId: self.meteredFeatureId,
            ChargebeeContracts8.MeteredFeatures.MeterConfigurations.Remove.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts8.MeteredFeatures.MeterConfigurations.Remove.Request.Create(meterConfigurations: meterConfigurations)
        )
    }
}
