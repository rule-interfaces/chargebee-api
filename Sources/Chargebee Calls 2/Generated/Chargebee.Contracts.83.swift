public import Chargebee_Calls_1
public import Chargebee_Contracts_3
public import Coder
public import Email

extension Chargebee.Path {
    public struct GatewayWebhookLog: Sendable {
        package let contract: ChargebeeContracts.API
        package let gatewayWebhookLogWebhookId: String
    }
}

extension Chargebee.Path {
    public func gatewayWebhookLog(_ gatewayWebhookLogWebhookId: String) -> Chargebee.Path.GatewayWebhookLog { .init(contract: contract, gatewayWebhookLogWebhookId: gatewayWebhookLogWebhookId) }
}

extension Chargebee.Path.GatewayWebhookLog {
    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.GatewayWebhookLogs.Reply.Get {
        try await self.contract.gatewayWebhookLogs.get(
            gatewayWebhookLogWebhookId: self.gatewayWebhookLogWebhookId,
            ChargebeeContracts3.GatewayWebhookLogs.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
