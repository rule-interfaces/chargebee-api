public import Chargebee_Calls_1
public import Chargebee_Contracts_7
public import Coder
public import Email

extension Chargebee.Path.Pc2MigrationItems {
    public struct ApplicableItems: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Pc2MigrationItems {
    public var applicableItems: Chargebee.Path.Pc2MigrationItems.ApplicableItems { .init(contract: contract) }
}

extension Chargebee.Path.Pc2MigrationItems.ApplicableItems {
    public func list(
        isRecurring: ChargebeeContracts7.Pc2MigrationItems.ApplicableItems.Request.ListQuery.IsRecurring,
        limit: Int32? = nil,
        offset: String? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Pc2MigrationItems.ApplicableItems.Reply.List {
        try await self.contract.pc2MigrationItems.applicableItems.list(
            ChargebeeContracts7.Pc2MigrationItems.ApplicableItems.Request.ListQuery(isRecurring: isRecurring, limit: limit, offset: offset),
            ChargebeeContracts7.Pc2MigrationItems.ApplicableItems.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
