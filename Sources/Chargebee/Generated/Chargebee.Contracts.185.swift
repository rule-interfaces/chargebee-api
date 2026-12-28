public import Chargebee_Contracts_2
public import Chargebee_Types
public import Coder
public import Email
public import IETF_RFC_3986

extension Chargebee.Path {
    public struct Customer: Sendable {
        package let contract: ChargebeeContracts.API
        package let customerId: String
    }
}

extension Chargebee.Path {
    public func customer(_ customerId: String) -> Chargebee.Path.Customer { .init(contract: contract, customerId: customerId) }
}

extension Chargebee.Path.Customer {
    public func importForItems(
        _ headers: ChargebeeContracts2.Customers.Request.ImportForItemsHeaders,
        _ request: ChargebeeContracts2.Customers.Request.ImportForItems
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.ImportForItems {
        try await self.contract.customers.importForItems(customerId: self.customerId, headers, request)
    }

    public func subscriptionForItems(
        _ headers: ChargebeeContracts2.Customers.Request.SubscriptionForItemsHeaders,
        _ request: ChargebeeContracts2.Customers.Request.SubscriptionForItems
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.SubscriptionForItems {
        try await self.contract.customers.subscriptionForItems(customerId: self.customerId, headers, request)
    }

    public func relationships(
        _ headers: ChargebeeContracts2.Customers.Request.RelationshipsHeaders,
        _ request: ChargebeeContracts2.Customers.Request.Relationships
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.Relationships {
        try await self.contract.customers.relationships(customerId: self.customerId, headers, request)
    }

    public func deleteRelationship(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.DeleteRelationship {
        try await self.contract.customers.deleteRelationship(
            customerId: self.customerId,
            ChargebeeContracts2.Customers.Request.DeleteRelationshipHeaders(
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

    public func deleteContact(
        _ headers: ChargebeeContracts2.Customers.Request.DeleteContactHeaders,
        _ request: ChargebeeContracts2.Customers.Request.DeleteContact
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.DeleteContact {
        try await self.contract.customers.deleteContact(customerId: self.customerId, headers, request)
    }

    public func assignPaymentRole(
        _ headers: ChargebeeContracts2.Customers.Request.AssignPaymentRoleHeaders,
        _ request: ChargebeeContracts2.Customers.Request.AssignPaymentRole
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.AssignPaymentRole {
        try await self.contract.customers.assignPaymentRole(customerId: self.customerId, headers, request)
    }

    public func updatePaymentMethod(
        _ headers: ChargebeeContracts2.Customers.Request.UpdatePaymentMethodHeaders,
        _ request: ChargebeeContracts2.Customers.Request.UpdatePaymentMethod
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.UpdatePaymentMethod {
        try await self.contract.customers.updatePaymentMethod(customerId: self.customerId, headers, request)
    }

    public func clearPersonalData(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.ClearPersonalData {
        try await self.contract.customers.clearPersonalData(
            customerId: self.customerId,
            ChargebeeContracts2.Customers.Request.ClearPersonalDataHeaders(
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

    public func recordExcessPayment(
        _ headers: ChargebeeContracts2.Customers.Request.RecordExcessPaymentHeaders,
        _ request: ChargebeeContracts2.Customers.Request.RecordExcessPayment
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.RecordExcessPayment {
        try await self.contract.customers.recordExcessPayment(customerId: self.customerId, headers, request)
    }

    public func sendPaymentRequest(
        prefer: String,
        chargebeeRequestId: String,
        chargebeeAsyncCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.SendPaymentRequest {
        try await self.contract.customers.sendPaymentRequest(
            customerId: self.customerId,
            ChargebeeContracts2.Customers.Request.SendPaymentRequestHeaders(
                prefer: prefer,
                chargebeeRequestId: chargebeeRequestId,
                chargebeeAsyncCallbackUrl: chargebeeAsyncCallbackUrl,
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

    public func updateHierarchySettings(
        _ headers: ChargebeeContracts2.Customers.Request.UpdateHierarchySettingsHeaders,
        _ request: ChargebeeContracts2.Customers.Request.UpdateHierarchySettings
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.UpdateHierarchySettings {
        try await self.contract.customers.updateHierarchySettings(customerId: self.customerId, headers, request)
    }

    public func updateBillingInfo(
        _ headers: ChargebeeContracts2.Customers.Request.UpdateBillingInfoHeaders,
        _ request: ChargebeeContracts2.Customers.Request.UpdateBillingInfo
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.UpdateBillingInfo {
        try await self.contract.customers.updateBillingInfo(customerId: self.customerId, headers, request)
    }

    public func delete(
        _ headers: ChargebeeContracts2.Customers.Request.DeleteHeaders,
        _ request: ChargebeeContracts2.Customers.Request.Delete
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.Delete {
        try await self.contract.customers.delete(customerId: self.customerId, headers, request)
    }

    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.Get {
        try await self.contract.customers.get(
            customerId: self.customerId,
            ChargebeeContracts2.Customers.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func update(
        _ headers: ChargebeeContracts2.Customers.Request.UpdateHeaders,
        _ request: ChargebeeContracts2.Customers.Request.Update
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.Update {
        try await self.contract.customers.update(customerId: self.customerId, headers, request)
    }

    public func changeBillingDate(
        _ headers: ChargebeeContracts2.Customers.Request.ChangeBillingDateHeaders,
        _ request: ChargebeeContracts2.Customers.Request.ChangeBillingDate
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.ChangeBillingDate {
        try await self.contract.customers.changeBillingDate(customerId: self.customerId, headers, request)
    }

    public func addContact(
        _ headers: ChargebeeContracts2.Customers.Request.AddContactHeaders,
        _ request: ChargebeeContracts2.Customers.Request.AddContact
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.AddContact {
        try await self.contract.customers.addContact(customerId: self.customerId, headers, request)
    }

    public func collectPayment(
        _ headers: ChargebeeContracts2.Customers.Request.CollectPaymentHeaders,
        _ request: ChargebeeContracts2.Customers.Request.CollectPayment
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.CollectPayment {
        try await self.contract.customers.collectPayment(customerId: self.customerId, headers, request)
    }

    public func updateContact(
        _ headers: ChargebeeContracts2.Customers.Request.UpdateContactHeaders,
        _ request: ChargebeeContracts2.Customers.Request.UpdateContact
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.UpdateContact {
        try await self.contract.customers.updateContact(customerId: self.customerId, headers, request)
    }

    public func copyCard(
        _ headers: ChargebeeContracts2.Customers.Request.CopyCardHeaders,
        _ request: ChargebeeContracts2.Customers.Request.CopyCard
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.CopyCard {
        try await self.contract.customers.copyCard(customerId: self.customerId, headers, request)
    }

    public func switchGateway(
        _ headers: ChargebeeContracts2.Customers.Request.SwitchGatewayHeaders,
        _ request: ChargebeeContracts2.Customers.Request.SwitchGateway
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.SwitchGateway {
        try await self.contract.customers.switchGateway(customerId: self.customerId, headers, request)
    }

    public func deleteCard(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.DeleteCard {
        try await self.contract.customers.deleteCard(
            customerId: self.customerId,
            ChargebeeContracts2.Customers.Request.DeleteCardHeaders(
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

    public func creditCard(
        _ headers: ChargebeeContracts2.Customers.Request.CreditCardHeaders,
        _ request: ChargebeeContracts2.Customers.Request.CreditCard
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.CreditCard {
        try await self.contract.customers.creditCard(customerId: self.customerId, headers, request)
    }

    public func createSubscriptionForItemsEstimate(
        _ headers: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimateHeaders,
        _ request: ChargebeeContracts2.Customers.Request.CreateSubscriptionForItemsEstimate
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.CreateSubscriptionForItemsEstimate {
        try await self.contract.customers.createSubscriptionForItemsEstimate(customerId: self.customerId, headers, request)
    }

    public func createSubscriptionQuoteForItems(
        _ headers: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItemsHeaders,
        _ request: ChargebeeContracts2.Customers.Request.CreateSubscriptionQuoteForItems
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.CreateSubscriptionQuoteForItems {
        try await self.contract.customers.createSubscriptionQuoteForItems(customerId: self.customerId, headers, request)
    }
}
