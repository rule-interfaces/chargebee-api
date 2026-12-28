public import Chargebee_Contracts_6
public import Chargebee_Types
public import Coder
public import Email

extension Chargebee.Path {
    public struct Variant: Sendable {
        package let contract: ChargebeeContracts.API
        package let productVariantId: String
    }
}

extension Chargebee.Path {
    public func variant(_ productVariantId: String) -> Chargebee.Path.Variant { .init(contract: contract, productVariantId: productVariantId) }
}

extension Chargebee.Path.Variant {
    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.Variants.Reply.Get {
        try await self.contract.variants.get(
            productVariantId: self.productVariantId,
            ChargebeeContracts6.Variants.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func update(
        _ headers: ChargebeeContracts6.Variants.Request.UpdateHeaders,
        _ request: ChargebeeContracts6.Variants.Request.Update
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.Variants.Reply.Update {
        try await self.contract.variants.update(productVariantId: self.productVariantId, headers, request)
    }

    public func delete(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.Variants.Reply.Delete {
        try await self.contract.variants.delete(
            productVariantId: self.productVariantId,
            ChargebeeContracts6.Variants.Request.DeleteHeaders(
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
}
