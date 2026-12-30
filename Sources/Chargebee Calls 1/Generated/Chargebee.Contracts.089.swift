public import Chargebee_Contracts_5
public import Coder
public import Email

extension Chargebee.Path.Exports {
    public struct ItemFamilies: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Exports {
    public var itemFamilies: Chargebee.Path.Exports.ItemFamilies { .init(contract: contract) }
}

extension Chargebee.Path.Exports.ItemFamilies {
    public func create(
        businessEntityId: ChargebeeContracts5.Exports.ItemFamilies.Request.Create.BusinessEntityId? = nil,
        includeSiteLevelResources: ChargebeeContracts5.Exports.ItemFamilies.Request.Create.IncludeSiteLevelResources? = nil,
        itemFamily: ChargebeeContracts5.Exports.ItemFamilies.Request.Create.ItemFamily? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.ItemFamilies.Reply.Create {
        try await self.contract.exports.itemFamilies.create(
            ChargebeeContracts5.Exports.ItemFamilies.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts5.Exports.ItemFamilies.Request.Create(businessEntityId: businessEntityId, includeSiteLevelResources: includeSiteLevelResources, itemFamily: itemFamily)
        )
    }
}
