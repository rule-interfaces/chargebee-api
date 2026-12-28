public import Chargebee_Contracts_4
public import Chargebee_Types

extension Chargebee.Path.HostedPages {
    public struct ManagePaymentSources: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.HostedPages {
    public var managePaymentSources: Chargebee.Path.HostedPages.ManagePaymentSources { .init(contract: contract) }
}

extension Chargebee.Path.HostedPages.ManagePaymentSources {
    public func create(
        _ headers: ChargebeeContracts4.HostedPages.ManagePaymentSources.Request.CreateHeaders,
        _ request: ChargebeeContracts4.HostedPages.ManagePaymentSources.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.HostedPages.ManagePaymentSources.Reply.Create {
        try await self.contract.hostedPages.managePaymentSources.create(headers, request)
    }
}
