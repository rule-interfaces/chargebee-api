public import Chargebee_Contracts_5
public import Chargebee_Types

extension Chargebee.Path.Exports {
    public struct Customers: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Exports {
    public var customers: Chargebee.Path.Exports.Customers { .init(contract: contract) }
}

extension Chargebee.Path.Exports.Customers {
    public func create(
        _ headers: ChargebeeContracts5.Exports.Customers.Request.CreateHeaders,
        _ request: ChargebeeContracts5.Exports.Customers.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.Customers.Reply.Create {
        try await self.contract.exports.customers.create(headers, request)
    }
}
