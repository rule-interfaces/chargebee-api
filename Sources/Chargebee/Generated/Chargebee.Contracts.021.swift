public import Chargebee_Contracts_3
public import Chargebee_Types

extension Chargebee.Path.PromotionalCredits {
    public struct Set: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.PromotionalCredits {
    public var set: Chargebee.Path.PromotionalCredits.Set { .init(contract: contract) }
}

extension Chargebee.Path.PromotionalCredits.Set {
    public func create(
        _ headers: ChargebeeContracts3.PromotionalCredits.Set.Request.CreateHeaders,
        _ request: ChargebeeContracts3.PromotionalCredits.Set.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.PromotionalCredits.Set.Reply.Create {
        try await self.contract.promotionalCredits.set.create(headers, request)
    }
}
