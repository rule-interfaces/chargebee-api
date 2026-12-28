public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SitePcMetaRecord: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var event: Chargebee.SitePcMetaRecord.Event
        public var pcType: Chargebee.SitePcMetaRecord.PcType
        public var occurredAt: Int64

        public init(id: String, event: Chargebee.SitePcMetaRecord.Event, pcType: Chargebee.SitePcMetaRecord.PcType, occurredAt: Int64) {
            self.id = id
            self.event = event
            self.pcType = pcType
            self.occurredAt = occurredAt
        }
    }
}

extension Chargebee.SitePcMetaRecord.Event {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "site_upgrade": .siteUpgrade
            case "site_downgrade": .siteDowngrade
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .siteUpgrade: "site_upgrade"
        case .siteDowngrade: "site_downgrade"
        case .other(let value): value
        }
    }
}

extension Chargebee.SitePcMetaRecord.PcType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pc1": .pc1
            case "pc2": .pc2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pc1: "pc1"
        case .pc2: "pc2"
        case .other(let value): value
        }
    }
}

extension Chargebee.SitePcMetaRecord {
    public enum Event: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case siteUpgrade
        case siteDowngrade
        case other(String)
    }
}

extension Chargebee.SitePcMetaRecord {
    public enum PcType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pc1
        case pc2
        case other(String)
    }
}
