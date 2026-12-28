public import Chargebee_Contracts_8
public import Chargebee_Types
public import Coder
public import Email

extension Chargebee.Path {
    public struct CollectionsPaymentPromise: Sendable {
        package let contract: ChargebeeContracts.API
        package let collectionsPaymentPromiseId: String
    }
}

extension Chargebee.Path {
    public func collectionsPaymentPromise(_ collectionsPaymentPromiseId: String) -> Chargebee.Path.CollectionsPaymentPromise {
        .init(contract: contract, collectionsPaymentPromiseId: collectionsPaymentPromiseId)
    }
}

extension Chargebee.Path.CollectionsPaymentPromise {
    public func cancel(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.CollectionsPaymentPromises.Reply.Cancel {
        try await self.contract.collectionsPaymentPromises.cancel(
            collectionsPaymentPromiseId: self.collectionsPaymentPromiseId,
            ChargebeeContracts8.CollectionsPaymentPromises.Request.CancelHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.CollectionsPaymentPromises.Reply.Get {
        try await self.contract.collectionsPaymentPromises.get(
            collectionsPaymentPromiseId: self.collectionsPaymentPromiseId,
            ChargebeeContracts8.CollectionsPaymentPromises.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func update(
        _ headers: ChargebeeContracts8.CollectionsPaymentPromises.Request.UpdateHeaders,
        _ request: ChargebeeContracts8.CollectionsPaymentPromises.Request.Update
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.CollectionsPaymentPromises.Reply.Update {
        try await self.contract.collectionsPaymentPromises.update(collectionsPaymentPromiseId: self.collectionsPaymentPromiseId, headers, request)
    }
}
