public import Chargebee_Calls_1
public import Chargebee_Contracts_8
public import Coder
public import Email

extension Chargebee.Path.UsageFile {
    public struct ProcessingStatus: Sendable {
        package let contract: ChargebeeContracts.API
        package let usageFileId: String
    }
}

extension Chargebee.Path.UsageFile {
    public var processingStatus: Chargebee.Path.UsageFile.ProcessingStatus { .init(contract: contract, usageFileId: usageFileId) }
}

extension Chargebee.Path.UsageFile.ProcessingStatus {
    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.UsageFiles.ProcessingStatus.Reply.Get {
        try await self.contract.usageFiles.processingStatus.get(
            usageFileId: self.usageFileId,
            ChargebeeContracts8.UsageFiles.ProcessingStatus.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
