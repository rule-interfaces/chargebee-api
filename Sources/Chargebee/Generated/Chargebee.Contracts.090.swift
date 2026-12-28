public import Chargebee_Contracts_5
public import Chargebee_Types

extension Chargebee.Path.Exports {
    public struct Entitlements: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Exports {
    public var entitlements: Chargebee.Path.Exports.Entitlements { .init(contract: contract) }
}

extension Chargebee.Path.Exports.Entitlements {
    public func create(
        _ headers: ChargebeeContracts5.Exports.Entitlements.Request.CreateHeaders,
        _ request: ChargebeeContracts5.Exports.Entitlements.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.Entitlements.Reply.Create {
        try await self.contract.exports.entitlements.create(headers, request)
    }
}
