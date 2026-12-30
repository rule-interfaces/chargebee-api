public import Chargebee_Calls_1
public import Chargebee_Contracts_8
public import Coder
public import Email

extension Chargebee.Path {
    public struct WebhookEndpoint: Sendable {
        package let contract: ChargebeeContracts.API
        package let webhookEndpointId: String
    }
}

extension Chargebee.Path {
    public func webhookEndpoint(_ webhookEndpointId: String) -> Chargebee.Path.WebhookEndpoint { .init(contract: contract, webhookEndpointId: webhookEndpointId) }
}

extension Chargebee.Path.WebhookEndpoint {
    public func delete(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.WebhookEndpoints.Reply.Delete {
        try await self.contract.webhookEndpoints.delete(
            webhookEndpointId: self.webhookEndpointId,
            ChargebeeContracts8.WebhookEndpoints.Request.DeleteHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.WebhookEndpoints.Reply.Get {
        try await self.contract.webhookEndpoints.get(
            webhookEndpointId: self.webhookEndpointId,
            ChargebeeContracts8.WebhookEndpoints.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func update(
        name: String? = nil,
        apiVersion: ChargebeeContracts8.WebhookEndpoints.Request.Update.ApiVersion? = nil,
        url: String? = nil,
        primaryUrl: Bool? = nil,
        sendCardResource: Bool? = nil,
        basicAuthPassword: String? = nil,
        basicAuthUsername: String? = nil,
        disabled: Bool? = nil,
        enabledEvents: [ChargebeeContracts8.WebhookEndpoints.Request.Update.EnabledEvents]? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.WebhookEndpoints.Reply.Update {
        try await self.contract.webhookEndpoints.update(
            webhookEndpointId: self.webhookEndpointId,
            ChargebeeContracts8.WebhookEndpoints.Request.UpdateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts8.WebhookEndpoints.Request.Update(
                name: name,
                apiVersion: apiVersion,
                url: url,
                primaryUrl: primaryUrl,
                sendCardResource: sendCardResource,
                basicAuthPassword: basicAuthPassword,
                basicAuthUsername: basicAuthUsername,
                disabled: disabled,
                enabledEvents: enabledEvents
            )
        )
    }
}
