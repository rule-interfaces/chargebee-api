public import Chargebee_Contracts_8
public import Chargebee_Types

extension Chargebee.Path {
    public struct PromotionalGrants: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var promotionalGrants: Chargebee.Path.PromotionalGrants { .init(contract: contract) }
}

extension Chargebee.Path.PromotionalGrants {
    public func create(
        _ headers: ChargebeeContracts8.PromotionalGrants.Request.CreateHeaders,
        _ request: ChargebeeContracts8.PromotionalGrants.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.PromotionalGrants.Reply.Create {
        try await self.contract.promotionalGrants.create(headers, request)
    }
}
