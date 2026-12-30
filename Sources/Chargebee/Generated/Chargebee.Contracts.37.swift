public import Chargebee_Calls_1
public import Chargebee_Contracts_6
public import Coder
public import Email

extension Chargebee.Path {
    public struct DifferentialPrice: Sendable {
        package let contract: ChargebeeContracts.API
        package let differentialPriceId: String
    }
}

extension Chargebee.Path {
    public func differentialPrice(_ differentialPriceId: String) -> Chargebee.Path.DifferentialPrice { .init(contract: contract, differentialPriceId: differentialPriceId) }
}

extension Chargebee.Path.DifferentialPrice {
    public func delete(
        itemPriceId: String,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.DifferentialPrices.Reply.Delete {
        try await self.contract.differentialPrices.delete(
            differentialPriceId: self.differentialPriceId,
            ChargebeeContracts6.DifferentialPrices.Request.DeleteHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts6.DifferentialPrices.Request.Delete(itemPriceId: itemPriceId)
        )
    }

    public func get(
        itemPriceId: String,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.DifferentialPrices.Reply.Get {
        try await self.contract.differentialPrices.get(
            differentialPriceId: self.differentialPriceId,
            ChargebeeContracts6.DifferentialPrices.Request.GetQuery(itemPriceId: itemPriceId),
            ChargebeeContracts6.DifferentialPrices.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func update(
        itemPriceId: String,
        price: Int64? = nil,
        priceInDecimal: String? = nil,
        parentPeriods: ChargebeeContracts6.DifferentialPrices.Request.Update.ParentPeriods? = nil,
        tiers: ChargebeeContracts6.DifferentialPrices.Request.Update.Tiers? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.DifferentialPrices.Reply.Update {
        try await self.contract.differentialPrices.update(
            differentialPriceId: self.differentialPriceId,
            ChargebeeContracts6.DifferentialPrices.Request.UpdateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts6.DifferentialPrices.Request.Update(itemPriceId: itemPriceId, price: price, priceInDecimal: priceInDecimal, parentPeriods: parentPeriods, tiers: tiers)
        )
    }
}
