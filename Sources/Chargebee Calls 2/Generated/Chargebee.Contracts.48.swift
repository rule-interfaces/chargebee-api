public import Chargebee_Calls_1
public import Chargebee_Contracts_8
public import Coder
public import Email

extension Chargebee.Path {
    public struct GrantBlocks: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var grantBlocks: Chargebee.Path.GrantBlocks { .init(contract: contract) }
}

extension Chargebee.Path.GrantBlocks {
    public func list(
        subscriptionId: ChargebeeContracts8.GrantBlocks.Request.ListQuery.SubscriptionId,
        limit: Int32? = nil,
        offset: String? = nil,
        unitId: ChargebeeContracts8.GrantBlocks.Request.ListQuery.UnitId? = nil,
        accountType: ChargebeeContracts8.GrantBlocks.Request.ListQuery.AccountType? = nil,
        effectiveFrom: ChargebeeContracts8.GrantBlocks.Request.ListQuery.EffectiveFrom? = nil,
        expiresAt: ChargebeeContracts8.GrantBlocks.Request.ListQuery.ExpiresAt? = nil,
        createdAt: ChargebeeContracts8.GrantBlocks.Request.ListQuery.CreatedAt? = nil,
        sortBy: ChargebeeContracts8.GrantBlocks.Request.ListQuery.SortBy? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.GrantBlocks.Reply.List {
        try await self.contract.grantBlocks.list(
            ChargebeeContracts8.GrantBlocks.Request.ListQuery(
                subscriptionId: subscriptionId,
                limit: limit,
                offset: offset,
                unitId: unitId,
                accountType: accountType,
                effectiveFrom: effectiveFrom,
                expiresAt: expiresAt,
                createdAt: createdAt,
                sortBy: sortBy
            ),
            ChargebeeContracts8.GrantBlocks.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
