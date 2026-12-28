public import Chargebee_Contracts_4
public import Chargebee_Types

extension Chargebee.Path.HostedPages {
    public struct CollectNow: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.HostedPages {
    public var collectNow: Chargebee.Path.HostedPages.CollectNow { .init(contract: contract) }
}

extension Chargebee.Path.HostedPages.CollectNow {
    public func create(
        _ headers: ChargebeeContracts4.HostedPages.CollectNow.Request.CreateHeaders,
        _ request: ChargebeeContracts4.HostedPages.CollectNow.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.HostedPages.CollectNow.Reply.Create {
        try await self.contract.hostedPages.collectNow.create(headers, request)
    }
}
