public import Chargebee_Calls_1
public import Chargebee_Contracts_7
public import Coder
public import Email

extension Chargebee.Path {
    public struct OmnichannelSubscriptions: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var omnichannelSubscriptions: Chargebee.Path.OmnichannelSubscriptions { .init(contract: contract) }
}

extension Chargebee.Path.OmnichannelSubscriptions {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        source: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.Source? = nil,
        customerId: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.CustomerId? = nil,
        id: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.Id? = nil,
        idAtSource: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.IdAtSource? = nil,
        updatedAt: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.UpdatedAt? = nil,
        purchasedAt: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.PurchasedAt? = nil,
        sortBy: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.SortBy? = nil,
        omnichannelSubscriptionItem: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.OmnichannelSubscriptionItem? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.OmnichannelSubscriptions.Reply.List {
        try await self.contract.omnichannelSubscriptions.list(
            ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery(
                limit: limit,
                offset: offset,
                source: source,
                customerId: customerId,
                id: id,
                idAtSource: idAtSource,
                updatedAt: updatedAt,
                purchasedAt: purchasedAt,
                sortBy: sortBy,
                omnichannelSubscriptionItem: omnichannelSubscriptionItem
            ),
            ChargebeeContracts7.OmnichannelSubscriptions.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
