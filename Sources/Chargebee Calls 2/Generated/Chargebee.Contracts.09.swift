public import Chargebee_Calls_1
public import Chargebee_Contracts_7
public import Coder
public import Email

extension Chargebee.Path {
    public struct Pc2MigrationItems: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var pc2MigrationItems: Chargebee.Path.Pc2MigrationItems { .init(contract: contract) }
}

extension Chargebee.Path.Pc2MigrationItems {
    public func list(
        pc2MigrationItemFamily: ChargebeeContracts7.Pc2MigrationItems.Request.ListQuery.Pc2MigrationItemFamily,
        limit: Int32? = nil,
        offset: String? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Pc2MigrationItems.Reply.List {
        try await self.contract.pc2MigrationItems.list(
            ChargebeeContracts7.Pc2MigrationItems.Request.ListQuery(pc2MigrationItemFamily: pc2MigrationItemFamily, limit: limit, offset: offset),
            ChargebeeContracts7.Pc2MigrationItems.Request.ListHeaders(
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
        pc1Type: ChargebeeContracts7.Pc2MigrationItems.Request.Create.Pc1Type,
        pc2MigrationId: String,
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
        pc2MigrationItemPrices: ChargebeeContracts7.Pc2MigrationItems.Request.Create.Pc2MigrationItemPrices? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Pc2MigrationItems.Reply.Create {
        try await self.contract.pc2MigrationItems.create(
            ChargebeeContracts7.Pc2MigrationItems.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts7.Pc2MigrationItems.Request.Create(
                id: id,
                name: name,
                pc1Type: pc1Type,
                pc2MigrationId: pc2MigrationId,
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
}
