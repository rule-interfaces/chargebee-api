public import Chargebee_Contracts_7
public import Chargebee_Types
public import Coder
public import Email

extension Chargebee.Path {
    public struct Pc2MigrationItemPrice: Sendable {
        package let contract: ChargebeeContracts.API
        package let pc2MigrationItemPriceId: String
    }
}

extension Chargebee.Path {
    public func pc2MigrationItemPrice(_ pc2MigrationItemPriceId: String) -> Chargebee.Path.Pc2MigrationItemPrice { .init(contract: contract, pc2MigrationItemPriceId: pc2MigrationItemPriceId) }
}

extension Chargebee.Path.Pc2MigrationItemPrice {
    public func delete(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Pc2MigrationItemPrices.Reply.Delete {
        try await self.contract.pc2MigrationItemPrices.delete(
            pc2MigrationItemPriceId: self.pc2MigrationItemPriceId,
            ChargebeeContracts7.Pc2MigrationItemPrices.Request.DeleteHeaders(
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
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Pc2MigrationItemPrices.Reply.Get {
        try await self.contract.pc2MigrationItemPrices.get(
            pc2MigrationItemPriceId: self.pc2MigrationItemPriceId,
            ChargebeeContracts7.Pc2MigrationItemPrices.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func update(
        _ headers: ChargebeeContracts7.Pc2MigrationItemPrices.Request.UpdateHeaders,
        _ request: ChargebeeContracts7.Pc2MigrationItemPrices.Request.Update
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Pc2MigrationItemPrices.Reply.Update {
        try await self.contract.pc2MigrationItemPrices.update(pc2MigrationItemPriceId: self.pc2MigrationItemPriceId, headers, request)
    }
}
