public import Chargebee_Contracts_2
public import Coder
public import Email

extension Chargebee.Path.Customers {
    public struct Move: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Customers {
    public var move: Chargebee.Path.Customers.Move { .init(contract: contract) }
}

extension Chargebee.Path.Customers.Move {
    public func create(
        idAtFromSite: String,
        fromSite: String,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Move.Reply.Create {
        try await self.contract.customers.move.create(
            ChargebeeContracts2.Customers.Move.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts2.Customers.Move.Request.Create(idAtFromSite: idAtFromSite, fromSite: fromSite)
        )
    }
}
