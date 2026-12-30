public import Chargebee_Contracts_7
public import Coder
public import Email

extension Chargebee.Path {
    public struct OrganizationDetails: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var organizationDetails: Chargebee.Path.OrganizationDetails { .init(contract: contract) }
}

extension Chargebee.Path.OrganizationDetails {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        businessEntityId: ChargebeeContracts7.OrganizationDetails.Request.ListQuery.BusinessEntityId? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.OrganizationDetails.Reply.List {
        try await self.contract.organizationDetails.list(
            ChargebeeContracts7.OrganizationDetails.Request.ListQuery(limit: limit, offset: offset, businessEntityId: businessEntityId),
            ChargebeeContracts7.OrganizationDetails.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func create(
        organizationName: String,
        addressLine1: String,
        city: String,
        state: String,
        zip: String,
        phone: String,
        email: Coder::Coder.Text<Email::Email.Address>? = nil,
        addressLine2: String? = nil,
        addressLine3: String? = nil,
        stateCode: String? = nil,
        countryCode: String? = nil,
        fax: String? = nil,
        website: String? = nil,
        isVatNumberPresent: Bool? = nil,
        vatNumber: String? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.OrganizationDetails.Reply.Create {
        try await self.contract.organizationDetails.create(
            ChargebeeContracts7.OrganizationDetails.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts7.OrganizationDetails.Request.Create(
                organizationName: organizationName,
                addressLine1: addressLine1,
                city: city,
                state: state,
                zip: zip,
                phone: phone,
                email: email,
                addressLine2: addressLine2,
                addressLine3: addressLine3,
                stateCode: stateCode,
                countryCode: countryCode,
                fax: fax,
                website: website,
                isVatNumberPresent: isVatNumberPresent,
                vatNumber: vatNumber
            )
        )
    }
}
