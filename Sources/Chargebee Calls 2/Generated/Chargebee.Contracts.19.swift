public import Chargebee_Calls_1
public import Chargebee_Contracts_7
public import Coder
public import Email

extension Chargebee.Path {
    public struct OmnichannelOneTimeOrders: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var omnichannelOneTimeOrders: Chargebee.Path.OmnichannelOneTimeOrders { .init(contract: contract) }
}

extension Chargebee.Path.OmnichannelOneTimeOrders {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        source: ChargebeeContracts7.OmnichannelOneTimeOrders.Request.ListQuery.Source? = nil,
        customerId: ChargebeeContracts7.OmnichannelOneTimeOrders.Request.ListQuery.CustomerId? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.OmnichannelOneTimeOrders.Reply.List {
        try await self.contract.omnichannelOneTimeOrders.list(
            ChargebeeContracts7.OmnichannelOneTimeOrders.Request.ListQuery(limit: limit, offset: offset, source: source, customerId: customerId),
            ChargebeeContracts7.OmnichannelOneTimeOrders.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
