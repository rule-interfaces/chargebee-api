public import Chargebee_Contracts_6
public import Chargebee_Types
public import Coder
public import Email

extension Chargebee.Path {
    public struct ItemFamily: Sendable {
        package let contract: ChargebeeContracts.API
        package let itemFamilyId: String
    }
}

extension Chargebee.Path {
    public func itemFamily(_ itemFamilyId: String) -> Chargebee.Path.ItemFamily { .init(contract: contract, itemFamilyId: itemFamilyId) }
}

extension Chargebee.Path.ItemFamily {
    public func delete(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.ItemFamilies.Reply.Delete {
        try await self.contract.itemFamilies.delete(
            itemFamilyId: self.itemFamilyId,
            ChargebeeContracts6.ItemFamilies.Request.DeleteHeaders(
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
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.ItemFamilies.Reply.Get {
        try await self.contract.itemFamilies.get(
            itemFamilyId: self.itemFamilyId,
            ChargebeeContracts6.ItemFamilies.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func update(
        _ headers: ChargebeeContracts6.ItemFamilies.Request.UpdateHeaders,
        _ request: ChargebeeContracts6.ItemFamilies.Request.Update
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.ItemFamilies.Reply.Update {
        try await self.contract.itemFamilies.update(itemFamilyId: self.itemFamilyId, headers, request)
    }
}
