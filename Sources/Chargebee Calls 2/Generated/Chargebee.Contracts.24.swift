public import Chargebee_Calls_1
public import Chargebee_Contracts_7
public import Coder
public import Email
public import JSON

extension Chargebee.Path {
    public struct UsageEvents: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var usageEvents: Chargebee.Path.UsageEvents { .init(contract: contract) }
}

extension Chargebee.Path.UsageEvents {
    public func create(
        deduplicationId: String,
        subscriptionId: String,
        usageTimestamp: Int64,
        properties: Chargebee.Encoded<JSON>,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.UsageEvents.Reply.Create {
        try await self.contract.usageEvents.create(
            ChargebeeContracts7.UsageEvents.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts7.UsageEvents.Request.Create(deduplicationId: deduplicationId, subscriptionId: subscriptionId, usageTimestamp: usageTimestamp, properties: properties)
        )
    }
}
