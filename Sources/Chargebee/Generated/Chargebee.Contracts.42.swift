public import Chargebee_Calls_1
public import Chargebee_Contracts_7
public import Coder
public import Email

extension Chargebee.Path {
    public struct InAppSubscription: Sendable {
        package let contract: ChargebeeContracts.API
        package let inAppSubscriptionAppId: String
    }
}

extension Chargebee.Path {
    public func inAppSubscription(_ inAppSubscriptionAppId: String) -> Chargebee.Path.InAppSubscription { .init(contract: contract, inAppSubscriptionAppId: inAppSubscriptionAppId) }
}

extension Chargebee.Path.InAppSubscription {
    public func retrieve(
        receipt: String,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.InAppSubscriptions.Reply.Retrieve {
        try await self.contract.inAppSubscriptions.retrieve(
            inAppSubscriptionAppId: self.inAppSubscriptionAppId,
            ChargebeeContracts7.InAppSubscriptions.Request.RetrieveHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts7.InAppSubscriptions.Request.Retrieve(receipt: receipt)
        )
    }

    public func importReceipt(
        receipt: String,
        product: ChargebeeContracts7.InAppSubscriptions.Request.ImportReceipt.Product? = nil,
        customer: ChargebeeContracts7.InAppSubscriptions.Request.ImportReceipt.Customer? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.InAppSubscriptions.Reply.ImportReceipt {
        try await self.contract.inAppSubscriptions.importReceipt(
            inAppSubscriptionAppId: self.inAppSubscriptionAppId,
            ChargebeeContracts7.InAppSubscriptions.Request.ImportReceiptHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts7.InAppSubscriptions.Request.ImportReceipt(receipt: receipt, product: product, customer: customer)
        )
    }

    public func importSubscription(
        subscription: ChargebeeContracts7.InAppSubscriptions.Request.ImportSubscription.Subscription? = nil,
        customer: ChargebeeContracts7.InAppSubscriptions.Request.ImportSubscription.Customer? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.InAppSubscriptions.Reply.ImportSubscription {
        try await self.contract.inAppSubscriptions.importSubscription(
            inAppSubscriptionAppId: self.inAppSubscriptionAppId,
            ChargebeeContracts7.InAppSubscriptions.Request.ImportSubscriptionHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts7.InAppSubscriptions.Request.ImportSubscription(subscription: subscription, customer: customer)
        )
    }

    public func processPurchaseCommand(
        receipt: String,
        product: ChargebeeContracts7.InAppSubscriptions.Request.ProcessPurchaseCommand.Product? = nil,
        customer: ChargebeeContracts7.InAppSubscriptions.Request.ProcessPurchaseCommand.Customer? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.InAppSubscriptions.Reply.ProcessPurchaseCommand {
        try await self.contract.inAppSubscriptions.processPurchaseCommand(
            inAppSubscriptionAppId: self.inAppSubscriptionAppId,
            ChargebeeContracts7.InAppSubscriptions.Request.ProcessPurchaseCommandHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts7.InAppSubscriptions.Request.ProcessPurchaseCommand(receipt: receipt, product: product, customer: customer)
        )
    }
}
