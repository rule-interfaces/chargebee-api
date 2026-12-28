public import Chargebee_Contracts_5
public import Chargebee_Types

extension Chargebee.Path.Exports {
    public struct Features: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Exports {
    public var features: Chargebee.Path.Exports.Features { .init(contract: contract) }
}

extension Chargebee.Path.Exports.Features {
    public func create(
        _ headers: ChargebeeContracts5.Exports.Features.Request.CreateHeaders,
        _ request: ChargebeeContracts5.Exports.Features.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.Features.Reply.Create {
        try await self.contract.exports.features.create(headers, request)
    }
}
