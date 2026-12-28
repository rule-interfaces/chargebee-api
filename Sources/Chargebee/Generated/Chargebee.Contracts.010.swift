public import Chargebee_Contracts_2
public import Chargebee_Types

extension Chargebee.Path.PaymentSources {
    public struct CreateCard: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.PaymentSources {
    public var createCard: Chargebee.Path.PaymentSources.CreateCard { .init(contract: contract) }
}

extension Chargebee.Path.PaymentSources.CreateCard {
    public func create(
        _ headers: ChargebeeContracts2.PaymentSources.CreateCard.Request.CreateHeaders,
        _ request: ChargebeeContracts2.PaymentSources.CreateCard.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.PaymentSources.CreateCard.Reply.Create {
        try await self.contract.paymentSources.createCard.create(headers, request)
    }
}
