public import Chargebee_Contracts_8
public import Chargebee_Types

extension Chargebee.Path.MeteredFeature {
    public struct CreditRateVersions: Sendable {
        package let contract: ChargebeeContracts.API
        package let meteredFeatureId: String
    }
}

extension Chargebee.Path.MeteredFeature {
    public var creditRateVersions: Chargebee.Path.MeteredFeature.CreditRateVersions { .init(contract: contract, meteredFeatureId: meteredFeatureId) }
}

extension Chargebee.Path.MeteredFeature.CreditRateVersions {
    public func list(
        _ query: ChargebeeContracts8.MeteredFeatures.CreditRateVersions.Request.ListQuery,
        _ headers: ChargebeeContracts8.MeteredFeatures.CreditRateVersions.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.MeteredFeatures.CreditRateVersions.Reply.List {
        try await self.contract.meteredFeatures.creditRateVersions.list(meteredFeatureId: self.meteredFeatureId, query, headers)
    }
}
