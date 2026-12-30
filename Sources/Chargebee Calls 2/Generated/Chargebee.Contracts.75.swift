public import Chargebee_Calls_1
public import Chargebee_Contracts_2
public import Coder
public import Email

extension Chargebee.Path {
    public struct Token: Sendable {
        package let contract: ChargebeeContracts.API
        package let cbTokenId: String
    }
}

extension Chargebee.Path {
    public func token(_ cbTokenId: String) -> Chargebee.Path.Token { .init(contract: contract, cbTokenId: cbTokenId) }
}

extension Chargebee.Path.Token {
    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Tokens.Reply.Get {
        try await self.contract.tokens.get(
            cbTokenId: self.cbTokenId,
            ChargebeeContracts2.Tokens.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
