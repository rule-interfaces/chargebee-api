public import Chargebee_Calls_1
public import Chargebee_Contracts_7
public import Coder
public import Email

extension Chargebee.Path {
    public struct Ramp: Sendable {
        package let contract: ChargebeeContracts.API
        package let rampId: String
    }
}

extension Chargebee.Path {
    public func ramp(_ rampId: String) -> Chargebee.Path.Ramp { .init(contract: contract, rampId: rampId) }
}

extension Chargebee.Path.Ramp {
    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Ramps.Reply.Get {
        try await self.contract.ramps.get(
            rampId: self.rampId,
            ChargebeeContracts7.Ramps.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func update(
        effectiveFrom: Int64,
        description: String? = nil,
        couponsToRemove: [String]? = nil,
        discountsToRemove: [String]? = nil,
        itemsToRemove: [String]? = nil,
        billingConfiguration: ChargebeeContracts7.Ramps.Request.Update.BillingConfiguration? = nil,
        contractTerm: ChargebeeContracts7.Ramps.Request.Update.ContractTerm? = nil,
        itemsToAdd: ChargebeeContracts7.Ramps.Request.Update.ItemsToAdd? = nil,
        itemsToUpdate: ChargebeeContracts7.Ramps.Request.Update.ItemsToUpdate? = nil,
        itemTiers: ChargebeeContracts7.Ramps.Request.Update.ItemTiers? = nil,
        couponsToAdd: ChargebeeContracts7.Ramps.Request.Update.CouponsToAdd? = nil,
        discountsToAdd: ChargebeeContracts7.Ramps.Request.Update.DiscountsToAdd? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Ramps.Reply.Update {
        try await self.contract.ramps.update(
            rampId: self.rampId,
            ChargebeeContracts7.Ramps.Request.UpdateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts7.Ramps.Request.Update(
                effectiveFrom: effectiveFrom,
                description: description,
                couponsToRemove: couponsToRemove,
                discountsToRemove: discountsToRemove,
                itemsToRemove: itemsToRemove,
                billingConfiguration: billingConfiguration,
                contractTerm: contractTerm,
                itemsToAdd: itemsToAdd,
                itemsToUpdate: itemsToUpdate,
                itemTiers: itemTiers,
                couponsToAdd: couponsToAdd,
                discountsToAdd: discountsToAdd
            )
        )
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
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Ramps.Reply.Delete {
        try await self.contract.ramps.delete(
            rampId: self.rampId,
            ChargebeeContracts7.Ramps.Request.DeleteHeaders(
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
}
