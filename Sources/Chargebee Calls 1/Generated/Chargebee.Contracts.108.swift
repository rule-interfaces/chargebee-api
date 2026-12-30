public import Chargebee_Contracts_6
public import Coder
public import Email
public import JSON

extension Chargebee.Path {
    public struct Products: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var products: Chargebee.Path.Products { .init(contract: contract) }
}

extension Chargebee.Path.Products {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        includeDeleted: Bool? = nil,
        id: ChargebeeContracts6.Products.Request.ListQuery.Id? = nil,
        name: ChargebeeContracts6.Products.Request.ListQuery.Name? = nil,
        status: ChargebeeContracts6.Products.Request.ListQuery.Status? = nil,
        shippable: ChargebeeContracts6.Products.Request.ListQuery.Shippable? = nil,
        hasVariant: ChargebeeContracts6.Products.Request.ListQuery.HasVariant? = nil,
        createdAt: ChargebeeContracts6.Products.Request.ListQuery.CreatedAt? = nil,
        updatedAt: ChargebeeContracts6.Products.Request.ListQuery.UpdatedAt? = nil,
        sortBy: ChargebeeContracts6.Products.Request.ListQuery.SortBy? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.Products.Reply.List {
        try await self.contract.products.list(
            ChargebeeContracts6.Products.Request.ListQuery(
                limit: limit,
                offset: offset,
                includeDeleted: includeDeleted,
                id: id,
                name: name,
                status: status,
                shippable: shippable,
                hasVariant: hasVariant,
                createdAt: createdAt,
                updatedAt: updatedAt,
                sortBy: sortBy
            ),
            ChargebeeContracts6.Products.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func create(
        name: String,
        externalName: String,
        status: ChargebeeContracts6.Products.Request.Create.Status,
        id: String? = nil,
        description: String? = nil,
        sku: String? = nil,
        metadata: Chargebee.Encoded<JSON>? = nil,
        shippable: Bool? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.Products.Reply.Create {
        try await self.contract.products.create(
            ChargebeeContracts6.Products.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts6.Products.Request.Create(name: name, externalName: externalName, status: status, id: id, description: description, sku: sku, metadata: metadata, shippable: shippable)
        )
    }
}
