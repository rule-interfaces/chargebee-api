public import Chargebee_Contracts_7
public import Chargebee_Types

extension Chargebee.Path {
    public struct PaymentScheduleSchemes: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var paymentScheduleSchemes: Chargebee.Path.PaymentScheduleSchemes { .init(contract: contract) }
}

extension Chargebee.Path.PaymentScheduleSchemes {
    public func list(
        _ query: ChargebeeContracts7.PaymentScheduleSchemes.Request.ListQuery,
        _ headers: ChargebeeContracts7.PaymentScheduleSchemes.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.PaymentScheduleSchemes.Reply.List {
        try await self.contract.paymentScheduleSchemes.list(query, headers)
    }

    public func create(
        _ headers: ChargebeeContracts7.PaymentScheduleSchemes.Request.CreateHeaders,
        _ request: ChargebeeContracts7.PaymentScheduleSchemes.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.PaymentScheduleSchemes.Reply.Create {
        try await self.contract.paymentScheduleSchemes.create(headers, request)
    }
}
