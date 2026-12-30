public import Chargebee_Calls_1

extension Chargebee.Path {
    public struct UsageFile: Sendable {
        package let contract: ChargebeeContracts.API
        package let usageFileId: String
    }
}

extension Chargebee.Path {
    public func usageFile(_ usageFileId: String) -> Chargebee.Path.UsageFile { .init(contract: contract, usageFileId: usageFileId) }
}
