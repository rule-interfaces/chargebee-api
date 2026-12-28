public import Chargebee_Contracts_5
public import Chargebee_Types

extension Chargebee.Path {
    public struct CouponCodes: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var couponCodes: Chargebee.Path.CouponCodes { .init(contract: contract) }
}

extension Chargebee.Path.CouponCodes {
    public func list(
        _ query: ChargebeeContracts5.CouponCodes.Request.ListQuery,
        _ headers: ChargebeeContracts5.CouponCodes.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.CouponCodes.Reply.List {
        try await self.contract.couponCodes.list(query, headers)
    }
}
