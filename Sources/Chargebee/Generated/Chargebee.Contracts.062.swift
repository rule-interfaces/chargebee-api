public import Chargebee_Contracts_4
public import Chargebee_Types

extension Chargebee.Path {
    public struct Quotes: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var quotes: Chargebee.Path.Quotes { .init(contract: contract) }
}

extension Chargebee.Path.Quotes {
    public func list(
        _ query: ChargebeeContracts4.Quotes.Request.ListQuery,
        _ headers: ChargebeeContracts4.Quotes.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Quotes.Reply.List {
        try await self.contract.quotes.list(query, headers)
    }
}
