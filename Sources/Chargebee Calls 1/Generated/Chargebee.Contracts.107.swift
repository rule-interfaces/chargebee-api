public import Chargebee_Contracts_6
public import Coder
public import Email

extension Chargebee.Path {
    public struct ItemFamilies: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var itemFamilies: Chargebee.Path.ItemFamilies { .init(contract: contract) }
}

extension Chargebee.Path.ItemFamilies {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        id: ChargebeeContracts6.ItemFamilies.Request.ListQuery.Id? = nil,
        name: ChargebeeContracts6.ItemFamilies.Request.ListQuery.Name? = nil,
        updatedAt: ChargebeeContracts6.ItemFamilies.Request.ListQuery.UpdatedAt? = nil,
        businessEntityId: ChargebeeContracts6.ItemFamilies.Request.ListQuery.BusinessEntityId? = nil,
        includeSiteLevelResources: ChargebeeContracts6.ItemFamilies.Request.ListQuery.IncludeSiteLevelResources? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.ItemFamilies.Reply.List {
        try await self.contract.itemFamilies.list(
            ChargebeeContracts6.ItemFamilies.Request.ListQuery(
                limit: limit,
                offset: offset,
                id: id,
                name: name,
                updatedAt: updatedAt,
                businessEntityId: businessEntityId,
                includeSiteLevelResources: includeSiteLevelResources
            ),
            ChargebeeContracts6.ItemFamilies.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func create(
        id: String,
        name: String,
        description: String? = nil,
        businessEntityId: String? = nil,
        additional: [String: String] = [:],
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.ItemFamilies.Reply.Create {
        try await self.contract.itemFamilies.create(
            ChargebeeContracts6.ItemFamilies.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts6.ItemFamilies.Request.Create(id: id, name: name, description: description, businessEntityId: businessEntityId, additional: additional)
        )
    }
}
