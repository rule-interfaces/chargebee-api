public import Chargebee_Contracts_8
public import Chargebee_Types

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
        _ headers: ChargebeeContracts8.MeteredFeatures.MeterConfigurations.Remove.Request.CreateHeaders,
        _ request: ChargebeeContracts8.MeteredFeatures.MeterConfigurations.Remove.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.MeteredFeatures.MeterConfigurations.Remove.Reply.Create {
        try await self.contract.meteredFeatures.meterConfigurations.remove.create(meteredFeatureId: self.meteredFeatureId, headers, request)
    }
}
