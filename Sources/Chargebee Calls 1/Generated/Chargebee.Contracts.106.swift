public import Chargebee_Contracts_6
public import Coder
public import Email

extension Chargebee.Path.CustomFieldConfigs {
    public struct Retrieve: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.CustomFieldConfigs {
    public var retrieve: Chargebee.Path.CustomFieldConfigs.Retrieve { .init(contract: contract) }
}

extension Chargebee.Path.CustomFieldConfigs.Retrieve {
    public func get(
        entityType: ChargebeeContracts6.CustomFieldConfigs.Retrieve.Request.GetQuery.EntityType,
        apiName: String,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.CustomFieldConfigs.Retrieve.Reply.Get {
        try await self.contract.customFieldConfigs.retrieve.get(
            ChargebeeContracts6.CustomFieldConfigs.Retrieve.Request.GetQuery(entityType: entityType, apiName: apiName),
            ChargebeeContracts6.CustomFieldConfigs.Retrieve.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
