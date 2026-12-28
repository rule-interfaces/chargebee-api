public import Chargebee_Contracts_6
public import Chargebee_Types

extension Chargebee.Path.Feature {
    public struct ItemEntitlements: Sendable {
        package let contract: ChargebeeContracts.API
        package let featureId: String
    }
}

extension Chargebee.Path.Feature {
    public var itemEntitlements: Chargebee.Path.Feature.ItemEntitlements { .init(contract: contract, featureId: featureId) }
}

extension Chargebee.Path.Feature.ItemEntitlements {
    public func list(
        _ query: ChargebeeContracts6.Features.ItemEntitlements.Request.ListQuery,
        _ headers: ChargebeeContracts6.Features.ItemEntitlements.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.Features.ItemEntitlements.Reply.List {
        try await self.contract.features.itemEntitlements.list(featureId: self.featureId, query, headers)
    }

    public func create(
        _ headers: ChargebeeContracts6.Features.ItemEntitlements.Request.CreateHeaders,
        _ request: ChargebeeContracts6.Features.ItemEntitlements.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.Features.ItemEntitlements.Reply.Create {
        try await self.contract.features.itemEntitlements.create(featureId: self.featureId, headers, request)
    }
}
