public import Chargebee_Calls_1
public import Chargebee_Contracts_6
public import Coder
public import Email
public import JSON

extension Chargebee.Path {
    public struct Item: Sendable {
        package let contract: ChargebeeContracts.API
        package let itemId: String
    }
}

extension Chargebee.Path {
    public func item(_ itemId: String) -> Chargebee.Path.Item { .init(contract: contract, itemId: itemId) }
}

extension Chargebee.Path.Item {
    public func delete(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.Items.Reply.Delete {
        try await self.contract.items.delete(
            itemId: self.itemId,
            ChargebeeContracts6.Items.Request.DeleteHeaders(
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

    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.Items.Reply.Get {
        try await self.contract.items.get(
            itemId: self.itemId,
            ChargebeeContracts6.Items.Request.GetHeaders(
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
        isShippable: Bool? = nil,
        externalName: String? = nil,
        itemFamilyId: String? = nil,
        enabledInPortal: Bool? = nil,
        redirectUrl: String? = nil,
        enabledForCheckout: Bool? = nil,
        itemApplicability: ChargebeeContracts6.Items.Request.Update.ItemApplicability? = nil,
        applicableItems: [String]? = nil,
        unit: String? = nil,
        giftClaimRedirectUrl: String? = nil,
        metadata: Chargebee.Encoded<JSON>? = nil,
        includedInMrr: Bool? = nil,
        status: ChargebeeContracts6.Items.Request.Update.Status? = nil,
        isPercentagePricing: Bool? = nil,
        bundleConfiguration: ChargebeeContracts6.Items.Request.Update.BundleConfiguration? = nil,
        bundleItemsToAdd: ChargebeeContracts6.Items.Request.Update.BundleItemsToAdd? = nil,
        bundleItemsToUpdate: ChargebeeContracts6.Items.Request.Update.BundleItemsToUpdate? = nil,
        bundleItemsToRemove: ChargebeeContracts6.Items.Request.Update.BundleItemsToRemove? = nil,
        additional: [String: String] = [:],
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.Items.Reply.Update {
        try await self.contract.items.update(
            itemId: self.itemId,
            ChargebeeContracts6.Items.Request.UpdateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts6.Items.Request.Update(
                name: name,
                description: description,
                isShippable: isShippable,
                externalName: externalName,
                itemFamilyId: itemFamilyId,
                enabledInPortal: enabledInPortal,
                redirectUrl: redirectUrl,
                enabledForCheckout: enabledForCheckout,
                itemApplicability: itemApplicability,
                applicableItems: applicableItems,
                unit: unit,
                giftClaimRedirectUrl: giftClaimRedirectUrl,
                metadata: metadata,
                includedInMrr: includedInMrr,
                status: status,
                isPercentagePricing: isPercentagePricing,
                bundleConfiguration: bundleConfiguration,
                bundleItemsToAdd: bundleItemsToAdd,
                bundleItemsToUpdate: bundleItemsToUpdate,
                bundleItemsToRemove: bundleItemsToRemove,
                additional: additional
            )
        )
    }
}
