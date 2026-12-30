public import Chargebee_Contracts_5
public import Coder
public import Email

extension Chargebee.Path {
    public struct Events: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var events: Chargebee.Path.Events { .init(contract: contract) }
}

extension Chargebee.Path.Events {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        id: ChargebeeContracts5.Events.Request.ListQuery.Id? = nil,
        webhookStatus: ChargebeeContracts5.Events.Request.ListQuery.WebhookStatus? = nil,
        eventType: ChargebeeContracts5.Events.Request.ListQuery.EventType? = nil,
        source: ChargebeeContracts5.Events.Request.ListQuery.Source? = nil,
        occurredAt: ChargebeeContracts5.Events.Request.ListQuery.OccurredAt? = nil,
        sortBy: ChargebeeContracts5.Events.Request.ListQuery.SortBy? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Events.Reply.List {
        try await self.contract.events.list(
            ChargebeeContracts5.Events.Request.ListQuery(
                limit: limit,
                offset: offset,
                id: id,
                webhookStatus: webhookStatus,
                eventType: eventType,
                source: source,
                occurredAt: occurredAt,
                sortBy: sortBy
            ),
            ChargebeeContracts5.Events.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
