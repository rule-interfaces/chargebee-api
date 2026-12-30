public import Chargebee_Calls_1
public import Chargebee_Contracts_7
public import Coder
public import Email

extension Chargebee.Path {
    public struct Pc2MigrationItemPrices: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var pc2MigrationItemPrices: Chargebee.Path.Pc2MigrationItemPrices { .init(contract: contract) }
}

extension Chargebee.Path.Pc2MigrationItemPrices {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        pc2MigrationId: ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery.Pc2MigrationId? = nil,
        pc2MigrationItemId: ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery.Pc2MigrationItemId? = nil,
        isInvalidPc1Id: ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery.IsInvalidPc1Id? = nil,
        pc1ItemType: ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery.Pc1ItemType? = nil,
        isRecurring: ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery.IsRecurring? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Pc2MigrationItemPrices.Reply.List {
        try await self.contract.pc2MigrationItemPrices.list(
            ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery(
                limit: limit,
                offset: offset,
                pc2MigrationId: pc2MigrationId,
                pc2MigrationItemId: pc2MigrationItemId,
                isInvalidPc1Id: isInvalidPc1Id,
                pc1ItemType: pc1ItemType,
                isRecurring: isRecurring
            ),
            ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
