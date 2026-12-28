public import Chargebee_Contracts_2
public import Chargebee_Types

extension Chargebee.Path {
    public struct Tokens: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var tokens: Chargebee.Path.Tokens { .init(contract: contract) }
}

extension Chargebee.Path.Tokens {
    public struct CreateUsingTempToken: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Tokens {
    public var createUsingTempToken: Chargebee.Path.Tokens.CreateUsingTempToken { .init(contract: contract) }
}

extension Chargebee.Path.Tokens.CreateUsingTempToken {
    public func create(
        _ headers: ChargebeeContracts2.Tokens.CreateUsingTempToken.Request.CreateHeaders,
        _ request: ChargebeeContracts2.Tokens.CreateUsingTempToken.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Tokens.CreateUsingTempToken.Reply.Create {
        try await self.contract.tokens.createUsingTempToken.create(headers, request)
    }
}
