public import Chargebee_Calls_1
public import Chargebee_Contracts_1
public import Coder
public import Email

extension Chargebee.Path.Subscription {
    public struct ApplicableAlerts: Sendable {
        package let contract: ChargebeeContracts.API
        package let subscriptionId: String
    }
}

extension Chargebee.Path.Subscription {
    public var applicableAlerts: Chargebee.Path.Subscription.ApplicableAlerts { .init(contract: contract, subscriptionId: subscriptionId) }
}

extension Chargebee.Path.Subscription.ApplicableAlerts {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        status: ChargebeeContracts1.Subscriptions.ApplicableAlerts.Request.ListQuery.Status? = nil,
        type: ChargebeeContracts1.Subscriptions.ApplicableAlerts.Request.ListQuery.TypeValue? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.ApplicableAlerts.Reply.List {
        try await self.contract.subscriptions.applicableAlerts.list(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.ApplicableAlerts.Request.ListQuery(limit: limit, offset: offset, status: status, type: type),
            ChargebeeContracts1.Subscriptions.ApplicableAlerts.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
