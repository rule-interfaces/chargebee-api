public import Chargebee_Calls_1
public import Chargebee_Contracts_8
public import Coder
public import Email

extension Chargebee.Path {
    public struct WebhookEndpoints: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var webhookEndpoints: Chargebee.Path.WebhookEndpoints { .init(contract: contract) }
}

extension Chargebee.Path.WebhookEndpoints {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.WebhookEndpoints.Reply.List {
        try await self.contract.webhookEndpoints.list(
            ChargebeeContracts8.WebhookEndpoints.Request.ListQuery(limit: limit, offset: offset),
            ChargebeeContracts8.WebhookEndpoints.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func create(
        name: String,
        url: String,
        apiVersion: ChargebeeContracts8.WebhookEndpoints.Request.Create.ApiVersion? = nil,
        primaryUrl: Bool? = nil,
        disabled: Bool? = nil,
        basicAuthPassword: String? = nil,
        basicAuthUsername: String? = nil,
        sendCardResource: Bool? = nil,
        chargebeeResponseSchemaType: ChargebeeContracts8.WebhookEndpoints.Request.Create.ChargebeeResponseSchemaType? = nil,
        enabledEvents: [ChargebeeContracts8.WebhookEndpoints.Request.Create.EnabledEvents]? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.WebhookEndpoints.Reply.Create {
        try await self.contract.webhookEndpoints.create(
            ChargebeeContracts8.WebhookEndpoints.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts8.WebhookEndpoints.Request.Create(
                name: name,
                url: url,
                apiVersion: apiVersion,
                primaryUrl: primaryUrl,
                disabled: disabled,
                basicAuthPassword: basicAuthPassword,
                basicAuthUsername: basicAuthUsername,
                sendCardResource: sendCardResource,
                chargebeeResponseSchemaType: chargebeeResponseSchemaType,
                enabledEvents: enabledEvents
            )
        )
    }
}
