public import Chargebee_Contracts_6
public import Coder
public import Email

extension Chargebee.Path {
    public struct CustomFieldConfigs: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var customFieldConfigs: Chargebee.Path.CustomFieldConfigs { .init(contract: contract) }
}

extension Chargebee.Path.CustomFieldConfigs {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        entityType: ChargebeeContracts6.CustomFieldConfigs.Request.ListQuery.EntityType? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.CustomFieldConfigs.Reply.List {
        try await self.contract.customFieldConfigs.list(
            ChargebeeContracts6.CustomFieldConfigs.Request.ListQuery(limit: limit, offset: offset, entityType: entityType),
            ChargebeeContracts6.CustomFieldConfigs.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
