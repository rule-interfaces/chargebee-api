public import Chargebee_Contracts_7
public import Chargebee_Types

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
        _ headers: ChargebeeContracts7.InAppSubscriptions.Request.RetrieveHeaders,
        _ request: ChargebeeContracts7.InAppSubscriptions.Request.Retrieve
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.InAppSubscriptions.Reply.Retrieve {
        try await self.contract.inAppSubscriptions.retrieve(inAppSubscriptionAppId: self.inAppSubscriptionAppId, headers, request)
    }

    public func importReceipt(
        _ headers: ChargebeeContracts7.InAppSubscriptions.Request.ImportReceiptHeaders,
        _ request: ChargebeeContracts7.InAppSubscriptions.Request.ImportReceipt
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.InAppSubscriptions.Reply.ImportReceipt {
        try await self.contract.inAppSubscriptions.importReceipt(inAppSubscriptionAppId: self.inAppSubscriptionAppId, headers, request)
    }

    public func importSubscription(
        _ headers: ChargebeeContracts7.InAppSubscriptions.Request.ImportSubscriptionHeaders,
        _ request: ChargebeeContracts7.InAppSubscriptions.Request.ImportSubscription
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.InAppSubscriptions.Reply.ImportSubscription {
        try await self.contract.inAppSubscriptions.importSubscription(inAppSubscriptionAppId: self.inAppSubscriptionAppId, headers, request)
    }

    public func processPurchaseCommand(
        _ headers: ChargebeeContracts7.InAppSubscriptions.Request.ProcessPurchaseCommandHeaders,
        _ request: ChargebeeContracts7.InAppSubscriptions.Request.ProcessPurchaseCommand
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.InAppSubscriptions.Reply.ProcessPurchaseCommand {
        try await self.contract.inAppSubscriptions.processPurchaseCommand(inAppSubscriptionAppId: self.inAppSubscriptionAppId, headers, request)
    }
}
