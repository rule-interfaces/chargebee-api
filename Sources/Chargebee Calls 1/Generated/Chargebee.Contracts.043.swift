public import Chargebee_Contracts_4
public import Coder
public import Email

extension Chargebee.Path.Transactions {
    public struct CreateAuthorization: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Transactions {
    public var createAuthorization: Chargebee.Path.Transactions.CreateAuthorization { .init(contract: contract) }
}

extension Chargebee.Path.Transactions.CreateAuthorization {
    public func create(
        customerId: String,
        amount: Int64,
        paymentSourceId: String? = nil,
        currencyCode: String? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Transactions.CreateAuthorization.Reply.Create {
        try await self.contract.transactions.createAuthorization.create(
            ChargebeeContracts4.Transactions.CreateAuthorization.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts4.Transactions.CreateAuthorization.Request.Create(customerId: customerId, amount: amount, paymentSourceId: paymentSourceId, currencyCode: currencyCode)
        )
    }
}
