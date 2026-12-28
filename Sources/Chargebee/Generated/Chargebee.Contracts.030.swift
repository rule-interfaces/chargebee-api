public import Chargebee_Contracts_3
public import Chargebee_Types

extension Chargebee.Path {
    public struct CreditNotes: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var creditNotes: Chargebee.Path.CreditNotes { .init(contract: contract) }
}

extension Chargebee.Path.CreditNotes {
    public func list(
        _ query: ChargebeeContracts3.CreditNotes.Request.ListQuery,
        _ headers: ChargebeeContracts3.CreditNotes.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.CreditNotes.Reply.List {
        try await self.contract.creditNotes.list(query, headers)
    }

    public func create(
        _ headers: ChargebeeContracts3.CreditNotes.Request.CreateHeaders,
        _ request: ChargebeeContracts3.CreditNotes.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.CreditNotes.Reply.Create {
        try await self.contract.creditNotes.create(headers, request)
    }
}
