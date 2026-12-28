public import Chargebee_Contracts_4
public import Chargebee_Types

extension Chargebee.Path.HostedPages {
    public struct AcceptQuote: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.HostedPages {
    public var acceptQuote: Chargebee.Path.HostedPages.AcceptQuote { .init(contract: contract) }
}

extension Chargebee.Path.HostedPages.AcceptQuote {
    public func create(
        _ headers: ChargebeeContracts4.HostedPages.AcceptQuote.Request.CreateHeaders,
        _ request: ChargebeeContracts4.HostedPages.AcceptQuote.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.HostedPages.AcceptQuote.Reply.Create {
        try await self.contract.hostedPages.acceptQuote.create(headers, request)
    }
}
