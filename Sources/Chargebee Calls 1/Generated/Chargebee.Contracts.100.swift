public import Chargebee_Contracts_5
public import Coder
public import Email

extension Chargebee.Path.Exports {
    public struct ItemPrices: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Exports {
    public var itemPrices: Chargebee.Path.Exports.ItemPrices { .init(contract: contract) }
}

extension Chargebee.Path.Exports.ItemPrices {
    public func create(
        itemFamilyId: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemFamilyId? = nil,
        itemType: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemType? = nil,
        currencyCode: ChargebeeContracts5.Exports.ItemPrices.Request.Create.CurrencyCode? = nil,
        businessEntityId: ChargebeeContracts5.Exports.ItemPrices.Request.Create.BusinessEntityId? = nil,
        includeSiteLevelResources: ChargebeeContracts5.Exports.ItemPrices.Request.Create.IncludeSiteLevelResources? = nil,
        itemPrice: ChargebeeContracts5.Exports.ItemPrices.Request.Create.ItemPrice? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.ItemPrices.Reply.Create {
        try await self.contract.exports.itemPrices.create(
            ChargebeeContracts5.Exports.ItemPrices.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts5.Exports.ItemPrices.Request.Create(
                itemFamilyId: itemFamilyId,
                itemType: itemType,
                currencyCode: currencyCode,
                businessEntityId: businessEntityId,
                includeSiteLevelResources: includeSiteLevelResources,
                itemPrice: itemPrice
            )
        )
    }
}
