public import Chargebee_Contracts_5
public import Chargebee_Types

extension Chargebee.Path.Usages {
    public struct Pdf: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Usages {
    public var pdf: Chargebee.Path.Usages.Pdf { .init(contract: contract) }
}

extension Chargebee.Path.Usages.Pdf {
    public func create(
        _ headers: ChargebeeContracts5.Usages.Pdf.Request.CreateHeaders,
        _ request: ChargebeeContracts5.Usages.Pdf.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Usages.Pdf.Reply.Create {
        try await self.contract.usages.pdf.create(headers, request)
    }
}
