public import Chargebee_Contracts_5
public import Chargebee_Types

extension Chargebee.Path {
    public struct Comments: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var comments: Chargebee.Path.Comments { .init(contract: contract) }
}

extension Chargebee.Path.Comments {
    public func list(
        _ query: ChargebeeContracts5.Comments.Request.ListQuery,
        _ headers: ChargebeeContracts5.Comments.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Comments.Reply.List {
        try await self.contract.comments.list(query, headers)
    }

    public func create(
        _ headers: ChargebeeContracts5.Comments.Request.CreateHeaders,
        _ request: ChargebeeContracts5.Comments.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Comments.Reply.Create {
        try await self.contract.comments.create(headers, request)
    }
}
