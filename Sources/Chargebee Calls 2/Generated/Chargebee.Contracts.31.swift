public import Chargebee_Calls_1
public import Chargebee_Contracts_8
public import Coder
public import Email
public import JSON

extension Chargebee.Path {
    public struct PersonalizedOffers: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var personalizedOffers: Chargebee.Path.PersonalizedOffers { .init(contract: contract) }
}

extension Chargebee.Path.PersonalizedOffers {
    public func create(
        customerId: String,
        firstName: String? = nil,
        lastName: String? = nil,
        email: Coder::Coder.Text<Email::Email.Address>? = nil,
        roles: [String]? = nil,
        externalUserId: String? = nil,
        subscriptionId: String? = nil,
        custom: Chargebee.Encoded<JSON>? = nil,
        requestContext: ChargebeeContracts8.PersonalizedOffers.Request.Create.RequestContext? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.PersonalizedOffers.Reply.Create {
        try await self.contract.personalizedOffers.create(
            ChargebeeContracts8.PersonalizedOffers.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts8.PersonalizedOffers.Request.Create(
                customerId: customerId,
                firstName: firstName,
                lastName: lastName,
                email: email,
                roles: roles,
                externalUserId: externalUserId,
                subscriptionId: subscriptionId,
                custom: custom,
                requestContext: requestContext
            )
        )
    }
}
