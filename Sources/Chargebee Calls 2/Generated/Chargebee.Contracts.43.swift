public import Chargebee_Calls_1
public import Chargebee_Contracts_8
public import Coder
public import Email
public import JSON

extension Chargebee.Path.LedgerOperations {
    public struct ReleaseAuthorization: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.LedgerOperations {
    public var releaseAuthorization: Chargebee.Path.LedgerOperations.ReleaseAuthorization { .init(contract: contract) }
}

extension Chargebee.Path.LedgerOperations.ReleaseAuthorization {
    public func create(
        authorizationId: String,
        ledgerOperationTimestamp: Int64,
        id: String? = nil,
        metadata: Chargebee.Encoded<JSON>? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.LedgerOperations.ReleaseAuthorization.Reply.Create {
        try await self.contract.ledgerOperations.releaseAuthorization.create(
            ChargebeeContracts8.LedgerOperations.ReleaseAuthorization.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts8.LedgerOperations.ReleaseAuthorization.Request.Create(authorizationId: authorizationId, ledgerOperationTimestamp: ledgerOperationTimestamp, id: id, metadata: metadata)
        )
    }
}
