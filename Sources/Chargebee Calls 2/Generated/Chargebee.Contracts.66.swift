public import Chargebee_Calls_1
public import Chargebee_Contracts_1
public import Coder
public import Email

extension Chargebee.Path.Subscription {
    public struct CreditRates: Sendable {
        package let contract: ChargebeeContracts.API
        package let subscriptionId: String
    }
}

extension Chargebee.Path.Subscription {
    public var creditRates: Chargebee.Path.Subscription.CreditRates { .init(contract: contract, subscriptionId: subscriptionId) }
}

extension Chargebee.Path.Subscription.CreditRates {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        meteredFeatureId: ChargebeeContracts1.Subscriptions.CreditRates.Request.ListQuery.MeteredFeatureId? = nil,
        creditUnitId: ChargebeeContracts1.Subscriptions.CreditRates.Request.ListQuery.CreditUnitId? = nil,
        status: ChargebeeContracts1.Subscriptions.CreditRates.Request.ListQuery.Status? = nil,
        isOverridden: ChargebeeContracts1.Subscriptions.CreditRates.Request.ListQuery.IsOverridden? = nil,
        sortBy: ChargebeeContracts1.Subscriptions.CreditRates.Request.ListQuery.SortBy? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.CreditRates.Reply.List {
        try await self.contract.subscriptions.creditRates.list(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.CreditRates.Request.ListQuery(
                limit: limit,
                offset: offset,
                meteredFeatureId: meteredFeatureId,
                creditUnitId: creditUnitId,
                status: status,
                isOverridden: isOverridden,
                sortBy: sortBy
            ),
            ChargebeeContracts1.Subscriptions.CreditRates.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
