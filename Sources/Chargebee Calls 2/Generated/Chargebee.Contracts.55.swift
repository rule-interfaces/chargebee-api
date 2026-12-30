public import Chargebee_Calls_1
public import Chargebee_Contracts_1
public import Coder
public import Email

extension Chargebee.Path.Subscription {
    public struct ContractTerms: Sendable {
        package let contract: ChargebeeContracts.API
        package let subscriptionId: String
    }
}

extension Chargebee.Path.Subscription {
    public var contractTerms: Chargebee.Path.Subscription.ContractTerms { .init(contract: contract, subscriptionId: subscriptionId) }
}

extension Chargebee.Path.Subscription.ContractTerms {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        sortBy: ChargebeeContracts1.Subscriptions.ContractTerms.Request.ListQuery.SortBy? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.ContractTerms.Reply.List {
        try await self.contract.subscriptions.contractTerms.list(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.ContractTerms.Request.ListQuery(limit: limit, offset: offset, sortBy: sortBy),
            ChargebeeContracts1.Subscriptions.ContractTerms.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
