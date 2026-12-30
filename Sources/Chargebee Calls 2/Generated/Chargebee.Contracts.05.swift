public import Chargebee_Calls_1
public import Chargebee_Contracts_7
public import Coder
public import Email

extension Chargebee.Path {
    public struct Ramps: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var ramps: Chargebee.Path.Ramps { .init(contract: contract) }
}

extension Chargebee.Path.Ramps {
    public func list(
        subscriptionId: ChargebeeContracts7.Ramps.Request.ListQuery.SubscriptionId,
        limit: Int32? = nil,
        offset: String? = nil,
        includeDeleted: Bool? = nil,
        status: ChargebeeContracts7.Ramps.Request.ListQuery.Status? = nil,
        effectiveFrom: ChargebeeContracts7.Ramps.Request.ListQuery.EffectiveFrom? = nil,
        updatedAt: ChargebeeContracts7.Ramps.Request.ListQuery.UpdatedAt? = nil,
        sortBy: ChargebeeContracts7.Ramps.Request.ListQuery.SortBy? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Ramps.Reply.List {
        try await self.contract.ramps.list(
            ChargebeeContracts7.Ramps.Request.ListQuery(
                subscriptionId: subscriptionId,
                limit: limit,
                offset: offset,
                includeDeleted: includeDeleted,
                status: status,
                effectiveFrom: effectiveFrom,
                updatedAt: updatedAt,
                sortBy: sortBy
            ),
            ChargebeeContracts7.Ramps.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
