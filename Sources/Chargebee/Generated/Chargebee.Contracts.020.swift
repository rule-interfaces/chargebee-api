public import Chargebee_Contracts_3
public import Chargebee_Types

extension Chargebee.Path.PromotionalCredits {
    public struct Deduct: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.PromotionalCredits {
    public var deduct: Chargebee.Path.PromotionalCredits.Deduct { .init(contract: contract) }
}

extension Chargebee.Path.PromotionalCredits.Deduct {
    public func create(
        _ headers: ChargebeeContracts3.PromotionalCredits.Deduct.Request.CreateHeaders,
        _ request: ChargebeeContracts3.PromotionalCredits.Deduct.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.PromotionalCredits.Deduct.Reply.Create {
        try await self.contract.promotionalCredits.deduct.create(headers, request)
    }
}
