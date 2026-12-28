public import Chargebee_Contracts_2
public import Chargebee_Types

extension Chargebee.Path.Tokens {
    public struct CreateForCard: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Tokens {
    public var createForCard: Chargebee.Path.Tokens.CreateForCard { .init(contract: contract) }
}

extension Chargebee.Path.Tokens.CreateForCard {
    public func create(
        _ headers: ChargebeeContracts2.Tokens.CreateForCard.Request.CreateHeaders,
        _ request: ChargebeeContracts2.Tokens.CreateForCard.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Tokens.CreateForCard.Reply.Create {
        try await self.contract.tokens.createForCard.create(headers, request)
    }
}
