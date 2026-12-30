public import Chargebee_Contracts_4
public import Coder
public import Email

extension Chargebee.Path.Estimates {
    public struct GiftSubscriptionForItems: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Estimates {
    public var giftSubscriptionForItems: Chargebee.Path.Estimates.GiftSubscriptionForItems { .init(contract: contract) }
}

extension Chargebee.Path.Estimates.GiftSubscriptionForItems {
    public func create(
        couponIds: [String]? = nil,
        gift: ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.Create.Gift? = nil,
        gifter: ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.Create.Gifter? = nil,
        giftReceiver: ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.Create.GiftReceiver? = nil,
        paymentIntent: ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.Create.PaymentIntent? = nil,
        shippingAddress: ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.Create.ShippingAddress? = nil,
        subscriptionItems: ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.Create.SubscriptionItems? = nil,
        itemTiers: ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.Create.ItemTiers? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Reply.Create {
        try await self.contract.estimates.giftSubscriptionForItems.create(
            ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.Create(
                couponIds: couponIds,
                gift: gift,
                gifter: gifter,
                giftReceiver: giftReceiver,
                paymentIntent: paymentIntent,
                shippingAddress: shippingAddress,
                subscriptionItems: subscriptionItems,
                itemTiers: itemTiers
            )
        )
    }
}
