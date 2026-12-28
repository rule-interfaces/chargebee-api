public import Chargebee_Contracts_5
public import Chargebee_Types

extension Chargebee.Path {
    public struct CouponSets: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var couponSets: Chargebee.Path.CouponSets { .init(contract: contract) }
}

extension Chargebee.Path.CouponSets {
    public func list(
        _ query: ChargebeeContracts5.CouponSets.Request.ListQuery,
        _ headers: ChargebeeContracts5.CouponSets.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.CouponSets.Reply.List {
        try await self.contract.couponSets.list(query, headers)
    }

    public func create(
        _ headers: ChargebeeContracts5.CouponSets.Request.CreateHeaders,
        _ request: ChargebeeContracts5.CouponSets.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.CouponSets.Reply.Create {
        try await self.contract.couponSets.create(headers, request)
    }
}
