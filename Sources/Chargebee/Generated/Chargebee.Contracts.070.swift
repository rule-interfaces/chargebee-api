public import Chargebee_Contracts_5
public import Chargebee_Types

extension Chargebee.Path {
    public struct Addresses: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var addresses: Chargebee.Path.Addresses { .init(contract: contract) }
}

extension Chargebee.Path.Addresses {
    public func get(
        _ query: ChargebeeContracts5.Addresses.Request.GetQuery,
        _ headers: ChargebeeContracts5.Addresses.Request.GetHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Addresses.Reply.Get {
        try await self.contract.addresses.get(query, headers)
    }

    public func update(
        _ headers: ChargebeeContracts5.Addresses.Request.UpdateHeaders,
        _ request: ChargebeeContracts5.Addresses.Request.Update
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Addresses.Reply.Update {
        try await self.contract.addresses.update(headers, request)
    }
}
