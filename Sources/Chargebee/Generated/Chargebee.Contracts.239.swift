public import Chargebee_Contracts_6
public import Chargebee_Types

extension Chargebee.Path {
    public struct DifferentialPrice: Sendable {
        package let contract: ChargebeeContracts.API
        package let differentialPriceId: String
    }
}

extension Chargebee.Path {
    public func differentialPrice(_ differentialPriceId: String) -> Chargebee.Path.DifferentialPrice { .init(contract: contract, differentialPriceId: differentialPriceId) }
}

extension Chargebee.Path.DifferentialPrice {
    public func delete(
        _ headers: ChargebeeContracts6.DifferentialPrices.Request.DeleteHeaders,
        _ request: ChargebeeContracts6.DifferentialPrices.Request.Delete
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.DifferentialPrices.Reply.Delete {
        try await self.contract.differentialPrices.delete(differentialPriceId: self.differentialPriceId, headers, request)
    }

    public func get(
        _ query: ChargebeeContracts6.DifferentialPrices.Request.GetQuery,
        _ headers: ChargebeeContracts6.DifferentialPrices.Request.GetHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.DifferentialPrices.Reply.Get {
        try await self.contract.differentialPrices.get(differentialPriceId: self.differentialPriceId, query, headers)
    }

    public func update(
        _ headers: ChargebeeContracts6.DifferentialPrices.Request.UpdateHeaders,
        _ request: ChargebeeContracts6.DifferentialPrices.Request.Update
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.DifferentialPrices.Reply.Update {
        try await self.contract.differentialPrices.update(differentialPriceId: self.differentialPriceId, headers, request)
    }
}
