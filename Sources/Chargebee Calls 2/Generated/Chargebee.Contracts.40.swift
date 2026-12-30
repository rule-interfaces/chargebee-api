public import Chargebee_Calls_1
public import Chargebee_Contracts_8
public import Coder
public import Email

extension Chargebee.Path {
    public struct LedgerAccountBalances: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var ledgerAccountBalances: Chargebee.Path.LedgerAccountBalances { .init(contract: contract) }
}

extension Chargebee.Path.LedgerAccountBalances {
    public func list(
        subscriptionId: ChargebeeContracts8.LedgerAccountBalances.Request.ListQuery.SubscriptionId,
        limit: Int32? = nil,
        offset: String? = nil,
        unitId: ChargebeeContracts8.LedgerAccountBalances.Request.ListQuery.UnitId? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.LedgerAccountBalances.Reply.List {
        try await self.contract.ledgerAccountBalances.list(
            ChargebeeContracts8.LedgerAccountBalances.Request.ListQuery(subscriptionId: subscriptionId, limit: limit, offset: offset, unitId: unitId),
            ChargebeeContracts8.LedgerAccountBalances.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
