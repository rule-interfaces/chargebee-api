public import Chargebee_Calls_1
public import Chargebee_Contracts_8
public import Coder
public import Email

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
        limit: Int32? = nil,
        offset: String? = nil,
        id: ChargebeeContracts8.Einvoices.Request.ListQuery.Id? = nil,
        referenceId: ChargebeeContracts8.Einvoices.Request.ListQuery.ReferenceId? = nil,
        updatedAt: ChargebeeContracts8.Einvoices.Request.ListQuery.UpdatedAt? = nil,
        sortBy: ChargebeeContracts8.Einvoices.Request.ListQuery.SortBy? = nil,
        invoiceId: String? = nil,
        creditNoteId: String? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.Einvoices.Reply.List {
        try await self.contract.einvoices.list(
            ChargebeeContracts8.Einvoices.Request.ListQuery(
                limit: limit,
                offset: offset,
                id: id,
                referenceId: referenceId,
                updatedAt: updatedAt,
                sortBy: sortBy,
                invoiceId: invoiceId,
                creditNoteId: creditNoteId
            ),
            ChargebeeContracts8.Einvoices.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
