public import Chargebee_Calls_1
public import Chargebee_Contracts_4
public import Coder
public import Email

extension Chargebee.Path {
    public struct Dispute: Sendable {
        package let contract: ChargebeeContracts.API
        package let disputeId: String
    }
}

extension Chargebee.Path {
    public func dispute(_ disputeId: String) -> Chargebee.Path.Dispute { .init(contract: contract, disputeId: disputeId) }
}

extension Chargebee.Path.Dispute {
    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Disputes.Reply.Get {
        try await self.contract.disputes.get(
            disputeId: self.disputeId,
            ChargebeeContracts4.Disputes.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
