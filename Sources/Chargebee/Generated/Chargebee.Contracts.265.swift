public import Chargebee_Contracts_8
public import Chargebee_Types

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
        _ query: ChargebeeContracts8.MeteredFeatures.MeterConfigurations.Request.ListQuery,
        _ headers: ChargebeeContracts8.MeteredFeatures.MeterConfigurations.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.MeteredFeatures.MeterConfigurations.Reply.List {
        try await self.contract.meteredFeatures.meterConfigurations.list(meteredFeatureId: self.meteredFeatureId, query, headers)
    }

    public func create(
        _ headers: ChargebeeContracts8.MeteredFeatures.MeterConfigurations.Request.CreateHeaders,
        _ request: ChargebeeContracts8.MeteredFeatures.MeterConfigurations.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.MeteredFeatures.MeterConfigurations.Reply.Create {
        try await self.contract.meteredFeatures.meterConfigurations.create(meteredFeatureId: self.meteredFeatureId, headers, request)
    }
}
