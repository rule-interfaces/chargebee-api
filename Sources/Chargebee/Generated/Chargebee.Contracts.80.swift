public import Chargebee_Calls_1
public import Chargebee_Contracts_8
public import Coder
public import Email

extension Chargebee.Path {
    public struct LedgerOperation: Sendable {
        package let contract: ChargebeeContracts.API
        package let ledgerOperationId: String
    }
}

extension Chargebee.Path {
    public func ledgerOperation(_ ledgerOperationId: String) -> Chargebee.Path.LedgerOperation { .init(contract: contract, ledgerOperationId: ledgerOperationId) }
}

extension Chargebee.Path.LedgerOperation {
    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.LedgerOperations.Reply.Get {
        try await self.contract.ledgerOperations.get(
            ledgerOperationId: self.ledgerOperationId,
            ChargebeeContracts8.LedgerOperations.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
