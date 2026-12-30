public import Chargebee_Contracts_5
public import Coder
public import Email

extension Chargebee.Path.Exports {
    public struct Coupons: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Exports {
    public var coupons: Chargebee.Path.Exports.Coupons { .init(contract: contract) }
}

extension Chargebee.Path.Exports.Coupons {
    public func create(
        currencyCode: ChargebeeContracts5.Exports.Coupons.Request.Create.CurrencyCode? = nil,
        applicableItemPriceIds: ChargebeeContracts5.Exports.Coupons.Request.Create.ApplicableItemPriceIds? = nil,
        coupon: ChargebeeContracts5.Exports.Coupons.Request.Create.Coupon? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.Coupons.Reply.Create {
        try await self.contract.exports.coupons.create(
            ChargebeeContracts5.Exports.Coupons.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts5.Exports.Coupons.Request.Create(currencyCode: currencyCode, applicableItemPriceIds: applicableItemPriceIds, coupon: coupon)
        )
    }
}
