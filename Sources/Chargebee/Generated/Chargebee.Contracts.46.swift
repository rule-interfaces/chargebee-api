public import Chargebee_Calls_1
public import Chargebee_Contracts_7
public import Coder
public import Email

extension Chargebee.Path {
    public struct OrganizationDetail: Sendable {
        package let contract: ChargebeeContracts.API
        package let organizationDetailId: String
    }
}

extension Chargebee.Path {
    public func organizationDetail(_ organizationDetailId: String) -> Chargebee.Path.OrganizationDetail { .init(contract: contract, organizationDetailId: organizationDetailId) }
}

extension Chargebee.Path.OrganizationDetail {
    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.OrganizationDetails.Reply.Get {
        try await self.contract.organizationDetails.get(
            organizationDetailId: self.organizationDetailId,
            ChargebeeContracts7.OrganizationDetails.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
