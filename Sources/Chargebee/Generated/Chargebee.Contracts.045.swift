public import Chargebee_Contracts_4
public import Chargebee_Types

extension Chargebee.Path.HostedPages {
    public struct Events: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.HostedPages {
    public var events: Chargebee.Path.HostedPages.Events { .init(contract: contract) }
}

extension Chargebee.Path.HostedPages.Events {
    public func create(
        _ headers: ChargebeeContracts4.HostedPages.Events.Request.CreateHeaders,
        _ request: ChargebeeContracts4.HostedPages.Events.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.HostedPages.Events.Reply.Create {
        try await self.contract.hostedPages.events.create(headers, request)
    }
}
