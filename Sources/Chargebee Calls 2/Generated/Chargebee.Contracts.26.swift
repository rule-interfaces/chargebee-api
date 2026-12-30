public import Chargebee_Calls_1
public import Chargebee_Contracts_8
public import Coder
public import Email

extension Chargebee.Path.Batch {
    public struct UsageEvents: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Batch {
    public var usageEvents: Chargebee.Path.Batch.UsageEvents { .init(contract: contract) }
}

extension Chargebee.Path.Batch.UsageEvents {
    public func create(
        events: ChargebeeContracts8.Batch.UsageEvents.Request.Create.Events? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.Batch.UsageEvents.Reply.Create {
        try await self.contract.batch.usageEvents.create(
            ChargebeeContracts8.Batch.UsageEvents.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts8.Batch.UsageEvents.Request.Create(events: events)
        )
    }
}
