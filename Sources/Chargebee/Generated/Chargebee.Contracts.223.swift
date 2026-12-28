public import Chargebee_Contracts_5
public import Chargebee_Types
public import Coder
public import Email

extension Chargebee.Path {
    public struct PortalSession: Sendable {
        package let contract: ChargebeeContracts.API
        package let portalSessionId: String
    }
}

extension Chargebee.Path {
    public func portalSession(_ portalSessionId: String) -> Chargebee.Path.PortalSession { .init(contract: contract, portalSessionId: portalSessionId) }
}

extension Chargebee.Path.PortalSession {
    public func activate(
        _ headers: ChargebeeContracts5.PortalSessions.Request.ActivateHeaders,
        _ request: ChargebeeContracts5.PortalSessions.Request.Activate
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.PortalSessions.Reply.Activate {
        try await self.contract.portalSessions.activate(portalSessionId: self.portalSessionId, headers, request)
    }

    public func logout(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.PortalSessions.Reply.Logout {
        try await self.contract.portalSessions.logout(
            portalSessionId: self.portalSessionId,
            ChargebeeContracts5.PortalSessions.Request.LogoutHeaders(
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

    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.PortalSessions.Reply.Get {
        try await self.contract.portalSessions.get(
            portalSessionId: self.portalSessionId,
            ChargebeeContracts5.PortalSessions.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
