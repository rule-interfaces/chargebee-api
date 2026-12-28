public import Chargebee_Contracts_3
public import Chargebee_Types

extension Chargebee.Path {
    public struct PaymentSchedules: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var paymentSchedules: Chargebee.Path.PaymentSchedules { .init(contract: contract) }
}

extension Chargebee.Path.PaymentSchedules {
    public func list(
        _ query: ChargebeeContracts3.PaymentSchedules.Request.ListQuery,
        _ headers: ChargebeeContracts3.PaymentSchedules.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.PaymentSchedules.Reply.List {
        try await self.contract.paymentSchedules.list(query, headers)
    }
}
