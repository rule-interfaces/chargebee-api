public import Chargebee_Contracts_7
public import Chargebee_Types

extension Chargebee.Path.Currencies {
    public struct List: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Currencies {
    public var list: Chargebee.Path.Currencies.List { .init(contract: contract) }
}

extension Chargebee.Path.Currencies.List {
    public func get(
        _ query: ChargebeeContracts7.Currencies.List.Request.GetQuery,
        _ headers: ChargebeeContracts7.Currencies.List.Request.GetHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Currencies.List.Reply.Get {
        try await self.contract.currencies.list.get(query, headers)
    }
}
