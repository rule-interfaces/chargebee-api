public import Chargebee_Calls_1
public import Chargebee_Contracts_8
public import Coder
public import Email

extension Chargebee.Path.MeteredFeature {
    public struct MeterConfigurations: Sendable {
        package let contract: ChargebeeContracts.API
        package let meteredFeatureId: String
    }
}

extension Chargebee.Path.MeteredFeature {
    public var meterConfigurations: Chargebee.Path.MeteredFeature.MeterConfigurations { .init(contract: contract, meteredFeatureId: meteredFeatureId) }
}

extension Chargebee.Path.MeteredFeature.MeterConfigurations {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.MeteredFeatures.MeterConfigurations.Reply.List {
        try await self.contract.meteredFeatures.meterConfigurations.list(
            meteredFeatureId: self.meteredFeatureId,
            ChargebeeContracts8.MeteredFeatures.MeterConfigurations.Request.ListQuery(limit: limit, offset: offset),
            ChargebeeContracts8.MeteredFeatures.MeterConfigurations.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func create(
        meterConfigurations: ChargebeeContracts8.MeteredFeatures.MeterConfigurations.Request.Create.MeterConfigurations? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.MeteredFeatures.MeterConfigurations.Reply.Create {
        try await self.contract.meteredFeatures.meterConfigurations.create(
            meteredFeatureId: self.meteredFeatureId,
            ChargebeeContracts8.MeteredFeatures.MeterConfigurations.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts8.MeteredFeatures.MeterConfigurations.Request.Create(meterConfigurations: meterConfigurations)
        )
    }
}
