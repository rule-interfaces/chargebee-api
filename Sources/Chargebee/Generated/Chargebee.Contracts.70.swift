public import Chargebee_Calls_1
public import Chargebee_Contracts_8
public import Coder
public import Email

extension Chargebee.Path {
    public struct Einvoice: Sendable {
        package let contract: ChargebeeContracts.API
        package let einvoiceId: String
    }
}

extension Chargebee.Path {
    public func einvoice(_ einvoiceId: String) -> Chargebee.Path.Einvoice { .init(contract: contract, einvoiceId: einvoiceId) }
}

extension Chargebee.Path.Einvoice {
    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.Einvoices.Reply.Get {
        try await self.contract.einvoices.get(
            einvoiceId: self.einvoiceId,
            ChargebeeContracts8.Einvoices.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
