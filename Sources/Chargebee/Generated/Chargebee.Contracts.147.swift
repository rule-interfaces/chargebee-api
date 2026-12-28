public import Chargebee_Contracts_8
public import Chargebee_Types

extension Chargebee.Path {
    public struct UsageFiles: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var usageFiles: Chargebee.Path.UsageFiles { .init(contract: contract) }
}

extension Chargebee.Path.UsageFiles {
    public struct UploadUrl: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.UsageFiles {
    public var uploadUrl: Chargebee.Path.UsageFiles.UploadUrl { .init(contract: contract) }
}

extension Chargebee.Path.UsageFiles.UploadUrl {
    public func create(
        _ headers: ChargebeeContracts8.UsageFiles.UploadUrl.Request.CreateHeaders,
        _ request: ChargebeeContracts8.UsageFiles.UploadUrl.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.UsageFiles.UploadUrl.Reply.Create {
        try await self.contract.usageFiles.uploadUrl.create(headers, request)
    }
}
