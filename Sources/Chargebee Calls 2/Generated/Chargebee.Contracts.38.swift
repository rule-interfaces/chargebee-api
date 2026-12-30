public import Chargebee_Calls_1
public import Chargebee_Contracts_8
public import Coder
public import Email

extension Chargebee.Path {
    public struct Alerts: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var alerts: Chargebee.Path.Alerts { .init(contract: contract) }
}

extension Chargebee.Path.Alerts {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        id: ChargebeeContracts8.Alerts.Request.ListQuery.Id? = nil,
        type: ChargebeeContracts8.Alerts.Request.ListQuery.TypeValue? = nil,
        subscriptionId: ChargebeeContracts8.Alerts.Request.ListQuery.SubscriptionId? = nil,
        status: ChargebeeContracts8.Alerts.Request.ListQuery.Status? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.Alerts.Reply.List {
        try await self.contract.alerts.list(
            ChargebeeContracts8.Alerts.Request.ListQuery(limit: limit, offset: offset, id: id, type: type, subscriptionId: subscriptionId, status: status),
            ChargebeeContracts8.Alerts.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func create(
        type: ChargebeeContracts8.Alerts.Request.Create.TypeValue,
        name: String,
        description: String? = nil,
        meteredFeatureId: String? = nil,
        currencyCode: String? = nil,
        unitId: String? = nil,
        subscriptionId: String? = nil,
        meta: String? = nil,
        threshold: ChargebeeContracts8.Alerts.Request.Create.Threshold? = nil,
        filterConditions: ChargebeeContracts8.Alerts.Request.Create.FilterConditions? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.Alerts.Reply.Create {
        try await self.contract.alerts.create(
            ChargebeeContracts8.Alerts.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts8.Alerts.Request.Create(
                type: type,
                name: name,
                description: description,
                meteredFeatureId: meteredFeatureId,
                currencyCode: currencyCode,
                unitId: unitId,
                subscriptionId: subscriptionId,
                meta: meta,
                threshold: threshold,
                filterConditions: filterConditions
            )
        )
    }
}
