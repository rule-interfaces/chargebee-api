public import Chargebee_Contracts_5
public import Chargebee_Types

extension Chargebee.Path.Exports {
    public struct Ramps: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Exports {
    public var ramps: Chargebee.Path.Exports.Ramps { .init(contract: contract) }
}

extension Chargebee.Path.Exports.Ramps {
    public func create(
        _ headers: ChargebeeContracts5.Exports.Ramps.Request.CreateHeaders,
        _ request: ChargebeeContracts5.Exports.Ramps.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.Ramps.Reply.Create {
        try await self.contract.exports.ramps.create(headers, request)
    }
}
