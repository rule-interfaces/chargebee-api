public import Chargebee_Contracts_5
public import Coder
public import Email

extension Chargebee.Path.ResourceMigrations {
    public struct RetrieveLatest: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.ResourceMigrations {
    public var retrieveLatest: Chargebee.Path.ResourceMigrations.RetrieveLatest { .init(contract: contract) }
}

extension Chargebee.Path.ResourceMigrations.RetrieveLatest {
    public func get(
        fromSite: String,
        entityId: String,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.ResourceMigrations.RetrieveLatest.Reply.Get {
        try await self.contract.resourceMigrations.retrieveLatest.get(
            ChargebeeContracts5.ResourceMigrations.RetrieveLatest.Request.GetQuery(fromSite: fromSite, entityId: entityId),
            ChargebeeContracts5.ResourceMigrations.RetrieveLatest.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
