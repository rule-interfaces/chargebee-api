public import Chargebee_Contracts_5
public import Chargebee_Types

extension Chargebee.Path {
    public struct Usages: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var usages: Chargebee.Path.Usages { .init(contract: contract) }
}

extension Chargebee.Path.Usages {
    public func list(
        _ query: ChargebeeContracts5.Usages.Request.ListQuery,
        _ headers: ChargebeeContracts5.Usages.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Usages.Reply.List {
        try await self.contract.usages.list(query, headers)
    }
}
