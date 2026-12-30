public import Chargebee_Calls_1
public import Chargebee_Contracts_8
public import Coder
public import Email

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
        limit: Int32? = nil,
        offset: String? = nil,
        alarmStatus: ChargebeeContracts8.Alerts.AlertStatuses.Request.ListQuery.AlarmStatus? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.Alerts.AlertStatuses.Reply.List {
        try await self.contract.alerts.alertStatuses.list(
            alertId: self.alertId,
            ChargebeeContracts8.Alerts.AlertStatuses.Request.ListQuery(limit: limit, offset: offset, alarmStatus: alarmStatus),
            ChargebeeContracts8.Alerts.AlertStatuses.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
