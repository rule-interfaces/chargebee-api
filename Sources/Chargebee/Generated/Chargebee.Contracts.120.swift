public import Chargebee_Contracts_7
public import Chargebee_Types

extension Chargebee.Path {
    public struct CsvTaxRules: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var csvTaxRules: Chargebee.Path.CsvTaxRules { .init(contract: contract) }
}

extension Chargebee.Path.CsvTaxRules {
    public func create(
        _ headers: ChargebeeContracts7.CsvTaxRules.Request.CreateHeaders,
        _ request: ChargebeeContracts7.CsvTaxRules.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.CsvTaxRules.Reply.Create {
        try await self.contract.csvTaxRules.create(headers, request)
    }
}
