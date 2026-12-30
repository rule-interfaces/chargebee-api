public import Chargebee_Calls_1
public import Chargebee_Contracts_3
public import Coder
public import Email

extension Chargebee.Path {
    public struct UnbilledCharge: Sendable {
        package let contract: ChargebeeContracts.API
        package let unbilledChargeId: String
    }
}

extension Chargebee.Path {
    public func unbilledCharge(_ unbilledChargeId: String) -> Chargebee.Path.UnbilledCharge { .init(contract: contract, unbilledChargeId: unbilledChargeId) }
}

extension Chargebee.Path.UnbilledCharge {
    public func delete(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.UnbilledCharges.Reply.Delete {
        try await self.contract.unbilledCharges.delete(
            unbilledChargeId: self.unbilledChargeId,
            ChargebeeContracts3.UnbilledCharges.Request.DeleteHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
