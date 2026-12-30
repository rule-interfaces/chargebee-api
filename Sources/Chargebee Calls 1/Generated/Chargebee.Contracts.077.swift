public import Chargebee_Contracts_5
public import Coder
public import Email

extension Chargebee.Path {
    public struct Comments: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var comments: Chargebee.Path.Comments { .init(contract: contract) }
}

extension Chargebee.Path.Comments {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        entityType: ChargebeeContracts5.Comments.Request.ListQuery.EntityType? = nil,
        entityId: String? = nil,
        createdAt: ChargebeeContracts5.Comments.Request.ListQuery.CreatedAt? = nil,
        sortBy: ChargebeeContracts5.Comments.Request.ListQuery.SortBy? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Comments.Reply.List {
        try await self.contract.comments.list(
            ChargebeeContracts5.Comments.Request.ListQuery(limit: limit, offset: offset, entityType: entityType, entityId: entityId, createdAt: createdAt, sortBy: sortBy),
            ChargebeeContracts5.Comments.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func create(
        entityType: ChargebeeContracts5.Comments.Request.Create.EntityType,
        entityId: String,
        notes: String,
        addedBy: String? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Comments.Reply.Create {
        try await self.contract.comments.create(
            ChargebeeContracts5.Comments.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts5.Comments.Request.Create(entityType: entityType, entityId: entityId, notes: notes, addedBy: addedBy)
        )
    }
}
