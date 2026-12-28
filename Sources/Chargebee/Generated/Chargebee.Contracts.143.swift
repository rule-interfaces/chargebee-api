public import Chargebee_Contracts_7
public import Chargebee_Types

extension Chargebee.Path {
    public struct Meters: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var meters: Chargebee.Path.Meters { .init(contract: contract) }
}

extension Chargebee.Path.Meters {
    public func list(
        _ query: ChargebeeContracts7.Meters.Request.ListQuery,
        _ headers: ChargebeeContracts7.Meters.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Meters.Reply.List {
        try await self.contract.meters.list(query, headers)
    }
}
