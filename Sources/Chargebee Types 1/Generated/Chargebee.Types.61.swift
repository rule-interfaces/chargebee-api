public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CpqQuoteSignature: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: Chargebee.CpqQuoteSignature.Status
        public var customerAcceptanceMethod: Chargebee.CpqQuoteSignature.CustomerAcceptanceMethod
        public var quoteType: Chargebee.CpqQuoteSignature.QuoteType
        public var createdAt: Int64
        public var modifiedAt: Int64
        public var quoteId: String
        public var quoteVersion: Int32
        public var customerId: String
        public var name: String?
        public var documentName: String?
        public var expiresAt: Int64?
        public var timezone: String?
        public var providerRequestId: String?
        public var providerDocumentId: String?

        public init(
            id: String,
            status: Chargebee.CpqQuoteSignature.Status,
            customerAcceptanceMethod: Chargebee.CpqQuoteSignature.CustomerAcceptanceMethod,
            quoteType: Chargebee.CpqQuoteSignature.QuoteType,
            createdAt: Int64,
            modifiedAt: Int64,
            quoteId: String,
            quoteVersion: Int32,
            customerId: String,
            name: String? = nil,
            documentName: String? = nil,
            expiresAt: Int64? = nil,
            timezone: String? = nil,
            providerRequestId: String? = nil,
            providerDocumentId: String? = nil
        ) {
            self.id = id
            self.status = status
            self.customerAcceptanceMethod = customerAcceptanceMethod
            self.quoteType = quoteType
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.quoteId = quoteId
            self.quoteVersion = quoteVersion
            self.customerId = customerId
            self.name = name
            self.documentName = documentName
            self.expiresAt = expiresAt
            self.timezone = timezone
            self.providerRequestId = providerRequestId
            self.providerDocumentId = providerDocumentId
        }
    }
}

extension Chargebee.CpqQuoteSignature.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "active": .active
            case "signed": .signed
            case "expired": .expired
            case "cancelled": .cancelled
            case "declined": .declined
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .active: "active"
        case .signed: "signed"
        case .expired: "expired"
        case .cancelled: "cancelled"
        case .declined: "declined"
        case .other(let value): value
        }
    }
}

extension Chargebee.CpqQuoteSignature.CustomerAcceptanceMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "esign_and_pay": .esignAndPay
            case "esign": .esign
            case "pay": .pay
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .esignAndPay: "esign_and_pay"
        case .esign: "esign"
        case .pay: "pay"
        case .other(let value): value
        }
    }
}

extension Chargebee.CpqQuoteSignature.QuoteType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "consolidated": .consolidated
            case "detailed": .detailed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .consolidated: "consolidated"
        case .detailed: "detailed"
        case .other(let value): value
        }
    }
}

extension Chargebee.CpqQuoteSignature {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case active
        case signed
        case expired
        case cancelled
        case declined
        case other(String)
    }
}

extension Chargebee.CpqQuoteSignature {
    public enum CustomerAcceptanceMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case esignAndPay
        case esign
        case pay
        case other(String)
    }
}

extension Chargebee.CpqQuoteSignature {
    public enum QuoteType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case consolidated
        case detailed
        case other(String)
    }
}
