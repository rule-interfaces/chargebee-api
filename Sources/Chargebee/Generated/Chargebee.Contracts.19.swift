public import Chargebee_Calls_1
public import Chargebee_Contracts_5
public import Coder
public import Email

extension Chargebee.Path {
    public struct Event: Sendable {
        package let contract: ChargebeeContracts.API
        package let eventId: String
    }
}

extension Chargebee.Path {
    public func event(_ eventId: String) -> Chargebee.Path.Event { .init(contract: contract, eventId: eventId) }
}

extension Chargebee.Path.Event {
    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Events.Reply.Get {
        try await self.contract.events.get(
            eventId: self.eventId,
            ChargebeeContracts5.Events.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
