public import Chargebee_Contracts_2
public import Chargebee_Types

extension Chargebee.Path {
    public struct VirtualBankAccounts: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var virtualBankAccounts: Chargebee.Path.VirtualBankAccounts { .init(contract: contract) }
}

extension Chargebee.Path.VirtualBankAccounts {
    public func list(
        _ query: ChargebeeContracts2.VirtualBankAccounts.Request.ListQuery,
        _ headers: ChargebeeContracts2.VirtualBankAccounts.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.VirtualBankAccounts.Reply.List {
        try await self.contract.virtualBankAccounts.list(query, headers)
    }

    public func create(
        _ headers: ChargebeeContracts2.VirtualBankAccounts.Request.CreateHeaders,
        _ request: ChargebeeContracts2.VirtualBankAccounts.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.VirtualBankAccounts.Reply.Create {
        try await self.contract.virtualBankAccounts.create(headers, request)
    }
}
