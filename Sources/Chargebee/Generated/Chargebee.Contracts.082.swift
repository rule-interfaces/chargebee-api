public import Chargebee_Contracts_5
public import Chargebee_Types

extension Chargebee.Path.Exports {
    public struct Transactions: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Exports {
    public var transactions: Chargebee.Path.Exports.Transactions { .init(contract: contract) }
}

extension Chargebee.Path.Exports.Transactions {
    public func create(
        _ headers: ChargebeeContracts5.Exports.Transactions.Request.CreateHeaders,
        _ request: ChargebeeContracts5.Exports.Transactions.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.Transactions.Reply.Create {
        try await self.contract.exports.transactions.create(headers, request)
    }
}
