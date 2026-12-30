public import Chargebee_Contracts_5
public import Coder
public import Email

extension Chargebee.Path.Exports {
    public struct PriceVariants: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Exports {
    public var priceVariants: Chargebee.Path.Exports.PriceVariants { .init(contract: contract) }
}

extension Chargebee.Path.Exports.PriceVariants {
    public func create(
        businessEntityId: ChargebeeContracts5.Exports.PriceVariants.Request.Create.BusinessEntityId? = nil,
        includeSiteLevelResources: ChargebeeContracts5.Exports.PriceVariants.Request.Create.IncludeSiteLevelResources? = nil,
        priceVariant: ChargebeeContracts5.Exports.PriceVariants.Request.Create.PriceVariant? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.PriceVariants.Reply.Create {
        try await self.contract.exports.priceVariants.create(
            ChargebeeContracts5.Exports.PriceVariants.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts5.Exports.PriceVariants.Request.Create(businessEntityId: businessEntityId, includeSiteLevelResources: includeSiteLevelResources, priceVariant: priceVariant)
        )
    }
}
