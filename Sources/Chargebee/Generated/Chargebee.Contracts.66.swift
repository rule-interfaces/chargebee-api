public import Chargebee_Calls_1
public import Chargebee_Contracts_8
public import Coder
public import Email

extension Chargebee.Path.MeteredFeature {
    public struct CreditRate: Sendable {
        package let contract: ChargebeeContracts.API
        package let meteredFeatureId: String
    }
}

extension Chargebee.Path.MeteredFeature {
    public var creditRate: Chargebee.Path.MeteredFeature.CreditRate { .init(contract: contract, meteredFeatureId: meteredFeatureId) }
}

extension Chargebee.Path.MeteredFeature.CreditRate {
    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.MeteredFeatures.CreditRate.Reply.Get {
        try await self.contract.meteredFeatures.creditRate.get(
            meteredFeatureId: self.meteredFeatureId,
            ChargebeeContracts8.MeteredFeatures.CreditRate.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
