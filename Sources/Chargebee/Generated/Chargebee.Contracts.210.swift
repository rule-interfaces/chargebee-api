public import Chargebee_Contracts_4
public import Chargebee_Types
public import Coder
public import Email

extension Chargebee.Path {
    public struct Order: Sendable {
        package let contract: ChargebeeContracts.API
        package let orderId: String
    }
}

extension Chargebee.Path {
    public func order(_ orderId: String) -> Chargebee.Path.Order { .init(contract: contract, orderId: orderId) }
}

extension Chargebee.Path.Order {
    public func assignOrderNumber(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Orders.Reply.AssignOrderNumber {
        try await self.contract.orders.assignOrderNumber(
            orderId: self.orderId,
            ChargebeeContracts4.Orders.Request.AssignOrderNumberHeaders(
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

    public func resend(
        _ headers: ChargebeeContracts4.Orders.Request.ResendHeaders,
        _ request: ChargebeeContracts4.Orders.Request.Resend
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Orders.Reply.Resend {
        try await self.contract.orders.resend(orderId: self.orderId, headers, request)
    }

    public func reopen(
        _ headers: ChargebeeContracts4.Orders.Request.ReopenHeaders,
        _ request: ChargebeeContracts4.Orders.Request.Reopen
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Orders.Reply.Reopen {
        try await self.contract.orders.reopen(orderId: self.orderId, headers, request)
    }

    public func cancel(
        _ headers: ChargebeeContracts4.Orders.Request.CancelHeaders,
        _ request: ChargebeeContracts4.Orders.Request.Cancel
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Orders.Reply.Cancel {
        try await self.contract.orders.cancel(orderId: self.orderId, headers, request)
    }

    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Orders.Reply.Get {
        try await self.contract.orders.get(
            orderId: self.orderId,
            ChargebeeContracts4.Orders.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func update(
        _ headers: ChargebeeContracts4.Orders.Request.UpdateHeaders,
        _ request: ChargebeeContracts4.Orders.Request.Update
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Orders.Reply.Update {
        try await self.contract.orders.update(orderId: self.orderId, headers, request)
    }

    public func delete(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Orders.Reply.Delete {
        try await self.contract.orders.delete(
            orderId: self.orderId,
            ChargebeeContracts4.Orders.Request.DeleteHeaders(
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

    public func createRefundableCreditNote(
        _ headers: ChargebeeContracts4.Orders.Request.CreateRefundableCreditNoteHeaders,
        _ request: ChargebeeContracts4.Orders.Request.CreateRefundableCreditNote
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Orders.Reply.CreateRefundableCreditNote {
        try await self.contract.orders.createRefundableCreditNote(orderId: self.orderId, headers, request)
    }
}
