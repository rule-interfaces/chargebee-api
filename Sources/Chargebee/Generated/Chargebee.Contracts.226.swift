public import Chargebee_Contracts_6
public import Chargebee_Types
public import Coder
public import Email

extension Chargebee.Path {
    public struct PaymentIntent: Sendable {
        package let contract: ChargebeeContracts.API
        package let paymentIntentId: String
    }
}

extension Chargebee.Path {
    public func paymentIntent(_ paymentIntentId: String) -> Chargebee.Path.PaymentIntent { .init(contract: contract, paymentIntentId: paymentIntentId) }
}

extension Chargebee.Path.PaymentIntent {
    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.PaymentIntents.Reply.Get {
        try await self.contract.paymentIntents.get(
            paymentIntentId: self.paymentIntentId,
            ChargebeeContracts6.PaymentIntents.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func update(
        _ headers: ChargebeeContracts6.PaymentIntents.Request.UpdateHeaders,
        _ request: ChargebeeContracts6.PaymentIntents.Request.Update
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.PaymentIntents.Reply.Update {
        try await self.contract.paymentIntents.update(paymentIntentId: self.paymentIntentId, headers, request)
    }
}
