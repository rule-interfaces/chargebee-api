public import Chargebee_Contracts_7
public import Chargebee_Types

extension Chargebee.Path {
    public struct Rules: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var rules: Chargebee.Path.Rules { .init(contract: contract) }
}

extension Chargebee.Path {
    public struct RetrySegments: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var retrySegments: Chargebee.Path.RetrySegments { .init(contract: contract) }
}

extension Chargebee.Path.RetrySegments {
    public func list(
        _ query: ChargebeeContracts7.RetrySegments.Request.ListQuery,
        _ headers: ChargebeeContracts7.RetrySegments.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.RetrySegments.Reply.List {
        try await self.contract.retrySegments.list(query, headers)
    }
}
