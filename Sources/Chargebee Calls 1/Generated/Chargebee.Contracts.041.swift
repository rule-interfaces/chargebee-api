public import Chargebee_Contracts_4
public import Coder
public import Email
public import JSON

extension Chargebee.Path.Gifts {
    public struct CreateForItems: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Gifts {
    public var createForItems: Chargebee.Path.Gifts.CreateForItems { .init(contract: contract) }
}

extension Chargebee.Path.Gifts.CreateForItems {
    public func create(
        scheduledAt: Int64? = nil,
        autoClaim: Bool? = nil,
        noExpiry: Bool? = nil,
        claimExpiryDate: Int64? = nil,
        couponIds: [String]? = nil,
        metaData: Chargebee.Encoded<JSON>? = nil,
        gifter: ChargebeeContracts4.Gifts.CreateForItems.Request.Create.Gifter? = nil,
        giftReceiver: ChargebeeContracts4.Gifts.CreateForItems.Request.Create.GiftReceiver? = nil,
        paymentIntent: ChargebeeContracts4.Gifts.CreateForItems.Request.Create.PaymentIntent? = nil,
        shippingAddress: ChargebeeContracts4.Gifts.CreateForItems.Request.Create.ShippingAddress? = nil,
        subscriptionItems: ChargebeeContracts4.Gifts.CreateForItems.Request.Create.SubscriptionItems? = nil,
        itemTiers: ChargebeeContracts4.Gifts.CreateForItems.Request.Create.ItemTiers? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Gifts.CreateForItems.Reply.Create {
        try await self.contract.gifts.createForItems.create(
            ChargebeeContracts4.Gifts.CreateForItems.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts4.Gifts.CreateForItems.Request.Create(
                scheduledAt: scheduledAt,
                autoClaim: autoClaim,
                noExpiry: noExpiry,
                claimExpiryDate: claimExpiryDate,
                couponIds: couponIds,
                metaData: metaData,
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
