public import Chargebee_Contracts_8
public import Chargebee_Types
public import Coder
public import Email

extension Chargebee.Path {
    public struct Alert: Sendable {
        package let contract: ChargebeeContracts.API
        package let alertId: String
    }
}

extension Chargebee.Path {
    public func alert(_ alertId: String) -> Chargebee.Path.Alert { .init(contract: contract, alertId: alertId) }
}

extension Chargebee.Path.Alert {
    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.Alerts.Reply.Get {
        try await self.contract.alerts.get(
            alertId: self.alertId,
            ChargebeeContracts8.Alerts.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func update(
        _ headers: ChargebeeContracts8.Alerts.Request.UpdateHeaders,
        _ request: ChargebeeContracts8.Alerts.Request.Update
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.Alerts.Reply.Update {
        try await self.contract.alerts.update(alertId: self.alertId, headers, request)
    }

    public func delete(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.Alerts.Reply.Delete {
        try await self.contract.alerts.delete(
            alertId: self.alertId,
            ChargebeeContracts8.Alerts.Request.DeleteHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
