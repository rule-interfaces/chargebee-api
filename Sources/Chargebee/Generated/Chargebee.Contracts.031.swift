public import Chargebee_Contracts_3
public import Chargebee_Types

extension Chargebee.Path.CreditNotes {
    public struct ImportCreditNote: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.CreditNotes {
    public var importCreditNote: Chargebee.Path.CreditNotes.ImportCreditNote { .init(contract: contract) }
}

extension Chargebee.Path.CreditNotes.ImportCreditNote {
    public func create(
        _ headers: ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.CreateHeaders,
        _ request: ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.CreditNotes.ImportCreditNote.Reply.Create {
        try await self.contract.creditNotes.importCreditNote.create(headers, request)
    }
}
