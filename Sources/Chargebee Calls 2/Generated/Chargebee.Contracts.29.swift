public import Chargebee_Calls_1
public import Chargebee_Contracts_8
public import Coder
public import Email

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
        fileName: String,
        mimeType: String,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.UsageFiles.UploadUrl.Reply.Create {
        try await self.contract.usageFiles.uploadUrl.create(
            ChargebeeContracts8.UsageFiles.UploadUrl.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts8.UsageFiles.UploadUrl.Request.Create(fileName: fileName, mimeType: mimeType)
        )
    }
}
