public import Chargebee_Contracts_7
public import Chargebee_Types

extension Chargebee.Path.OmnichannelSubscription {
    public struct OmnichannelTransactions: Sendable {
        package let contract: ChargebeeContracts.API
        package let omnichannelSubscriptionId: String
    }
}

extension Chargebee.Path.OmnichannelSubscription {
    public var omnichannelTransactions: Chargebee.Path.OmnichannelSubscription.OmnichannelTransactions { .init(contract: contract, omnichannelSubscriptionId: omnichannelSubscriptionId) }
}

extension Chargebee.Path.OmnichannelSubscription.OmnichannelTransactions {
    public func list(
        _ query: ChargebeeContracts7.OmnichannelSubscriptions.OmnichannelTransactions.Request.ListQuery,
        _ headers: ChargebeeContracts7.OmnichannelSubscriptions.OmnichannelTransactions.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.OmnichannelSubscriptions.OmnichannelTransactions.Reply.List {
        try await self.contract.omnichannelSubscriptions.omnichannelTransactions.list(omnichannelSubscriptionId: self.omnichannelSubscriptionId, query, headers)
    }
}
