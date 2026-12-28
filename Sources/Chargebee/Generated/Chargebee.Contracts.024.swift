public import Chargebee_Contracts_3
public import Chargebee_Types

extension Chargebee.Path {
    public struct GatewayWebhookLogs: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var gatewayWebhookLogs: Chargebee.Path.GatewayWebhookLogs { .init(contract: contract) }
}

extension Chargebee.Path.GatewayWebhookLogs {
    public func list(
        _ query: ChargebeeContracts3.GatewayWebhookLogs.Request.ListQuery,
        _ headers: ChargebeeContracts3.GatewayWebhookLogs.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.GatewayWebhookLogs.Reply.List {
        try await self.contract.gatewayWebhookLogs.list(query, headers)
    }
}
