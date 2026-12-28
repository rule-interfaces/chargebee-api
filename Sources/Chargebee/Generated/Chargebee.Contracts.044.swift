public import Chargebee_Contracts_4
public import Chargebee_Types

extension Chargebee.Path.HostedPages {
    public struct ExtendSubscription: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.HostedPages {
    public var extendSubscription: Chargebee.Path.HostedPages.ExtendSubscription { .init(contract: contract) }
}

extension Chargebee.Path.HostedPages.ExtendSubscription {
    public func create(
        _ headers: ChargebeeContracts4.HostedPages.ExtendSubscription.Request.CreateHeaders,
        _ request: ChargebeeContracts4.HostedPages.ExtendSubscription.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.HostedPages.ExtendSubscription.Reply.Create {
        try await self.contract.hostedPages.extendSubscription.create(headers, request)
    }
}
