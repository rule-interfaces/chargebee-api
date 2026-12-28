public import Chargebee_Contracts_2
public import Chargebee_Types

extension Chargebee.Path.PaymentSources {
    public struct CreateUsingPaymentIntent: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.PaymentSources {
    public var createUsingPaymentIntent: Chargebee.Path.PaymentSources.CreateUsingPaymentIntent { .init(contract: contract) }
}

extension Chargebee.Path.PaymentSources.CreateUsingPaymentIntent {
    public func create(
        _ headers: ChargebeeContracts2.PaymentSources.CreateUsingPaymentIntent.Request.CreateHeaders,
        _ request: ChargebeeContracts2.PaymentSources.CreateUsingPaymentIntent.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.PaymentSources.CreateUsingPaymentIntent.Reply.Create {
        try await self.contract.paymentSources.createUsingPaymentIntent.create(headers, request)
    }
}
