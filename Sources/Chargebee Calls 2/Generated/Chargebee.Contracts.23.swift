public import Chargebee_Calls_1
public import Chargebee_Contracts_7
public import Coder
public import Email

extension Chargebee.Path {
    public struct Meters: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var meters: Chargebee.Path.Meters { .init(contract: contract) }
}

extension Chargebee.Path.Meters {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        name: ChargebeeContracts7.Meters.Request.ListQuery.Name? = nil,
        sortBy: ChargebeeContracts7.Meters.Request.ListQuery.SortBy? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Meters.Reply.List {
        try await self.contract.meters.list(
            ChargebeeContracts7.Meters.Request.ListQuery(limit: limit, offset: offset, name: name, sortBy: sortBy),
            ChargebeeContracts7.Meters.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
