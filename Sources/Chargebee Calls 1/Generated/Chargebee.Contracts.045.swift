public import Chargebee_Contracts_4
public import Coder
public import Email

extension Chargebee.Path {
    public struct HostedPages: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var hostedPages: Chargebee.Path.HostedPages { .init(contract: contract) }
}

extension Chargebee.Path.HostedPages {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        id: ChargebeeContracts4.HostedPages.Request.ListQuery.Id? = nil,
        type: ChargebeeContracts4.HostedPages.Request.ListQuery.TypeValue? = nil,
        state: ChargebeeContracts4.HostedPages.Request.ListQuery.State? = nil,
        updatedAt: ChargebeeContracts4.HostedPages.Request.ListQuery.UpdatedAt? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.HostedPages.Reply.List {
        try await self.contract.hostedPages.list(
            ChargebeeContracts4.HostedPages.Request.ListQuery(limit: limit, offset: offset, id: id, type: type, state: state, updatedAt: updatedAt),
            ChargebeeContracts4.HostedPages.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
