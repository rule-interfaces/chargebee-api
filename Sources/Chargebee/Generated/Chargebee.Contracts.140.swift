public import Chargebee_Contracts_7
public import Chargebee_Types

extension Chargebee.Path {
    public struct OmnichannelOneTimeOrders: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var omnichannelOneTimeOrders: Chargebee.Path.OmnichannelOneTimeOrders { .init(contract: contract) }
}

extension Chargebee.Path.OmnichannelOneTimeOrders {
    public func list(
        _ query: ChargebeeContracts7.OmnichannelOneTimeOrders.Request.ListQuery,
        _ headers: ChargebeeContracts7.OmnichannelOneTimeOrders.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.OmnichannelOneTimeOrders.Reply.List {
        try await self.contract.omnichannelOneTimeOrders.list(query, headers)
    }
}
