public import Chargebee_Calls_1
public import Chargebee_Contracts_8
public import Coder
public import Email
public import JSON

extension Chargebee.Path {
    public struct PromotionalGrants: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var promotionalGrants: Chargebee.Path.PromotionalGrants { .init(contract: contract) }
}

extension Chargebee.Path.PromotionalGrants {
    public func create(
        subscriptionId: String,
        unitId: String,
        amount: String,
        expiresAt: Int64,
        id: String? = nil,
        effectiveFrom: Int64? = nil,
        metadata: Chargebee.Encoded<JSON>? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.PromotionalGrants.Reply.Create {
        try await self.contract.promotionalGrants.create(
            ChargebeeContracts8.PromotionalGrants.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts8.PromotionalGrants.Request.Create(
                subscriptionId: subscriptionId,
                unitId: unitId,
                amount: amount,
                expiresAt: expiresAt,
                id: id,
                effectiveFrom: effectiveFrom,
                metadata: metadata
            )
        )
    }
}
