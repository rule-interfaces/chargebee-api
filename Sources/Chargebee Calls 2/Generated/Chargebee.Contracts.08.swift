public import Chargebee_Calls_1
public import Chargebee_Contracts_7
public import Coder
public import Email

extension Chargebee.Path {
    public struct Pc2MigrationItemFamilies: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var pc2MigrationItemFamilies: Chargebee.Path.Pc2MigrationItemFamilies { .init(contract: contract) }
}

extension Chargebee.Path.Pc2MigrationItemFamilies {
    public func list(
        pc2MigrationId: ChargebeeContracts7.Pc2MigrationItemFamilies.Request.ListQuery.Pc2MigrationId,
        limit: Int32? = nil,
        offset: String? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Pc2MigrationItemFamilies.Reply.List {
        try await self.contract.pc2MigrationItemFamilies.list(
            ChargebeeContracts7.Pc2MigrationItemFamilies.Request.ListQuery(pc2MigrationId: pc2MigrationId, limit: limit, offset: offset),
            ChargebeeContracts7.Pc2MigrationItemFamilies.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func create(
        name: String,
        id: String,
        pc2MigrationId: String,
        description: String? = nil,
        isDefault: Bool? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Pc2MigrationItemFamilies.Reply.Create {
        try await self.contract.pc2MigrationItemFamilies.create(
            ChargebeeContracts7.Pc2MigrationItemFamilies.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts7.Pc2MigrationItemFamilies.Request.Create(name: name, id: id, pc2MigrationId: pc2MigrationId, description: description, isDefault: isDefault)
        )
    }
}
