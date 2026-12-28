public import Chargebee_Contracts_3
public import Chargebee_Types

extension Chargebee.Path {
    public struct Invoices: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var invoices: Chargebee.Path.Invoices { .init(contract: contract) }
}

extension Chargebee.Path.Invoices {
    public func list(
        _ query: ChargebeeContracts3.Invoices.Request.ListQuery,
        _ headers: ChargebeeContracts3.Invoices.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.List {
        try await self.contract.invoices.list(query, headers)
    }
}
