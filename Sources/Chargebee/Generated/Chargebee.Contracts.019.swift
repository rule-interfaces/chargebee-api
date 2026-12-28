public import Chargebee_Contracts_3
public import Chargebee_Types

extension Chargebee.Path {
    public struct Cards: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var cards: Chargebee.Path.Cards { .init(contract: contract) }
}

extension Chargebee.Path {
    public struct PromotionalCredits: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var promotionalCredits: Chargebee.Path.PromotionalCredits { .init(contract: contract) }
}

extension Chargebee.Path.PromotionalCredits {
    public func list(
        _ query: ChargebeeContracts3.PromotionalCredits.Request.ListQuery,
        _ headers: ChargebeeContracts3.PromotionalCredits.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.PromotionalCredits.Reply.List {
        try await self.contract.promotionalCredits.list(query, headers)
    }
}
