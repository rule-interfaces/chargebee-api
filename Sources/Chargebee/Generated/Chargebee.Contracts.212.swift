public import Chargebee_Contracts_4
public import Chargebee_Types
public import Coder
public import Email

extension Chargebee.Path {
    public struct Transaction: Sendable {
        package let contract: ChargebeeContracts.API
        package let transactionId: String
    }
}

extension Chargebee.Path {
    public func transaction(_ transactionId: String) -> Chargebee.Path.Transaction { .init(contract: contract, transactionId: transactionId) }
}

extension Chargebee.Path.Transaction {
    public func reconcile(
        _ headers: ChargebeeContracts4.Transactions.Request.ReconcileHeaders,
        _ request: ChargebeeContracts4.Transactions.Request.Reconcile
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Transactions.Reply.Reconcile {
        try await self.contract.transactions.reconcile(transactionId: self.transactionId, headers, request)
    }

    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Transactions.Reply.Get {
        try await self.contract.transactions.get(
            transactionId: self.transactionId,
            ChargebeeContracts4.Transactions.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func refund(
        _ headers: ChargebeeContracts4.Transactions.Request.RefundHeaders,
        _ request: ChargebeeContracts4.Transactions.Request.Refund
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Transactions.Reply.Refund {
        try await self.contract.transactions.refund(transactionId: self.transactionId, headers, request)
    }

    public func recordRefund(
        _ headers: ChargebeeContracts4.Transactions.Request.RecordRefundHeaders,
        _ request: ChargebeeContracts4.Transactions.Request.RecordRefund
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Transactions.Reply.RecordRefund {
        try await self.contract.transactions.recordRefund(transactionId: self.transactionId, headers, request)
    }

    public func void(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Transactions.Reply.Void {
        try await self.contract.transactions.void(
            transactionId: self.transactionId,
            ChargebeeContracts4.Transactions.Request.VoidHeaders(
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

    public func deleteOfflineTransaction(
        _ headers: ChargebeeContracts4.Transactions.Request.DeleteOfflineTransactionHeaders,
        _ request: ChargebeeContracts4.Transactions.Request.DeleteOfflineTransaction
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Transactions.Reply.DeleteOfflineTransaction {
        try await self.contract.transactions.deleteOfflineTransaction(transactionId: self.transactionId, headers, request)
    }
}
