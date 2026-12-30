public import Chargebee_Contracts_4
public import Coder
public import Email

extension Chargebee.Path.Quotes {
    public struct CreateForChargeItemsAndCharges: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Quotes {
    public var createForChargeItemsAndCharges: Chargebee.Path.Quotes.CreateForChargeItemsAndCharges { .init(contract: contract) }
}

extension Chargebee.Path.Quotes.CreateForChargeItemsAndCharges {
    public func create(
        customerId: String,
        name: String? = nil,
        poNumber: String? = nil,
        notes: String? = nil,
        expiresAt: Int64? = nil,
        currencyCode: String? = nil,
        coupon: String? = nil,
        couponIds: [String]? = nil,
        netTermDays: Int32? = nil,
        billingAddress: ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create.BillingAddress? = nil,
        shippingAddress: ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create.ShippingAddress? = nil,
        itemPrices: ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create.ItemPrices? = nil,
        itemTiers: ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create.ItemTiers? = nil,
        charges: ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create.Charges? = nil,
        discounts: ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create.Discounts? = nil,
        taxProvidersFields: ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create.TaxProvidersFields? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Reply.Create {
        try await self.contract.quotes.createForChargeItemsAndCharges.create(
            ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create(
                customerId: customerId,
                name: name,
                poNumber: poNumber,
                notes: notes,
                expiresAt: expiresAt,
                currencyCode: currencyCode,
                coupon: coupon,
                couponIds: couponIds,
                netTermDays: netTermDays,
                billingAddress: billingAddress,
                shippingAddress: shippingAddress,
                itemPrices: itemPrices,
                itemTiers: itemTiers,
                charges: charges,
                discounts: discounts,
                taxProvidersFields: taxProvidersFields
            )
        )
    }
}
