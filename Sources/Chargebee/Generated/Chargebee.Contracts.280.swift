public import Chargebee_Contracts_8
public import Chargebee_Types

extension Chargebee.Path.Alert {
    public struct AlertStatuses: Sendable {
        package let contract: ChargebeeContracts.API
        package let alertId: String
    }
}

extension Chargebee.Path.Alert {
    public var alertStatuses: Chargebee.Path.Alert.AlertStatuses { .init(contract: contract, alertId: alertId) }
}

extension Chargebee.Path.Alert.AlertStatuses {
    public func list(
        _ query: ChargebeeContracts8.Alerts.AlertStatuses.Request.ListQuery,
        _ headers: ChargebeeContracts8.Alerts.AlertStatuses.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.Alerts.AlertStatuses.Reply.List {
        try await self.contract.alerts.alertStatuses.list(alertId: self.alertId, query, headers)
    }
}
