public import Chargebee_Contracts_4
public import Chargebee_Types

extension Chargebee.Path.HostedPages {
    public struct RetrieveAgreementPdf: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.HostedPages {
    public var retrieveAgreementPdf: Chargebee.Path.HostedPages.RetrieveAgreementPdf { .init(contract: contract) }
}

extension Chargebee.Path.HostedPages.RetrieveAgreementPdf {
    public func create(
        _ headers: ChargebeeContracts4.HostedPages.RetrieveAgreementPdf.Request.CreateHeaders,
        _ request: ChargebeeContracts4.HostedPages.RetrieveAgreementPdf.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.HostedPages.RetrieveAgreementPdf.Reply.Create {
        try await self.contract.hostedPages.retrieveAgreementPdf.create(headers, request)
    }
}
