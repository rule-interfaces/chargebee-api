public import Chargebee_Contracts_8
public import Chargebee_Types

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
        _ query: ChargebeeContracts8.WebhookEndpoints.Request.ListQuery,
        _ headers: ChargebeeContracts8.WebhookEndpoints.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.WebhookEndpoints.Reply.List {
        try await self.contract.webhookEndpoints.list(query, headers)
    }

    public func create(
        _ headers: ChargebeeContracts8.WebhookEndpoints.Request.CreateHeaders,
        _ request: ChargebeeContracts8.WebhookEndpoints.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.WebhookEndpoints.Reply.Create {
        try await self.contract.webhookEndpoints.create(headers, request)
    }
}
