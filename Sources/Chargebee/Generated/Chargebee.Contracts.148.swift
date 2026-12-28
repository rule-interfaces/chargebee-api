public import Chargebee_Contracts_8
public import Chargebee_Types

extension Chargebee.Path {
    public struct Einvoices: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var einvoices: Chargebee.Path.Einvoices { .init(contract: contract) }
}

extension Chargebee.Path.Einvoices {
    public func list(
        _ query: ChargebeeContracts8.Einvoices.Request.ListQuery,
        _ headers: ChargebeeContracts8.Einvoices.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.Einvoices.Reply.List {
        try await self.contract.einvoices.list(query, headers)
    }
}
