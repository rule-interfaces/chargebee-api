public import Chargebee_Contracts_7
public import Chargebee_Types

extension Chargebee.Path {
    public struct RecordedPurchases: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var recordedPurchases: Chargebee.Path.RecordedPurchases { .init(contract: contract) }
}

extension Chargebee.Path.RecordedPurchases {
    public func create(
        _ headers: ChargebeeContracts7.RecordedPurchases.Request.CreateHeaders,
        _ request: ChargebeeContracts7.RecordedPurchases.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.RecordedPurchases.Reply.Create {
        try await self.contract.recordedPurchases.create(headers, request)
    }
}
