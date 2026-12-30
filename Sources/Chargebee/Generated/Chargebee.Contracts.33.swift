public import Chargebee_Calls_1
public import Chargebee_Contracts_6
public import Coder
public import Email
public import JSON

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
        name: String? = nil,
        description: String? = nil,
        prorationType: ChargebeeContracts6.ItemPrices.Request.Update.ProrationType? = nil,
        priceVariantId: String? = nil,
        status: ChargebeeContracts6.ItemPrices.Request.Update.Status? = nil,
        externalName: String? = nil,
        usageAccumulationResetFrequency: ChargebeeContracts6.ItemPrices.Request.Update.UsageAccumulationResetFrequency? = nil,
        currencyCode: String? = nil,
        invoiceNotes: String? = nil,
        isTaxable: Bool? = nil,
        freeQuantity: Int32? = nil,
        freeQuantityInDecimal: String? = nil,
        metadata: Chargebee.Encoded<JSON>? = nil,
        pricingModel: ChargebeeContracts6.ItemPrices.Request.Update.PricingModel? = nil,
        price: Int64? = nil,
        priceInDecimal: String? = nil,
        periodUnit: ChargebeeContracts6.ItemPrices.Request.Update.PeriodUnit? = nil,
        period: Int32? = nil,
        trialPeriodUnit: ChargebeeContracts6.ItemPrices.Request.Update.TrialPeriodUnit? = nil,
        trialPeriod: Int32? = nil,
        shippingPeriod: Int32? = nil,
        shippingPeriodUnit: ChargebeeContracts6.ItemPrices.Request.Update.ShippingPeriodUnit? = nil,
        billingCycles: Int32? = nil,
        trialEndAction: ChargebeeContracts6.ItemPrices.Request.Update.TrialEndAction? = nil,
        showDescriptionInInvoices: Bool? = nil,
        showDescriptionInQuotes: Bool? = nil,
        taxDetail: ChargebeeContracts6.ItemPrices.Request.Update.TaxDetail? = nil,
        accountingDetail: ChargebeeContracts6.ItemPrices.Request.Update.AccountingDetail? = nil,
        tiers: ChargebeeContracts6.ItemPrices.Request.Update.Tiers? = nil,
        taxProvidersFields: ChargebeeContracts6.ItemPrices.Request.Update.TaxProvidersFields? = nil,
        additional: [String: String] = [:],
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.ItemPrices.Reply.Update {
        try await self.contract.itemPrices.update(
            itemPriceId: self.itemPriceId,
            ChargebeeContracts6.ItemPrices.Request.UpdateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts6.ItemPrices.Request.Update(
                name: name,
                description: description,
                prorationType: prorationType,
                priceVariantId: priceVariantId,
                status: status,
                externalName: externalName,
                usageAccumulationResetFrequency: usageAccumulationResetFrequency,
                currencyCode: currencyCode,
                invoiceNotes: invoiceNotes,
                isTaxable: isTaxable,
                freeQuantity: freeQuantity,
                freeQuantityInDecimal: freeQuantityInDecimal,
                metadata: metadata,
                pricingModel: pricingModel,
                price: price,
                priceInDecimal: priceInDecimal,
                periodUnit: periodUnit,
                period: period,
                trialPeriodUnit: trialPeriodUnit,
                trialPeriod: trialPeriod,
                shippingPeriod: shippingPeriod,
                shippingPeriodUnit: shippingPeriodUnit,
                billingCycles: billingCycles,
                trialEndAction: trialEndAction,
                showDescriptionInInvoices: showDescriptionInInvoices,
                showDescriptionInQuotes: showDescriptionInQuotes,
                taxDetail: taxDetail,
                accountingDetail: accountingDetail,
                tiers: tiers,
                taxProvidersFields: taxProvidersFields,
                additional: additional
            )
        )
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
        parentItemId: String,
        price: Int64? = nil,
        priceInDecimal: String? = nil,
        businessEntityId: String? = nil,
        parentPeriods: ChargebeeContracts6.ItemPrices.Request.DifferentialPrices.ParentPeriods? = nil,
        tiers: ChargebeeContracts6.ItemPrices.Request.DifferentialPrices.Tiers? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.ItemPrices.Reply.DifferentialPrices {
        try await self.contract.itemPrices.differentialPrices(
            itemPriceId: self.itemPriceId,
            ChargebeeContracts6.ItemPrices.Request.DifferentialPricesHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts6.ItemPrices.Request.DifferentialPrices(
                parentItemId: parentItemId,
                price: price,
                priceInDecimal: priceInDecimal,
                businessEntityId: businessEntityId,
                parentPeriods: parentPeriods,
                tiers: tiers
            )
        )
    }
}
