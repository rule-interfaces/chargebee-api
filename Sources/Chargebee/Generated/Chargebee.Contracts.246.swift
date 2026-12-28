public import Chargebee_Contracts_7
public import Chargebee_Types
public import Coder
public import Email

extension Chargebee.Path {
    public struct BusinessEntity: Sendable {
        package let contract: ChargebeeContracts.API
        package let businessEntityId: String
    }
}

extension Chargebee.Path {
    public func businessEntity(_ businessEntityId: String) -> Chargebee.Path.BusinessEntity { .init(contract: contract, businessEntityId: businessEntityId) }
}

extension Chargebee.Path.BusinessEntity {
    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.BusinessEntities.Reply.Get {
        try await self.contract.businessEntities.get(
            businessEntityId: self.businessEntityId,
            ChargebeeContracts7.BusinessEntities.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func update(
        _ headers: ChargebeeContracts7.BusinessEntities.Request.UpdateHeaders,
        _ request: ChargebeeContracts7.BusinessEntities.Request.Update
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.BusinessEntities.Reply.Update {
        try await self.contract.businessEntities.update(businessEntityId: self.businessEntityId, headers, request)
    }
}
