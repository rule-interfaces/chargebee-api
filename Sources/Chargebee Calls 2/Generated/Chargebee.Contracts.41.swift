public import Chargebee_Calls_1
public import Chargebee_Contracts_8
public import Coder
public import Email

extension Chargebee.Path.LedgerAccountBalances {
    public struct UpdateOverdraftLimit: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.LedgerAccountBalances {
    public var updateOverdraftLimit: Chargebee.Path.LedgerAccountBalances.UpdateOverdraftLimit { .init(contract: contract) }
}

extension Chargebee.Path.LedgerAccountBalances.UpdateOverdraftLimit {
    public func create(
        subscriptionId: String,
        unitId: String,
        isUnlimited: Bool,
        limit: String? = nil,
        changeReason: String? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.LedgerAccountBalances.UpdateOverdraftLimit.Reply.Create {
        try await self.contract.ledgerAccountBalances.updateOverdraftLimit.create(
            ChargebeeContracts8.LedgerAccountBalances.UpdateOverdraftLimit.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts8.LedgerAccountBalances.UpdateOverdraftLimit.Request.Create(
                subscriptionId: subscriptionId,
                unitId: unitId,
                isUnlimited: isUnlimited,
                limit: limit,
                changeReason: changeReason
            )
        )
    }
}
