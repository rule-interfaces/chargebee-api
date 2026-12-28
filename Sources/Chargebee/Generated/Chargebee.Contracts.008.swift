public import Chargebee_Contracts_2
public import Chargebee_Types

extension Chargebee.Path {
    public struct PaymentSources: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var paymentSources: Chargebee.Path.PaymentSources { .init(contract: contract) }
}

extension Chargebee.Path.PaymentSources {
    public func list(
        _ query: ChargebeeContracts2.PaymentSources.Request.ListQuery,
        _ headers: ChargebeeContracts2.PaymentSources.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.PaymentSources.Reply.List {
        try await self.contract.paymentSources.list(query, headers)
    }
}
