public import Chargebee_Contracts_3
public import Chargebee_Types

extension Chargebee.Path {
    public struct GatewayRequestLogs: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var gatewayRequestLogs: Chargebee.Path.GatewayRequestLogs { .init(contract: contract) }
}

extension Chargebee.Path.GatewayRequestLogs {
    public func list(
        _ query: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery,
        _ headers: ChargebeeContracts3.GatewayRequestLogs.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.GatewayRequestLogs.Reply.List {
        try await self.contract.gatewayRequestLogs.list(query, headers)
    }
}
