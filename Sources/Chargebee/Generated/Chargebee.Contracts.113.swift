public import Chargebee_Contracts_7
public import Chargebee_Types

extension Chargebee.Path {
    public struct Entitlements: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var entitlements: Chargebee.Path.Entitlements { .init(contract: contract) }
}

extension Chargebee.Path.Entitlements {
    public func list(
        _ query: ChargebeeContracts7.Entitlements.Request.ListQuery,
        _ headers: ChargebeeContracts7.Entitlements.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Entitlements.Reply.List {
        try await self.contract.entitlements.list(query, headers)
    }

    public func create(
        _ headers: ChargebeeContracts7.Entitlements.Request.CreateHeaders,
        _ request: ChargebeeContracts7.Entitlements.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Entitlements.Reply.Create {
        try await self.contract.entitlements.create(headers, request)
    }
}
