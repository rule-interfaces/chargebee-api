public import Chargebee_Calls_1
public import Chargebee_Contracts_7
public import Coder
public import Email

extension Chargebee.Path {
    public struct Pc2MigrationItem: Sendable {
        package let contract: ChargebeeContracts.API
        package let pc2MigrationItemId: String
    }
}

extension Chargebee.Path {
    public func pc2MigrationItem(_ pc2MigrationItemId: String) -> Chargebee.Path.Pc2MigrationItem { .init(contract: contract, pc2MigrationItemId: pc2MigrationItemId) }
}

extension Chargebee.Path.Pc2MigrationItem {
    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Pc2MigrationItems.Reply.Get {
        try await self.contract.pc2MigrationItems.get(
            pc2MigrationItemId: self.pc2MigrationItemId,
            ChargebeeContracts7.Pc2MigrationItems.Request.GetHeaders(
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
        id: String? = nil,
        pc2MigrationItemFamilyId: String? = nil,
        description: String? = nil,
        metadata: String? = nil,
        isGiftable: Bool? = nil,
        isShippable: Bool? = nil,
        enabledForCheckout: Bool? = nil,
        enabledInPortal: Bool? = nil,
        redirectUrl: String? = nil,
        isRecurring: Bool? = nil,
        giftClaimRedirectUrl: String? = nil,
        includedInMrr: Bool? = nil,
        unit: String? = nil,
        pc2MigrationItemPrices: ChargebeeContracts7.Pc2MigrationItems.Request.Update.Pc2MigrationItemPrices? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Pc2MigrationItems.Reply.Update {
        try await self.contract.pc2MigrationItems.update(
            pc2MigrationItemId: self.pc2MigrationItemId,
            ChargebeeContracts7.Pc2MigrationItems.Request.UpdateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts7.Pc2MigrationItems.Request.Update(
                name: name,
                id: id,
                pc2MigrationItemFamilyId: pc2MigrationItemFamilyId,
                description: description,
                metadata: metadata,
                isGiftable: isGiftable,
                isShippable: isShippable,
                enabledForCheckout: enabledForCheckout,
                enabledInPortal: enabledInPortal,
                redirectUrl: redirectUrl,
                isRecurring: isRecurring,
                giftClaimRedirectUrl: giftClaimRedirectUrl,
                includedInMrr: includedInMrr,
                unit: unit,
                pc2MigrationItemPrices: pc2MigrationItemPrices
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
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Pc2MigrationItems.Reply.Delete {
        try await self.contract.pc2MigrationItems.delete(
            pc2MigrationItemId: self.pc2MigrationItemId,
            ChargebeeContracts7.Pc2MigrationItems.Request.DeleteHeaders(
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
}
