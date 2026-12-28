public import Chargebee_Contracts_5
public import Chargebee_Types

extension Chargebee.Path.Coupons {
    public struct CreateForItems: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Coupons {
    public var createForItems: Chargebee.Path.Coupons.CreateForItems { .init(contract: contract) }
}

extension Chargebee.Path.Coupons.CreateForItems {
    public func create(
        _ headers: ChargebeeContracts5.Coupons.CreateForItems.Request.CreateHeaders,
        _ request: ChargebeeContracts5.Coupons.CreateForItems.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Coupons.CreateForItems.Reply.Create {
        try await self.contract.coupons.createForItems.create(headers, request)
    }
}
