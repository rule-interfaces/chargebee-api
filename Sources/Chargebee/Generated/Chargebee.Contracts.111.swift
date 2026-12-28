public import Chargebee_Contracts_6
public import Chargebee_Types

extension Chargebee.Path {
    public struct Features: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var features: Chargebee.Path.Features { .init(contract: contract) }
}

extension Chargebee.Path.Features {
    public func list(
        _ query: ChargebeeContracts6.Features.Request.ListQuery,
        _ headers: ChargebeeContracts6.Features.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.Features.Reply.List {
        try await self.contract.features.list(query, headers)
    }

    public func create(
        _ headers: ChargebeeContracts6.Features.Request.CreateHeaders,
        _ request: ChargebeeContracts6.Features.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.Features.Reply.Create {
        try await self.contract.features.create(headers, request)
    }
}
