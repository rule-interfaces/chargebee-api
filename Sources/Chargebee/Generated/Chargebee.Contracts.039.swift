public import Chargebee_Contracts_4
public import Chargebee_Types

extension Chargebee.Path {
    public struct Transactions: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var transactions: Chargebee.Path.Transactions { .init(contract: contract) }
}

extension Chargebee.Path.Transactions {
    public func list(
        _ query: ChargebeeContracts4.Transactions.Request.ListQuery,
        _ headers: ChargebeeContracts4.Transactions.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Transactions.Reply.List {
        try await self.contract.transactions.list(query, headers)
    }
}
