public import Chargebee_Calls_1
public import Chargebee_Contracts_7
public import Coder
public import Email

extension Chargebee.Path.Currencies {
    public struct List: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Currencies {
    public var list: Chargebee.Path.Currencies.List { .init(contract: contract) }
}

extension Chargebee.Path.Currencies.List {
    public func get(
        limit: Int32? = nil,
        offset: String? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Currencies.List.Reply.Get {
        try await self.contract.currencies.list.get(
            ChargebeeContracts7.Currencies.List.Request.GetQuery(limit: limit, offset: offset),
            ChargebeeContracts7.Currencies.List.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
