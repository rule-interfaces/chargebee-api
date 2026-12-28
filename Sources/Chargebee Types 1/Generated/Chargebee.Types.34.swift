public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Configuration: Hashable, Sendable, JSON.Coded {
        public var domain: String?
        public var productCatalogVersion: Chargebee.Configuration.ProductCatalogVersion?
        public var chargebeeResponseSchemaType: Chargebee.Configuration.ChargebeeResponseSchemaType?

        public init(
            domain: String? = nil,
            productCatalogVersion: Chargebee.Configuration.ProductCatalogVersion? = nil,
            chargebeeResponseSchemaType: Chargebee.Configuration.ChargebeeResponseSchemaType? = nil
        ) {
            self.domain = domain
            self.productCatalogVersion = productCatalogVersion
            self.chargebeeResponseSchemaType = chargebeeResponseSchemaType
        }
    }
}

extension Chargebee.Configuration.ProductCatalogVersion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "v1": .v1
            case "v2": .v2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .v1: "v1"
        case .v2: "v2"
        case .other(let value): value
        }
    }
}

extension Chargebee.Configuration.ChargebeeResponseSchemaType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "plans_addons": .plansAddons
            case "items": .items
            case "compat": .compat
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .plansAddons: "plans_addons"
        case .items: "items"
        case .compat: "compat"
        case .other(let value): value
        }
    }
}

extension Chargebee.Configuration {
    public enum ProductCatalogVersion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case v1
        case v2
        case other(String)
    }
}

extension Chargebee.Configuration {
    public enum ChargebeeResponseSchemaType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case plansAddons
        case items
        case compat
        case other(String)
    }
}
