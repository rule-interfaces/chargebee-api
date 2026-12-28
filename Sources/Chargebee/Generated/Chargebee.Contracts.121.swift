public import Chargebee_Contracts_7
public import Chargebee_Types

extension Chargebee.Path {
    public struct OrganizationDetails: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var organizationDetails: Chargebee.Path.OrganizationDetails { .init(contract: contract) }
}

extension Chargebee.Path.OrganizationDetails {
    public func list(
        _ query: ChargebeeContracts7.OrganizationDetails.Request.ListQuery,
        _ headers: ChargebeeContracts7.OrganizationDetails.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.OrganizationDetails.Reply.List {
        try await self.contract.organizationDetails.list(query, headers)
    }

    public func create(
        _ headers: ChargebeeContracts7.OrganizationDetails.Request.CreateHeaders,
        _ request: ChargebeeContracts7.OrganizationDetails.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.OrganizationDetails.Reply.Create {
        try await self.contract.organizationDetails.create(headers, request)
    }
}
