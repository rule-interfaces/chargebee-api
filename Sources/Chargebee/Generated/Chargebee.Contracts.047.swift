public import Chargebee_Contracts_4
public import Chargebee_Types

extension Chargebee.Path.HostedPages {
    public struct ViewVoucher: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.HostedPages {
    public var viewVoucher: Chargebee.Path.HostedPages.ViewVoucher { .init(contract: contract) }
}

extension Chargebee.Path.HostedPages.ViewVoucher {
    public func create(
        _ headers: ChargebeeContracts4.HostedPages.ViewVoucher.Request.CreateHeaders,
        _ request: ChargebeeContracts4.HostedPages.ViewVoucher.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.HostedPages.ViewVoucher.Reply.Create {
        try await self.contract.hostedPages.viewVoucher.create(headers, request)
    }
}
