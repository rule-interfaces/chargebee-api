public import Chargebee_Contracts_6
public import Coder
public import Email
public import JSON

extension Chargebee.Path {
    public struct Items: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var items: Chargebee.Path.Items { .init(contract: contract) }
}

extension Chargebee.Path.Items {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        id: ChargebeeContracts6.Items.Request.ListQuery.Id? = nil,
        itemFamilyId: ChargebeeContracts6.Items.Request.ListQuery.ItemFamilyId? = nil,
        type: ChargebeeContracts6.Items.Request.ListQuery.TypeValue? = nil,
        name: ChargebeeContracts6.Items.Request.ListQuery.Name? = nil,
        itemApplicability: ChargebeeContracts6.Items.Request.ListQuery.ItemApplicability? = nil,
        status: ChargebeeContracts6.Items.Request.ListQuery.Status? = nil,
        isGiftable: ChargebeeContracts6.Items.Request.ListQuery.IsGiftable? = nil,
        updatedAt: ChargebeeContracts6.Items.Request.ListQuery.UpdatedAt? = nil,
        enabledForCheckout: ChargebeeContracts6.Items.Request.ListQuery.EnabledForCheckout? = nil,
        enabledInPortal: ChargebeeContracts6.Items.Request.ListQuery.EnabledInPortal? = nil,
        metered: ChargebeeContracts6.Items.Request.ListQuery.Metered? = nil,
        usageCalculation: ChargebeeContracts6.Items.Request.ListQuery.UsageCalculation? = nil,
        channel: ChargebeeContracts6.Items.Request.ListQuery.Channel? = nil,
        businessEntityId: ChargebeeContracts6.Items.Request.ListQuery.BusinessEntityId? = nil,
        includeSiteLevelResources: ChargebeeContracts6.Items.Request.ListQuery.IncludeSiteLevelResources? = nil,
        sortBy: ChargebeeContracts6.Items.Request.ListQuery.SortBy? = nil,
        bundleConfiguration: ChargebeeContracts6.Items.Request.ListQuery.BundleConfiguration? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.Items.Reply.List {
        try await self.contract.items.list(
            ChargebeeContracts6.Items.Request.ListQuery(
                limit: limit,
                offset: offset,
                id: id,
                itemFamilyId: itemFamilyId,
                type: type,
                name: name,
                itemApplicability: itemApplicability,
                status: status,
                isGiftable: isGiftable,
                updatedAt: updatedAt,
                enabledForCheckout: enabledForCheckout,
                enabledInPortal: enabledInPortal,
                metered: metered,
                usageCalculation: usageCalculation,
                channel: channel,
                businessEntityId: businessEntityId,
                includeSiteLevelResources: includeSiteLevelResources,
                sortBy: sortBy,
                bundleConfiguration: bundleConfiguration
            ),
            ChargebeeContracts6.Items.Request.ListHeaders(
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
        type: ChargebeeContracts6.Items.Request.Create.TypeValue,
        itemFamilyId: String,
        description: String? = nil,
        isGiftable: Bool? = nil,
        isShippable: Bool? = nil,
        externalName: String? = nil,
        enabledInPortal: Bool? = nil,
        redirectUrl: String? = nil,
        enabledForCheckout: Bool? = nil,
        itemApplicability: ChargebeeContracts6.Items.Request.Create.ItemApplicability? = nil,
        applicableItems: [String]? = nil,
        unit: String? = nil,
        giftClaimRedirectUrl: String? = nil,
        includedInMrr: Bool? = nil,
        metered: Bool? = nil,
        usageCalculation: ChargebeeContracts6.Items.Request.Create.UsageCalculation? = nil,
        isPercentagePricing: Bool? = nil,
        metadata: Chargebee.Encoded<JSON>? = nil,
        businessEntityId: String? = nil,
        bundleConfiguration: ChargebeeContracts6.Items.Request.Create.BundleConfiguration? = nil,
        bundleItemsToAdd: ChargebeeContracts6.Items.Request.Create.BundleItemsToAdd? = nil,
        additional: [String: String] = [:],
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.Items.Reply.Create {
        try await self.contract.items.create(
            ChargebeeContracts6.Items.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts6.Items.Request.Create(
                id: id,
                name: name,
                type: type,
                itemFamilyId: itemFamilyId,
                description: description,
                isGiftable: isGiftable,
                isShippable: isShippable,
                externalName: externalName,
                enabledInPortal: enabledInPortal,
                redirectUrl: redirectUrl,
                enabledForCheckout: enabledForCheckout,
                itemApplicability: itemApplicability,
                applicableItems: applicableItems,
                unit: unit,
                giftClaimRedirectUrl: giftClaimRedirectUrl,
                includedInMrr: includedInMrr,
                metered: metered,
                usageCalculation: usageCalculation,
                isPercentagePricing: isPercentagePricing,
                metadata: metadata,
                businessEntityId: businessEntityId,
                bundleConfiguration: bundleConfiguration,
                bundleItemsToAdd: bundleItemsToAdd,
                additional: additional
            )
        )
    }
}
