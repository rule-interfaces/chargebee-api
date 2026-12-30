public import Chargebee_Contracts_5
public import Coder
public import Email

extension Chargebee.Path {
    public struct SiteMigrationDetails: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var siteMigrationDetails: Chargebee.Path.SiteMigrationDetails { .init(contract: contract) }
}

extension Chargebee.Path.SiteMigrationDetails {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        entityIdAtOtherSite: ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.EntityIdAtOtherSite? = nil,
        otherSiteName: ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.OtherSiteName? = nil,
        entityId: ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.EntityId? = nil,
        entityType: ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.EntityType? = nil,
        status: ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.Status? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.SiteMigrationDetails.Reply.List {
        try await self.contract.siteMigrationDetails.list(
            ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery(
                limit: limit,
                offset: offset,
                entityIdAtOtherSite: entityIdAtOtherSite,
                otherSiteName: otherSiteName,
                entityId: entityId,
                entityType: entityType,
                status: status
            ),
            ChargebeeContracts5.SiteMigrationDetails.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
