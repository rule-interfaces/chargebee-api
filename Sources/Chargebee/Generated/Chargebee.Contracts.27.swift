public import Chargebee_Calls_1
public import Chargebee_Contracts_6
public import Coder
public import Email
public import JSON

extension Chargebee.Path.Product {
    public struct Variants: Sendable {
        package let contract: ChargebeeContracts.API
        package let productId: String
    }
}

extension Chargebee.Path.Product {
    public var variants: Chargebee.Path.Product.Variants { .init(contract: contract, productId: productId) }
}

extension Chargebee.Path.Product.Variants {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        includeDeleted: Bool? = nil,
        id: ChargebeeContracts6.Products.Variants.Request.ListQuery.Id? = nil,
        name: ChargebeeContracts6.Products.Variants.Request.ListQuery.Name? = nil,
        sku: ChargebeeContracts6.Products.Variants.Request.ListQuery.Sku? = nil,
        status: ChargebeeContracts6.Products.Variants.Request.ListQuery.Status? = nil,
        updatedAt: ChargebeeContracts6.Products.Variants.Request.ListQuery.UpdatedAt? = nil,
        createdAt: ChargebeeContracts6.Products.Variants.Request.ListQuery.CreatedAt? = nil,
        sortBy: ChargebeeContracts6.Products.Variants.Request.ListQuery.SortBy? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.Products.Variants.Reply.List {
        try await self.contract.products.variants.list(
            productId: self.productId,
            ChargebeeContracts6.Products.Variants.Request.ListQuery(
                limit: limit,
                offset: offset,
                includeDeleted: includeDeleted,
                id: id,
                name: name,
                sku: sku,
                status: status,
                updatedAt: updatedAt,
                createdAt: createdAt,
                sortBy: sortBy
            ),
            ChargebeeContracts6.Products.Variants.Request.ListHeaders(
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
        id: String? = nil,
        externalName: String? = nil,
        description: String? = nil,
        sku: String? = nil,
        metadata: Chargebee.Encoded<JSON>? = nil,
        status: ChargebeeContracts6.Products.Variants.Request.Create.Status? = nil,
        optionValues: ChargebeeContracts6.Products.Variants.Request.Create.OptionValues? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.Products.Variants.Reply.Create {
        try await self.contract.products.variants.create(
            productId: self.productId,
            ChargebeeContracts6.Products.Variants.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts6.Products.Variants.Request.Create(
                name: name,
                id: id,
                externalName: externalName,
                description: description,
                sku: sku,
                metadata: metadata,
                status: status,
                optionValues: optionValues
            )
        )
    }
}
