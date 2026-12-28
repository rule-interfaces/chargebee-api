public import Chargebee_Contracts_5
public import Chargebee_Types

extension Chargebee.Path.Coupons {
    public struct Copy: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Coupons {
    public var copy: Chargebee.Path.Coupons.Copy { .init(contract: contract) }
}

extension Chargebee.Path.Coupons.Copy {
    public func create(
        _ headers: ChargebeeContracts5.Coupons.Copy.Request.CreateHeaders,
        _ request: ChargebeeContracts5.Coupons.Copy.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Coupons.Copy.Reply.Create {
        try await self.contract.coupons.copy.create(headers, request)
    }
}
