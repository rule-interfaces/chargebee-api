public import Chargebee_Contracts_4
public import Chargebee_Types

extension Chargebee.Path.HostedPages {
    public struct PreCancel: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.HostedPages {
    public var preCancel: Chargebee.Path.HostedPages.PreCancel { .init(contract: contract) }
}

extension Chargebee.Path.HostedPages.PreCancel {
    public func create(
        _ headers: ChargebeeContracts4.HostedPages.PreCancel.Request.CreateHeaders,
        _ request: ChargebeeContracts4.HostedPages.PreCancel.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.HostedPages.PreCancel.Reply.Create {
        try await self.contract.hostedPages.preCancel.create(headers, request)
    }
}
