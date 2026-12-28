public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        public var usageDate: Int64
        public var subscriptionId: String
        public var itemPriceId: String
        public var quantity: String
        public var createdAt: Int64
        public var id: String?
        public var invoiceId: String?
        public var lineItemId: String?
        public var source: Chargebee.Usage.Source?
        public var note: String?
        public var resourceVersion: Int64?
        public var updatedAt: Int64?

        public init(
            usageDate: Int64,
            subscriptionId: String,
            itemPriceId: String,
            quantity: String,
            createdAt: Int64,
            id: String? = nil,
            invoiceId: String? = nil,
            lineItemId: String? = nil,
            source: Chargebee.Usage.Source? = nil,
            note: String? = nil,
            resourceVersion: Int64? = nil,
            updatedAt: Int64? = nil
        ) {
            self.usageDate = usageDate
            self.subscriptionId = subscriptionId
            self.itemPriceId = itemPriceId
            self.quantity = quantity
            self.createdAt = createdAt
            self.id = id
            self.invoiceId = invoiceId
            self.lineItemId = lineItemId
            self.source = source
            self.note = note
            self.resourceVersion = resourceVersion
            self.updatedAt = updatedAt
        }
    }
}

extension Chargebee.Usage.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "admin_console": .adminConsole
            case "api": .api
            case "bulk_operation": .bulkOperation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adminConsole: "admin_console"
        case .api: "api"
        case .bulkOperation: "bulk_operation"
        case .other(let value): value
        }
    }
}

extension Chargebee.Usage {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adminConsole
        case api
        case bulkOperation
        case other(String)
    }
}
