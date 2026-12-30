public import Chargebee_Calls_1
public import Chargebee_Contracts_8
public import Coder
public import Email
public import JSON

extension Chargebee.Path.LedgerOperations {
    public struct CaptureAuthorization: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.LedgerOperations {
    public var captureAuthorization: Chargebee.Path.LedgerOperations.CaptureAuthorization { .init(contract: contract) }
}

extension Chargebee.Path.LedgerOperations.CaptureAuthorization {
    public func create(
        authorizationId: String,
        amount: String,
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
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.LedgerOperations.CaptureAuthorization.Reply.Create {
        try await self.contract.ledgerOperations.captureAuthorization.create(
            ChargebeeContracts8.LedgerOperations.CaptureAuthorization.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts8.LedgerOperations.CaptureAuthorization.Request.Create(
                authorizationId: authorizationId,
                amount: amount,
                ledgerOperationTimestamp: ledgerOperationTimestamp,
                id: id,
                metadata: metadata
            )
        )
    }
}
