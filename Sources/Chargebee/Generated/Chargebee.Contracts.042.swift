public import Chargebee_Contracts_4
public import Chargebee_Types

extension Chargebee.Path {
    public struct HostedPages: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var hostedPages: Chargebee.Path.HostedPages { .init(contract: contract) }
}

extension Chargebee.Path.HostedPages {
    public func list(
        _ query: ChargebeeContracts4.HostedPages.Request.ListQuery,
        _ headers: ChargebeeContracts4.HostedPages.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.HostedPages.Reply.List {
        try await self.contract.hostedPages.list(query, headers)
    }
}
