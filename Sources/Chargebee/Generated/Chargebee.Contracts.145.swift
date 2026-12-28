public import Chargebee_Contracts_8
public import Chargebee_Types

extension Chargebee.Path {
    public struct Batch: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var batch: Chargebee.Path.Batch { .init(contract: contract) }
}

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
        _ headers: ChargebeeContracts8.Batch.UsageEvents.Request.CreateHeaders,
        _ request: ChargebeeContracts8.Batch.UsageEvents.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.Batch.UsageEvents.Reply.Create {
        try await self.contract.batch.usageEvents.create(headers, request)
    }
}
