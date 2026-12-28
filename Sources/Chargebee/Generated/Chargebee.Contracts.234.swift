public import Chargebee_Contracts_6
public import Chargebee_Types
public import Coder
public import Email

extension Chargebee.Path {
    public struct PriceVariant: Sendable {
        package let contract: ChargebeeContracts.API
        package let priceVariantId: String
    }
}

extension Chargebee.Path {
    public func priceVariant(_ priceVariantId: String) -> Chargebee.Path.PriceVariant { .init(contract: contract, priceVariantId: priceVariantId) }
}

extension Chargebee.Path.PriceVariant {
    public func delete(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.PriceVariants.Reply.Delete {
        try await self.contract.priceVariants.delete(
            priceVariantId: self.priceVariantId,
            ChargebeeContracts6.PriceVariants.Request.DeleteHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.PriceVariants.Reply.Get {
        try await self.contract.priceVariants.get(
            priceVariantId: self.priceVariantId,
            ChargebeeContracts6.PriceVariants.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func update(
        _ headers: ChargebeeContracts6.PriceVariants.Request.UpdateHeaders,
        _ request: ChargebeeContracts6.PriceVariants.Request.Update
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.PriceVariants.Reply.Update {
        try await self.contract.priceVariants.update(priceVariantId: self.priceVariantId, headers, request)
    }
}
