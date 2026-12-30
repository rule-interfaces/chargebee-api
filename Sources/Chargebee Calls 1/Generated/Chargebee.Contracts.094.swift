public import Chargebee_Contracts_5
public import Coder
public import Email

extension Chargebee.Path.Exports {
    public struct Entitlements: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Exports {
    public var entitlements: Chargebee.Path.Exports.Entitlements { .init(contract: contract) }
}

extension Chargebee.Path.Exports.Entitlements {
    public func create(
        entitlement: ChargebeeContracts5.Exports.Entitlements.Request.Create.Entitlement? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.Entitlements.Reply.Create {
        try await self.contract.exports.entitlements.create(
            ChargebeeContracts5.Exports.Entitlements.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts5.Exports.Entitlements.Request.Create(entitlement: entitlement)
        )
    }
}
