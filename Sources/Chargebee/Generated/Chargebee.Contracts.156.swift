public import Chargebee_Contracts_8
public import Chargebee_Types

extension Chargebee.Path {
    public struct Alerts: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var alerts: Chargebee.Path.Alerts { .init(contract: contract) }
}

extension Chargebee.Path.Alerts {
    public func list(
        _ query: ChargebeeContracts8.Alerts.Request.ListQuery,
        _ headers: ChargebeeContracts8.Alerts.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.Alerts.Reply.List {
        try await self.contract.alerts.list(query, headers)
    }

    public func create(
        _ headers: ChargebeeContracts8.Alerts.Request.CreateHeaders,
        _ request: ChargebeeContracts8.Alerts.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.Alerts.Reply.Create {
        try await self.contract.alerts.create(headers, request)
    }
}
