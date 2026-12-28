public import Chargebee_Contracts_3
public import Chargebee_Types

extension Chargebee.Path {
    public struct UnbilledCharges: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var unbilledCharges: Chargebee.Path.UnbilledCharges { .init(contract: contract) }
}

extension Chargebee.Path.UnbilledCharges {
    public func list(
        _ query: ChargebeeContracts3.UnbilledCharges.Request.ListQuery,
        _ headers: ChargebeeContracts3.UnbilledCharges.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.UnbilledCharges.Reply.List {
        try await self.contract.unbilledCharges.list(query, headers)
    }

    public func create(
        _ headers: ChargebeeContracts3.UnbilledCharges.Request.CreateHeaders,
        _ request: ChargebeeContracts3.UnbilledCharges.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.UnbilledCharges.Reply.Create {
        try await self.contract.unbilledCharges.create(headers, request)
    }
}
