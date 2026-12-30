public import Chargebee_Calls_1
public import Chargebee_Contracts_8
public import Coder
public import Email

extension Chargebee.Path {
    public struct LedgerOperations: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var ledgerOperations: Chargebee.Path.LedgerOperations { .init(contract: contract) }
}

extension Chargebee.Path.LedgerOperations {
    public func list(
        subscriptionId: ChargebeeContracts8.LedgerOperations.Request.ListQuery.SubscriptionId,
        limit: Int32? = nil,
        offset: String? = nil,
        unitId: ChargebeeContracts8.LedgerOperations.Request.ListQuery.UnitId? = nil,
        createdAt: ChargebeeContracts8.LedgerOperations.Request.ListQuery.CreatedAt? = nil,
        type: ChargebeeContracts8.LedgerOperations.Request.ListQuery.TypeValue? = nil,
        sortBy: ChargebeeContracts8.LedgerOperations.Request.ListQuery.SortBy? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.LedgerOperations.Reply.List {
        try await self.contract.ledgerOperations.list(
            ChargebeeContracts8.LedgerOperations.Request.ListQuery(subscriptionId: subscriptionId, limit: limit, offset: offset, unitId: unitId, createdAt: createdAt, type: type, sortBy: sortBy),
            ChargebeeContracts8.LedgerOperations.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
