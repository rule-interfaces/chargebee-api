public import Chargebee_Contracts_8
public import Chargebee_Types

extension Chargebee.Path {
    public struct CollectionsPaymentPromises: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var collectionsPaymentPromises: Chargebee.Path.CollectionsPaymentPromises { .init(contract: contract) }
}

extension Chargebee.Path.CollectionsPaymentPromises {
    public func list(
        _ query: ChargebeeContracts8.CollectionsPaymentPromises.Request.ListQuery,
        _ headers: ChargebeeContracts8.CollectionsPaymentPromises.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.CollectionsPaymentPromises.Reply.List {
        try await self.contract.collectionsPaymentPromises.list(query, headers)
    }

    public func create(
        _ headers: ChargebeeContracts8.CollectionsPaymentPromises.Request.CreateHeaders,
        _ request: ChargebeeContracts8.CollectionsPaymentPromises.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.CollectionsPaymentPromises.Reply.Create {
        try await self.contract.collectionsPaymentPromises.create(headers, request)
    }
}
