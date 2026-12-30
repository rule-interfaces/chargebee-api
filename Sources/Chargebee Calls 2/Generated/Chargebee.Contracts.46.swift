public import Chargebee_Calls_1
public import Chargebee_Contracts_8
public import Coder
public import Email
public import JSON

extension Chargebee.Path.LedgerOperations {
    public struct Authorize: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.LedgerOperations {
    public var authorize: Chargebee.Path.LedgerOperations.Authorize { .init(contract: contract) }
}

extension Chargebee.Path.LedgerOperations.Authorize {
    public func create(
        subscriptionId: String,
        unitId: String,
        amount: String,
        ledgerOperationTimestamp: Int64,
        id: String? = nil,
        autoReleaseTimestamp: Int64? = nil,
        metadata: Chargebee.Encoded<JSON>? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.LedgerOperations.Authorize.Reply.Create {
        try await self.contract.ledgerOperations.authorize.create(
            ChargebeeContracts8.LedgerOperations.Authorize.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts8.LedgerOperations.Authorize.Request.Create(
                subscriptionId: subscriptionId,
                unitId: unitId,
                amount: amount,
                ledgerOperationTimestamp: ledgerOperationTimestamp,
                id: id,
                autoReleaseTimestamp: autoReleaseTimestamp,
                metadata: metadata
            )
        )
    }
}
