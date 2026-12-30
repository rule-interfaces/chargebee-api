public import Chargebee_Calls_1
public import Chargebee_Contracts_7
public import Coder
public import Email

extension Chargebee.Path.Preferences {
    public struct Definitions: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Preferences {
    public var definitions: Chargebee.Path.Preferences.Definitions { .init(contract: contract) }
}

extension Chargebee.Path.Preferences.Definitions {
    public func list(
        preferenceGroup: ChargebeeContracts7.Preferences.Definitions.Request.ListQuery.PreferenceGroup,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Preferences.Definitions.Reply.List {
        try await self.contract.preferences.definitions.list(
            ChargebeeContracts7.Preferences.Definitions.Request.ListQuery(preferenceGroup: preferenceGroup),
            ChargebeeContracts7.Preferences.Definitions.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
