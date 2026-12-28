public import Chargebee_Contracts_5
public import Chargebee_Types

extension Chargebee.Path {
    public struct PortalSessions: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var portalSessions: Chargebee.Path.PortalSessions { .init(contract: contract) }
}

extension Chargebee.Path.PortalSessions {
    public func create(
        _ headers: ChargebeeContracts5.PortalSessions.Request.CreateHeaders,
        _ request: ChargebeeContracts5.PortalSessions.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.PortalSessions.Reply.Create {
        try await self.contract.portalSessions.create(headers, request)
    }
}
