public import Chargebee_Contracts_7
public import Chargebee_Types

extension Chargebee.Path {
    public struct OmnichannelSubscriptions: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var omnichannelSubscriptions: Chargebee.Path.OmnichannelSubscriptions { .init(contract: contract) }
}

extension Chargebee.Path.OmnichannelSubscriptions {
    public func list(
        _ query: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery,
        _ headers: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.OmnichannelSubscriptions.Reply.List {
        try await self.contract.omnichannelSubscriptions.list(query, headers)
    }
}
