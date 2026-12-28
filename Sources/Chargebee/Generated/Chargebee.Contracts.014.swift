public import Chargebee_Contracts_2
public import Chargebee_Types

extension Chargebee.Path.PaymentSources {
    public struct CreateUsingToken: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.PaymentSources {
    public var createUsingToken: Chargebee.Path.PaymentSources.CreateUsingToken { .init(contract: contract) }
}

extension Chargebee.Path.PaymentSources.CreateUsingToken {
    public func create(
        _ headers: ChargebeeContracts2.PaymentSources.CreateUsingToken.Request.CreateHeaders,
        _ request: ChargebeeContracts2.PaymentSources.CreateUsingToken.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.PaymentSources.CreateUsingToken.Reply.Create {
        try await self.contract.paymentSources.createUsingToken.create(headers, request)
    }
}
