public import Chargebee_Contracts_2
public import Chargebee_Types

extension Chargebee.Path.PaymentSources {
    public struct CreateUsingTempToken: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.PaymentSources {
    public var createUsingTempToken: Chargebee.Path.PaymentSources.CreateUsingTempToken { .init(contract: contract) }
}

extension Chargebee.Path.PaymentSources.CreateUsingTempToken {
    public func create(
        _ headers: ChargebeeContracts2.PaymentSources.CreateUsingTempToken.Request.CreateHeaders,
        _ request: ChargebeeContracts2.PaymentSources.CreateUsingTempToken.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.PaymentSources.CreateUsingTempToken.Reply.Create {
        try await self.contract.paymentSources.createUsingTempToken.create(headers, request)
    }
}
