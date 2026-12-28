public import Chargebee_Contracts_8
public import Chargebee_Types

extension Chargebee.Path {
    public struct MeteredFeatures: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var meteredFeatures: Chargebee.Path.MeteredFeatures { .init(contract: contract) }
}

extension Chargebee.Path.MeteredFeatures {
    public func create(
        _ headers: ChargebeeContracts8.MeteredFeatures.Request.CreateHeaders,
        _ request: ChargebeeContracts8.MeteredFeatures.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.MeteredFeatures.Reply.Create {
        try await self.contract.meteredFeatures.create(headers, request)
    }
}
