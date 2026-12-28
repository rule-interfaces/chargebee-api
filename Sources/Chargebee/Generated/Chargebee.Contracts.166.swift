public import Chargebee_Contracts_8
public import Chargebee_Types

extension Chargebee.Path {
    public struct GrantBlocks: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var grantBlocks: Chargebee.Path.GrantBlocks { .init(contract: contract) }
}

extension Chargebee.Path.GrantBlocks {
    public func list(
        _ query: ChargebeeContracts8.GrantBlocks.Request.ListQuery,
        _ headers: ChargebeeContracts8.GrantBlocks.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.GrantBlocks.Reply.List {
        try await self.contract.grantBlocks.list(query, headers)
    }
}
