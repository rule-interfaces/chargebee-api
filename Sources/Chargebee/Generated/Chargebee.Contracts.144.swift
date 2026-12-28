public import Chargebee_Contracts_7
public import Chargebee_Types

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
        _ headers: ChargebeeContracts7.UsageEvents.Request.CreateHeaders,
        _ request: ChargebeeContracts7.UsageEvents.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.UsageEvents.Reply.Create {
        try await self.contract.usageEvents.create(headers, request)
    }
}
