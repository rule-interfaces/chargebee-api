public import Chargebee_Calls_1
public import Chargebee_Contracts_8
public import Coder
public import Email

extension Chargebee.Path {
    public struct LedgerEntries: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var ledgerEntries: Chargebee.Path.LedgerEntries { .init(contract: contract) }
}

extension Chargebee.Path.LedgerEntries {
    public func list(
        subscriptionId: ChargebeeContracts8.LedgerEntries.Request.ListQuery.SubscriptionId,
        unitId: ChargebeeContracts8.LedgerEntries.Request.ListQuery.UnitId,
        limit: Int32? = nil,
        offset: String? = nil,
        createdAt: ChargebeeContracts8.LedgerEntries.Request.ListQuery.CreatedAt? = nil,
        type: ChargebeeContracts8.LedgerEntries.Request.ListQuery.TypeValue? = nil,
        sortBy: ChargebeeContracts8.LedgerEntries.Request.ListQuery.SortBy? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.LedgerEntries.Reply.List {
        try await self.contract.ledgerEntries.list(
            ChargebeeContracts8.LedgerEntries.Request.ListQuery(subscriptionId: subscriptionId, unitId: unitId, limit: limit, offset: offset, createdAt: createdAt, type: type, sortBy: sortBy),
            ChargebeeContracts8.LedgerEntries.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
