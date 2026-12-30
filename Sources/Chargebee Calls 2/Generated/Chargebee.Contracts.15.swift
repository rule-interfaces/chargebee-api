public import Chargebee_Calls_1
public import Chargebee_Contracts_7
public import Coder
public import Email

extension Chargebee.Path {
    public struct SitePcMetaRecords: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var sitePcMetaRecords: Chargebee.Path.SitePcMetaRecords { .init(contract: contract) }
}

extension Chargebee.Path.SitePcMetaRecords {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.SitePcMetaRecords.Reply.List {
        try await self.contract.sitePcMetaRecords.list(
            ChargebeeContracts7.SitePcMetaRecords.Request.ListQuery(limit: limit, offset: offset),
            ChargebeeContracts7.SitePcMetaRecords.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
