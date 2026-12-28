public import Chargebee_Contracts_6
public import Chargebee_Types

extension Chargebee.Path {
    public struct FullExports: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var fullExports: Chargebee.Path.FullExports { .init(contract: contract) }
}

extension Chargebee.Path.FullExports {
    public struct Status: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.FullExports {
    public var status: Chargebee.Path.FullExports.Status { .init(contract: contract) }
}

extension Chargebee.Path.FullExports.Status {
    public func get(
        _ query: ChargebeeContracts6.FullExports.Status.Request.GetQuery,
        _ headers: ChargebeeContracts6.FullExports.Status.Request.GetHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.FullExports.Status.Reply.Get {
        try await self.contract.fullExports.status.get(query, headers)
    }
}
