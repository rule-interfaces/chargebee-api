public import Chargebee_Calls_1
public import Chargebee_Contracts_8
public import Coder
public import Email

extension Chargebee.Path {
    public struct OfferFulfillment: Sendable {
        package let contract: ChargebeeContracts.API
        package let offerFulfillmentId: String
    }
}

extension Chargebee.Path {
    public func offerFulfillment(_ offerFulfillmentId: String) -> Chargebee.Path.OfferFulfillment { .init(contract: contract, offerFulfillmentId: offerFulfillmentId) }
}

extension Chargebee.Path.OfferFulfillment {
    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.OfferFulfillments.Reply.Get {
        try await self.contract.offerFulfillments.get(
            offerFulfillmentId: self.offerFulfillmentId,
            ChargebeeContracts8.OfferFulfillments.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func update(
        id: String,
        status: ChargebeeContracts8.OfferFulfillments.Request.Update.Status,
        failureReason: String? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.OfferFulfillments.Reply.Update {
        try await self.contract.offerFulfillments.update(
            offerFulfillmentId: self.offerFulfillmentId,
            ChargebeeContracts8.OfferFulfillments.Request.UpdateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts8.OfferFulfillments.Request.Update(id: id, status: status, failureReason: failureReason)
        )
    }
}
