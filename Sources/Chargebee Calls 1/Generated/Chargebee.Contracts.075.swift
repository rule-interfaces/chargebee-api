public import Chargebee_Contracts_5
public import Coder
public import Email

extension Chargebee.Path.Usages {
    public struct Pdf: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Usages {
    public var pdf: Chargebee.Path.Usages.Pdf { .init(contract: contract) }
}

extension Chargebee.Path.Usages.Pdf {
    public func create(
        dispositionType: ChargebeeContracts5.Usages.Pdf.Request.Create.DispositionType? = nil,
        invoice: ChargebeeContracts5.Usages.Pdf.Request.Create.Invoice? = nil,
        groupBy: ChargebeeContracts5.Usages.Pdf.Request.Create.GroupBy? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Usages.Pdf.Reply.Create {
        try await self.contract.usages.pdf.create(
            ChargebeeContracts5.Usages.Pdf.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts5.Usages.Pdf.Request.Create(dispositionType: dispositionType, invoice: invoice, groupBy: groupBy)
        )
    }
}
