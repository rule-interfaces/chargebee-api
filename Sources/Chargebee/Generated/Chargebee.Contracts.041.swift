public import Chargebee_Contracts_4
public import Chargebee_Types

extension Chargebee.Path {
    public struct Disputes: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var disputes: Chargebee.Path.Disputes { .init(contract: contract) }
}

extension Chargebee.Path.Disputes {
    public func list(
        _ query: ChargebeeContracts4.Disputes.Request.ListQuery,
        _ headers: ChargebeeContracts4.Disputes.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Disputes.Reply.List {
        try await self.contract.disputes.list(query, headers)
    }
}
