public import Chargebee_Contracts_5
public import Coder
public import Email

extension Chargebee.Path {
    public struct Addresses: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var addresses: Chargebee.Path.Addresses { .init(contract: contract) }
}

extension Chargebee.Path.Addresses {
    public func get(
        subscriptionId: String,
        label: String,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Addresses.Reply.Get {
        try await self.contract.addresses.get(
            ChargebeeContracts5.Addresses.Request.GetQuery(subscriptionId: subscriptionId, label: label),
            ChargebeeContracts5.Addresses.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func update(
        subscriptionId: String,
        label: String,
        firstName: String? = nil,
        lastName: String? = nil,
        email: Coder::Coder.Text<Email::Email.Address>? = nil,
        company: String? = nil,
        phone: String? = nil,
        addr: String? = nil,
        extendedAddr: String? = nil,
        extendedAddr2: String? = nil,
        city: String? = nil,
        stateCode: String? = nil,
        state: String? = nil,
        zip: String? = nil,
        country: String? = nil,
        validationStatus: ChargebeeContracts5.Addresses.Request.Update.ValidationStatus? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Addresses.Reply.Update {
        try await self.contract.addresses.update(
            ChargebeeContracts5.Addresses.Request.UpdateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts5.Addresses.Request.Update(
                subscriptionId: subscriptionId,
                label: label,
                firstName: firstName,
                lastName: lastName,
                email: email,
                company: company,
                phone: phone,
                addr: addr,
                extendedAddr: extendedAddr,
                extendedAddr2: extendedAddr2,
                city: city,
                stateCode: stateCode,
                state: state,
                zip: zip,
                country: country,
                validationStatus: validationStatus
            )
        )
    }
}
