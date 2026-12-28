public import Chargebee_Contracts_8
public import Chargebee_Types

extension Chargebee.Path.MeteredFeature {
    public struct CreditRateOverride: Sendable {
        package let contract: ChargebeeContracts.API
        package let meteredFeatureId: String
    }
}

extension Chargebee.Path.MeteredFeature {
    public var creditRateOverride: Chargebee.Path.MeteredFeature.CreditRateOverride { .init(contract: contract, meteredFeatureId: meteredFeatureId) }
}

extension Chargebee.Path.MeteredFeature.CreditRateOverride {
    public func get(
        _ query: ChargebeeContracts8.MeteredFeatures.CreditRateOverride.Request.GetQuery,
        _ headers: ChargebeeContracts8.MeteredFeatures.CreditRateOverride.Request.GetHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.MeteredFeatures.CreditRateOverride.Reply.Get {
        try await self.contract.meteredFeatures.creditRateOverride.get(meteredFeatureId: self.meteredFeatureId, query, headers)
    }
}
