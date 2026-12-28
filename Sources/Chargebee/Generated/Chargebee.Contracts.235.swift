public import Chargebee_Contracts_6
public import Chargebee_Types
public import Coder
public import Email

extension Chargebee.Path {
    public struct ItemPrice: Sendable {
        package let contract: ChargebeeContracts.API
        package let itemPriceId: String
    }
}

extension Chargebee.Path {
    public func itemPrice(_ itemPriceId: String) -> Chargebee.Path.ItemPrice { .init(contract: contract, itemPriceId: itemPriceId) }
}

extension Chargebee.Path.ItemPrice {
    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.ItemPrices.Reply.Get {
        try await self.contract.itemPrices.get(
            itemPriceId: self.itemPriceId,
            ChargebeeContracts6.ItemPrices.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func update(
        _ headers: ChargebeeContracts6.ItemPrices.Request.UpdateHeaders,
        _ request: ChargebeeContracts6.ItemPrices.Request.Update
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.ItemPrices.Reply.Update {
        try await self.contract.itemPrices.update(itemPriceId: self.itemPriceId, headers, request)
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
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.ItemPrices.Reply.Delete {
        try await self.contract.itemPrices.delete(
            itemPriceId: self.itemPriceId,
            ChargebeeContracts6.ItemPrices.Request.DeleteHeaders(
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

    public func differentialPrices(
        _ headers: ChargebeeContracts6.ItemPrices.Request.DifferentialPricesHeaders,
        _ request: ChargebeeContracts6.ItemPrices.Request.DifferentialPrices
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.ItemPrices.Reply.DifferentialPrices {
        try await self.contract.itemPrices.differentialPrices(itemPriceId: self.itemPriceId, headers, request)
    }
}
