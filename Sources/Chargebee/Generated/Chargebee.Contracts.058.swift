public import Chargebee_Contracts_4
public import Chargebee_Types

extension Chargebee.Path.Estimates {
    public struct PaymentSchedules: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Estimates {
    public var paymentSchedules: Chargebee.Path.Estimates.PaymentSchedules { .init(contract: contract) }
}

extension Chargebee.Path.Estimates.PaymentSchedules {
    public func create(
        _ headers: ChargebeeContracts4.Estimates.PaymentSchedules.Request.CreateHeaders,
        _ request: ChargebeeContracts4.Estimates.PaymentSchedules.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Estimates.PaymentSchedules.Reply.Create {
        try await self.contract.estimates.paymentSchedules.create(headers, request)
    }
}
