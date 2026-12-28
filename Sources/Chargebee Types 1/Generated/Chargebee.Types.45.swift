public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Einvoice: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var entityType: Chargebee.Einvoice.EntityType
        public var entityId: String
        public var status: Chargebee.Einvoice.Status
        public var createdAt: Int64
        public var deleted: Bool
        public var referenceId: String?
        public var referenceNumber: String?
        public var message: String?
        public var resourceVersion: Int64?
        public var updatedAt: Int64?
        public var providerReferences: [JSON]?
        public var businessEntityId: String?
        public var artifacts: [Chargebee.Einvoice.Artifacts]?

        public init(
            id: String,
            entityType: Chargebee.Einvoice.EntityType,
            entityId: String,
            status: Chargebee.Einvoice.Status,
            createdAt: Int64,
            deleted: Bool,
            referenceId: String? = nil,
            referenceNumber: String? = nil,
            message: String? = nil,
            resourceVersion: Int64? = nil,
            updatedAt: Int64? = nil,
            providerReferences: [JSON]? = nil,
            businessEntityId: String? = nil,
            artifacts: [Chargebee.Einvoice.Artifacts]? = nil
        ) {
            self.id = id
            self.entityType = entityType
            self.entityId = entityId
            self.status = status
            self.createdAt = createdAt
            self.deleted = deleted
            self.referenceId = referenceId
            self.referenceNumber = referenceNumber
            self.message = message
            self.resourceVersion = resourceVersion
            self.updatedAt = updatedAt
            self.providerReferences = providerReferences
            self.businessEntityId = businessEntityId
            self.artifacts = artifacts
        }
    }
}

extension Chargebee.Einvoice.EntityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "invoice": .invoice
            case "credit_note": .creditNote
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invoice: "invoice"
        case .creditNote: "credit_note"
        case .other(let value): value
        }
    }
}

extension Chargebee.Einvoice.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "scheduled": .scheduled
            case "skipped": .skipped
            case "in_progress": .inProgress
            case "success": .success
            case "failed": .failed
            case "registered": .registered
            case "accepted": .accepted
            case "rejected": .rejected
            case "message_acknowledgement": .messageAcknowledgement
            case "in_process": .inProcess
            case "under_query": .underQuery
            case "conditionally_accepted": .conditionallyAccepted
            case "paid": .paid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scheduled: "scheduled"
        case .skipped: "skipped"
        case .inProgress: "in_progress"
        case .success: "success"
        case .failed: "failed"
        case .registered: "registered"
        case .accepted: "accepted"
        case .rejected: "rejected"
        case .messageAcknowledgement: "message_acknowledgement"
        case .inProcess: "in_process"
        case .underQuery: "under_query"
        case .conditionallyAccepted: "conditionally_accepted"
        case .paid: "paid"
        case .other(let value): value
        }
    }
}

extension Chargebee.Einvoice.Artifacts.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "outbound": .outbound
            case "inbound": .inbound
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .outbound: "outbound"
        case .inbound: "inbound"
        case .other(let value): value
        }
    }
}

extension Chargebee.Einvoice.Artifacts.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "scheduled": .scheduled
            case "skipped": .skipped
            case "in_progress": .inProgress
            case "success": .success
            case "failed": .failed
            case "registered": .registered
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scheduled: "scheduled"
        case .skipped: "skipped"
        case .inProgress: "in_progress"
        case .success: "success"
        case .failed: "failed"
        case .registered: "registered"
        case .other(let value): value
        }
    }
}

extension Chargebee.Einvoice.Artifacts {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case outbound
        case inbound
        case other(String)
    }
}

extension Chargebee.Einvoice.Artifacts {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduled
        case skipped
        case inProgress
        case success
        case failed
        case registered
        case other(String)
    }
}

extension Chargebee.Einvoice {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invoice
        case creditNote
        case other(String)
    }
}

extension Chargebee.Einvoice {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduled
        case skipped
        case inProgress
        case success
        case failed
        case registered
        case accepted
        case rejected
        case messageAcknowledgement
        case inProcess
        case underQuery
        case conditionallyAccepted
        case paid
        case other(String)
    }
}

extension Chargebee.Einvoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Artifacts: Hashable, Sendable, JSON.Coded {
        public var artifactType: String
        public var direction: Chargebee.Einvoice.Artifacts.Direction
        public var status: Chargebee.Einvoice.Artifacts.Status
        public var createdAt: Int64
        public var deleted: Bool
        public var code: String?
        public var externalArtifactId: String?
        public var resourceVersion: Int64?
        public var updatedAt: Int64?

        public init(
            artifactType: String,
            direction: Chargebee.Einvoice.Artifacts.Direction,
            status: Chargebee.Einvoice.Artifacts.Status,
            createdAt: Int64,
            deleted: Bool,
            code: String? = nil,
            externalArtifactId: String? = nil,
            resourceVersion: Int64? = nil,
            updatedAt: Int64? = nil
        ) {
            self.artifactType = artifactType
            self.direction = direction
            self.status = status
            self.createdAt = createdAt
            self.deleted = deleted
            self.code = code
            self.externalArtifactId = externalArtifactId
            self.resourceVersion = resourceVersion
            self.updatedAt = updatedAt
        }
    }
}
