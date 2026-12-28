public import Chargebee_Contracts_3
public import Chargebee_Types

extension Chargebee.Path.PromotionalCredits {
    public struct Add: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.PromotionalCredits {
    public var add: Chargebee.Path.PromotionalCredits.Add { .init(contract: contract) }
}

extension Chargebee.Path.PromotionalCredits.Add {
    public func create(
        _ headers: ChargebeeContracts3.PromotionalCredits.Add.Request.CreateHeaders,
        _ request: ChargebeeContracts3.PromotionalCredits.Add.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.PromotionalCredits.Add.Reply.Create {
        try await self.contract.promotionalCredits.add.create(headers, request)
    }
}
