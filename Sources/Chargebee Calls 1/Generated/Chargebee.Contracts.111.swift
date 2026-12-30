public import Chargebee_Contracts_6
public import Coder
public import Email

extension Chargebee.Path {
    public struct PriceVariants: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var priceVariants: Chargebee.Path.PriceVariants { .init(contract: contract) }
}

extension Chargebee.Path.PriceVariants {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        id: ChargebeeContracts6.PriceVariants.Request.ListQuery.Id? = nil,
        name: ChargebeeContracts6.PriceVariants.Request.ListQuery.Name? = nil,
        status: ChargebeeContracts6.PriceVariants.Request.ListQuery.Status? = nil,
        updatedAt: ChargebeeContracts6.PriceVariants.Request.ListQuery.UpdatedAt? = nil,
        createdAt: ChargebeeContracts6.PriceVariants.Request.ListQuery.CreatedAt? = nil,
        businessEntityId: ChargebeeContracts6.PriceVariants.Request.ListQuery.BusinessEntityId? = nil,
        includeSiteLevelResources: ChargebeeContracts6.PriceVariants.Request.ListQuery.IncludeSiteLevelResources? = nil,
        sortBy: ChargebeeContracts6.PriceVariants.Request.ListQuery.SortBy? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.PriceVariants.Reply.List {
        try await self.contract.priceVariants.list(
            ChargebeeContracts6.PriceVariants.Request.ListQuery(
                limit: limit,
                offset: offset,
                id: id,
                name: name,
                status: status,
                updatedAt: updatedAt,
                createdAt: createdAt,
                businessEntityId: businessEntityId,
                includeSiteLevelResources: includeSiteLevelResources,
                sortBy: sortBy
            ),
            ChargebeeContracts6.PriceVariants.Request.ListHeaders(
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
        externalName: String? = nil,
        description: String? = nil,
        variantGroup: String? = nil,
        businessEntityId: String? = nil,
        attributes: ChargebeeContracts6.PriceVariants.Request.Create.Attributes? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.PriceVariants.Reply.Create {
        try await self.contract.priceVariants.create(
            ChargebeeContracts6.PriceVariants.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts6.PriceVariants.Request.Create(
                id: id,
                name: name,
                externalName: externalName,
                description: description,
                variantGroup: variantGroup,
                businessEntityId: businessEntityId,
                attributes: attributes
            )
        )
    }
}
