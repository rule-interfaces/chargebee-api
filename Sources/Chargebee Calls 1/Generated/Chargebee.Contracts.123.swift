public import Chargebee_Contracts_7
public import Coder
public import Email

extension Chargebee.Path.BusinessEntities {
    public struct Transfers: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.BusinessEntities {
    public var transfers: Chargebee.Path.BusinessEntities.Transfers { .init(contract: contract) }
}

extension Chargebee.Path.BusinessEntities.Transfers {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        resourceType: ChargebeeContracts7.BusinessEntities.Transfers.Request.ListQuery.ResourceType? = nil,
        resourceId: ChargebeeContracts7.BusinessEntities.Transfers.Request.ListQuery.ResourceId? = nil,
        activeResourceId: ChargebeeContracts7.BusinessEntities.Transfers.Request.ListQuery.ActiveResourceId? = nil,
        createdAt: ChargebeeContracts7.BusinessEntities.Transfers.Request.ListQuery.CreatedAt? = nil,
        sortBy: ChargebeeContracts7.BusinessEntities.Transfers.Request.ListQuery.SortBy? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.BusinessEntities.Transfers.Reply.List {
        try await self.contract.businessEntities.transfers.list(
            ChargebeeContracts7.BusinessEntities.Transfers.Request.ListQuery(
                limit: limit,
                offset: offset,
                resourceType: resourceType,
                resourceId: resourceId,
                activeResourceId: activeResourceId,
                createdAt: createdAt,
                sortBy: sortBy
            ),
            ChargebeeContracts7.BusinessEntities.Transfers.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func create(
        activeResourceIds: [String],
        destinationBusinessEntityIds: [String],
        reasonCodes: [String],
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.BusinessEntities.Transfers.Reply.Create {
        try await self.contract.businessEntities.transfers.create(
            ChargebeeContracts7.BusinessEntities.Transfers.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts7.BusinessEntities.Transfers.Request.Create(activeResourceIds: activeResourceIds, destinationBusinessEntityIds: destinationBusinessEntityIds, reasonCodes: reasonCodes)
        )
    }
}
