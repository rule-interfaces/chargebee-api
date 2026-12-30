public import Chargebee_Contracts_2
public import Coder
public import Email
public import JSON

extension Chargebee.Path.Tokens {
    public struct CreateForCard: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Tokens {
    public var createForCard: Chargebee.Path.Tokens.CreateForCard { .init(contract: contract) }
}

extension Chargebee.Path.Tokens.CreateForCard {
    public func create(
        browserDetails: Chargebee.Encoded<JSON>? = nil,
        card: ChargebeeContracts2.Tokens.CreateForCard.Request.Create.Card? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Tokens.CreateForCard.Reply.Create {
        try await self.contract.tokens.createForCard.create(
            ChargebeeContracts2.Tokens.CreateForCard.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts2.Tokens.CreateForCard.Request.Create(browserDetails: browserDetails, card: card)
        )
    }
}
