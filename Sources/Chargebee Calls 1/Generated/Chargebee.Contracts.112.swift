public import Chargebee_Contracts_6
public import Coder
public import Email
public import JSON

extension Chargebee.Path {
    public struct ItemPrices: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var itemPrices: Chargebee.Path.ItemPrices { .init(contract: contract) }
}

extension Chargebee.Path.ItemPrices {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        id: ChargebeeContracts6.ItemPrices.Request.ListQuery.Id? = nil,
        name: ChargebeeContracts6.ItemPrices.Request.ListQuery.Name? = nil,
        pricingModel: ChargebeeContracts6.ItemPrices.Request.ListQuery.PricingModel? = nil,
        itemId: ChargebeeContracts6.ItemPrices.Request.ListQuery.ItemId? = nil,
        itemFamilyId: ChargebeeContracts6.ItemPrices.Request.ListQuery.ItemFamilyId? = nil,
        itemType: ChargebeeContracts6.ItemPrices.Request.ListQuery.ItemType? = nil,
        currencyCode: ChargebeeContracts6.ItemPrices.Request.ListQuery.CurrencyCode? = nil,
        priceVariantId: ChargebeeContracts6.ItemPrices.Request.ListQuery.PriceVariantId? = nil,
        trialPeriod: ChargebeeContracts6.ItemPrices.Request.ListQuery.TrialPeriod? = nil,
        trialPeriodUnit: ChargebeeContracts6.ItemPrices.Request.ListQuery.TrialPeriodUnit? = nil,
        status: ChargebeeContracts6.ItemPrices.Request.ListQuery.Status? = nil,
        updatedAt: ChargebeeContracts6.ItemPrices.Request.ListQuery.UpdatedAt? = nil,
        businessEntityId: ChargebeeContracts6.ItemPrices.Request.ListQuery.BusinessEntityId? = nil,
        includeSiteLevelResources: ChargebeeContracts6.ItemPrices.Request.ListQuery.IncludeSiteLevelResources? = nil,
        periodUnit: ChargebeeContracts6.ItemPrices.Request.ListQuery.PeriodUnit? = nil,
        period: ChargebeeContracts6.ItemPrices.Request.ListQuery.Period? = nil,
        channel: ChargebeeContracts6.ItemPrices.Request.ListQuery.Channel? = nil,
        sortBy: ChargebeeContracts6.ItemPrices.Request.ListQuery.SortBy? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.ItemPrices.Reply.List {
        try await self.contract.itemPrices.list(
            ChargebeeContracts6.ItemPrices.Request.ListQuery(
                limit: limit,
                offset: offset,
                id: id,
                name: name,
                pricingModel: pricingModel,
                itemId: itemId,
                itemFamilyId: itemFamilyId,
                itemType: itemType,
                currencyCode: currencyCode,
                priceVariantId: priceVariantId,
                trialPeriod: trialPeriod,
                trialPeriodUnit: trialPeriodUnit,
                status: status,
                updatedAt: updatedAt,
                businessEntityId: businessEntityId,
                includeSiteLevelResources: includeSiteLevelResources,
                periodUnit: periodUnit,
                period: period,
                channel: channel,
                sortBy: sortBy
            ),
            ChargebeeContracts6.ItemPrices.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func create(
        id: String,
        name: String,
        itemId: String,
        description: String? = nil,
        invoiceNotes: String? = nil,
        prorationType: ChargebeeContracts6.ItemPrices.Request.Create.ProrationType? = nil,
        externalName: String? = nil,
        currencyCode: String? = nil,
        priceVariantId: String? = nil,
        isTaxable: Bool? = nil,
        freeQuantity: Int32? = nil,
        freeQuantityInDecimal: String? = nil,
        metadata: Chargebee.Encoded<JSON>? = nil,
        showDescriptionInInvoices: Bool? = nil,
        showDescriptionInQuotes: Bool? = nil,
        usageAccumulationResetFrequency: ChargebeeContracts6.ItemPrices.Request.Create.UsageAccumulationResetFrequency? = nil,
        businessEntityId: String? = nil,
        pricingModel: ChargebeeContracts6.ItemPrices.Request.Create.PricingModel? = nil,
        price: Int64? = nil,
        priceInDecimal: String? = nil,
        periodUnit: ChargebeeContracts6.ItemPrices.Request.Create.PeriodUnit? = nil,
        period: Int32? = nil,
        trialPeriodUnit: ChargebeeContracts6.ItemPrices.Request.Create.TrialPeriodUnit? = nil,
        trialPeriod: Int32? = nil,
        shippingPeriod: Int32? = nil,
        shippingPeriodUnit: ChargebeeContracts6.ItemPrices.Request.Create.ShippingPeriodUnit? = nil,
        billingCycles: Int32? = nil,
        trialEndAction: ChargebeeContracts6.ItemPrices.Request.Create.TrialEndAction? = nil,
        taxDetail: ChargebeeContracts6.ItemPrices.Request.Create.TaxDetail? = nil,
        accountingDetail: ChargebeeContracts6.ItemPrices.Request.Create.AccountingDetail? = nil,
        tiers: ChargebeeContracts6.ItemPrices.Request.Create.Tiers? = nil,
        taxProvidersFields: ChargebeeContracts6.ItemPrices.Request.Create.TaxProvidersFields? = nil,
        additional: [String: String] = [:],
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.ItemPrices.Reply.Create {
        try await self.contract.itemPrices.create(
            ChargebeeContracts6.ItemPrices.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts6.ItemPrices.Request.Create(
                id: id,
                name: name,
                itemId: itemId,
                description: description,
                invoiceNotes: invoiceNotes,
                prorationType: prorationType,
                externalName: externalName,
                currencyCode: currencyCode,
                priceVariantId: priceVariantId,
                isTaxable: isTaxable,
                freeQuantity: freeQuantity,
                freeQuantityInDecimal: freeQuantityInDecimal,
                metadata: metadata,
                showDescriptionInInvoices: showDescriptionInInvoices,
                showDescriptionInQuotes: showDescriptionInQuotes,
                usageAccumulationResetFrequency: usageAccumulationResetFrequency,
                businessEntityId: businessEntityId,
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
                taxDetail: taxDetail,
                accountingDetail: accountingDetail,
                tiers: tiers,
                taxProvidersFields: taxProvidersFields,
                additional: additional
            )
        )
    }
}
