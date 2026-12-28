public import Chargebee_Contracts_5
public import Chargebee_Types

extension Chargebee.Path {
    public struct Coupons: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var coupons: Chargebee.Path.Coupons { .init(contract: contract) }
}

extension Chargebee.Path.Coupons {
    public func list(
        _ query: ChargebeeContracts5.Coupons.Request.ListQuery,
        _ headers: ChargebeeContracts5.Coupons.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Coupons.Reply.List {
        try await self.contract.coupons.list(query, headers)
    }
}
