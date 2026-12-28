public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gift: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: Chargebee.Gift.Status
        public var autoClaim: Bool
        public var noExpiry: Bool
        public var gifter: Chargebee.Gift.Gifter
        public var giftReceiver: Chargebee.Gift.GiftReceiver
        public var scheduledAt: Int64?
        public var claimExpiryDate: Int64?
        public var resourceVersion: Int64?
        public var updatedAt: Int64?
        public var giftTimelines: [Chargebee.Gift.GiftTimelines]?

        public init(
            id: String,
            status: Chargebee.Gift.Status,
            autoClaim: Bool,
            noExpiry: Bool,
            gifter: Chargebee.Gift.Gifter,
            giftReceiver: Chargebee.Gift.GiftReceiver,
            scheduledAt: Int64? = nil,
            claimExpiryDate: Int64? = nil,
            resourceVersion: Int64? = nil,
            updatedAt: Int64? = nil,
            giftTimelines: [Chargebee.Gift.GiftTimelines]? = nil
        ) {
            self.id = id
            self.status = status
            self.autoClaim = autoClaim
            self.noExpiry = noExpiry
            self.gifter = gifter
            self.giftReceiver = giftReceiver
            self.scheduledAt = scheduledAt
            self.claimExpiryDate = claimExpiryDate
            self.resourceVersion = resourceVersion
            self.updatedAt = updatedAt
            self.giftTimelines = giftTimelines
        }
    }
}

extension Chargebee.Gift.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "scheduled": .scheduled
            case "unclaimed": .unclaimed
            case "claimed": .claimed
            case "cancelled": .cancelled
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scheduled: "scheduled"
        case .unclaimed: "unclaimed"
        case .claimed: "claimed"
        case .cancelled: "cancelled"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension Chargebee.Gift.GiftTimelines.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "scheduled": .scheduled
            case "unclaimed": .unclaimed
            case "claimed": .claimed
            case "cancelled": .cancelled
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scheduled: "scheduled"
        case .unclaimed: "unclaimed"
        case .claimed: "claimed"
        case .cancelled: "cancelled"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension Chargebee.Gift.GiftTimelines {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduled
        case unclaimed
        case claimed
        case cancelled
        case expired
        case other(String)
    }
}

extension Chargebee.Gift {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduled
        case unclaimed
        case claimed
        case cancelled
        case expired
        case other(String)
    }
}

extension Chargebee.Gift {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gifter: Hashable, Sendable, JSON.Coded {
        public var customerId: String
        public var invoiceId: String?
        public var signature: String?
        public var note: String?

        public init(customerId: String, invoiceId: String? = nil, signature: String? = nil, note: String? = nil) {
            self.customerId = customerId
            self.invoiceId = invoiceId
            self.signature = signature
            self.note = note
        }
    }
}

extension Chargebee.Gift {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GiftReceiver: Hashable, Sendable, JSON.Coded {
        public var customerId: String
        public var subscriptionId: String
        public var firstName: String?
        public var lastName: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?

        public init(customerId: String, subscriptionId: String, firstName: String? = nil, lastName: String? = nil, email: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.customerId = customerId
            self.subscriptionId = subscriptionId
            self.firstName = firstName
            self.lastName = lastName
            self.email = email
        }
    }
}

extension Chargebee.Gift {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GiftTimelines: Hashable, Sendable, JSON.Coded {
        public var status: Chargebee.Gift.GiftTimelines.Status
        public var occurredAt: Int64?

        public init(status: Chargebee.Gift.GiftTimelines.Status, occurredAt: Int64? = nil) {
            self.status = status
            self.occurredAt = occurredAt
        }
    }
}
