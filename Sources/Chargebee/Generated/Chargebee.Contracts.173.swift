public import Chargebee_Contracts_1
public import Chargebee_Types

extension Chargebee.Path.Subscription {
    public struct ContractTerms: Sendable {
        package let contract: ChargebeeContracts.API
        package let subscriptionId: String
    }
}

extension Chargebee.Path.Subscription {
    public var contractTerms: Chargebee.Path.Subscription.ContractTerms { .init(contract: contract, subscriptionId: subscriptionId) }
}

extension Chargebee.Path.Subscription.ContractTerms {
    public func list(
        _ query: ChargebeeContracts1.Subscriptions.ContractTerms.Request.ListQuery,
        _ headers: ChargebeeContracts1.Subscriptions.ContractTerms.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.ContractTerms.Reply.List {
        try await self.contract.subscriptions.contractTerms.list(subscriptionId: self.subscriptionId, query, headers)
    }
}
