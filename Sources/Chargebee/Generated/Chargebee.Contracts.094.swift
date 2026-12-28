public import Chargebee_Contracts_5
public import Chargebee_Types

extension Chargebee.Path.Exports {
    public struct Coupons: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Exports {
    public var coupons: Chargebee.Path.Exports.Coupons { .init(contract: contract) }
}

extension Chargebee.Path.Exports.Coupons {
    public func create(
        _ headers: ChargebeeContracts5.Exports.Coupons.Request.CreateHeaders,
        _ request: ChargebeeContracts5.Exports.Coupons.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.Coupons.Reply.Create {
        try await self.contract.exports.coupons.create(headers, request)
    }
}
