public import Chargebee_Contracts_6
public import Chargebee_Types

extension Chargebee.Path {
    public struct CreditUnits: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var creditUnits: Chargebee.Path.CreditUnits { .init(contract: contract) }
}

extension Chargebee.Path.CreditUnits {
    public func list(
        _ query: ChargebeeContracts6.CreditUnits.Request.ListQuery,
        _ headers: ChargebeeContracts6.CreditUnits.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.CreditUnits.Reply.List {
        try await self.contract.creditUnits.list(query, headers)
    }

    public func create(
        _ headers: ChargebeeContracts6.CreditUnits.Request.CreateHeaders,
        _ request: ChargebeeContracts6.CreditUnits.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.CreditUnits.Reply.Create {
        try await self.contract.creditUnits.create(headers, request)
    }
}
