public import Chargebee_Contracts_5
public import Chargebee_Types

extension Chargebee.Path.Exports {
    public struct Invoices: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Exports {
    public var invoices: Chargebee.Path.Exports.Invoices { .init(contract: contract) }
}

extension Chargebee.Path.Exports.Invoices {
    public func create(
        _ headers: ChargebeeContracts5.Exports.Invoices.Request.CreateHeaders,
        _ request: ChargebeeContracts5.Exports.Invoices.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.Invoices.Reply.Create {
        try await self.contract.exports.invoices.create(headers, request)
    }
}
