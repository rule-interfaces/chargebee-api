public import Chargebee_Contracts_2
public import Chargebee_Types

extension Chargebee.Path.PaymentSources {
    public struct CreateUsingPermanentToken: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.PaymentSources {
    public var createUsingPermanentToken: Chargebee.Path.PaymentSources.CreateUsingPermanentToken { .init(contract: contract) }
}

extension Chargebee.Path.PaymentSources.CreateUsingPermanentToken {
    public func create(
        _ headers: ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.CreateHeaders,
        _ request: ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Reply.Create {
        try await self.contract.paymentSources.createUsingPermanentToken.create(headers, request)
    }
}
