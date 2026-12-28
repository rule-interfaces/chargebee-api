public import Chargebee_Contracts_6
public import Chargebee_Types

extension Chargebee.Path {
    public struct PaymentIntents: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var paymentIntents: Chargebee.Path.PaymentIntents { .init(contract: contract) }
}

extension Chargebee.Path.PaymentIntents {
    public func create(
        _ headers: ChargebeeContracts6.PaymentIntents.Request.CreateHeaders,
        _ request: ChargebeeContracts6.PaymentIntents.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.PaymentIntents.Reply.Create {
        try await self.contract.paymentIntents.create(headers, request)
    }
}
