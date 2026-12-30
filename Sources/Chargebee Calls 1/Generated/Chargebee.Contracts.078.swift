public import Chargebee_Contracts_5
public import Coder
public import Email

extension Chargebee.Path {
    public struct PortalSessions: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var portalSessions: Chargebee.Path.PortalSessions { .init(contract: contract) }
}

extension Chargebee.Path.PortalSessions {
    public func create(
        redirectUrl: String? = nil,
        forwardUrl: String? = nil,
        customer: ChargebeeContracts5.PortalSessions.Request.Create.Customer? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.PortalSessions.Reply.Create {
        try await self.contract.portalSessions.create(
            ChargebeeContracts5.PortalSessions.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts5.PortalSessions.Request.Create(redirectUrl: redirectUrl, forwardUrl: forwardUrl, customer: customer)
        )
    }
}
