public import Chargebee_Contracts_7
public import Chargebee_Types

extension Chargebee.Path {
    public struct Ramps: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var ramps: Chargebee.Path.Ramps { .init(contract: contract) }
}

extension Chargebee.Path.Ramps {
    public func list(
        _ query: ChargebeeContracts7.Ramps.Request.ListQuery,
        _ headers: ChargebeeContracts7.Ramps.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Ramps.Reply.List {
        try await self.contract.ramps.list(query, headers)
    }
}
