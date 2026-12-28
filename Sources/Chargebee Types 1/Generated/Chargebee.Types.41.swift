public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CsvTaxRule: Hashable, Sendable, JSON.Coded {
        public var tax1Name: String
        public var tax1Rate: Double
        public var overwrite: Bool
        public var taxProfileName: String?
        public var country: String?
        public var state: String?
        public var zipCode: String?
        public var zipCodeStart: Int32?
        public var zipCodeEnd: Int32?
        public var tax1JurisType: Chargebee.CsvTaxRule.Tax1JurisType?
        public var tax1JurisName: String?
        public var tax1JurisCode: String?
        public var tax2Name: String?
        public var tax2Rate: Double?
        public var tax2JurisType: Chargebee.CsvTaxRule.Tax2JurisType?
        public var tax2JurisName: String?
        public var tax2JurisCode: String?
        public var tax3Name: String?
        public var tax3Rate: Double?
        public var tax3JurisType: Chargebee.CsvTaxRule.Tax3JurisType?
        public var tax3JurisName: String?
        public var tax3JurisCode: String?
        public var tax4Name: String?
        public var tax4Rate: Double?
        public var tax4JurisType: Chargebee.CsvTaxRule.Tax4JurisType?
        public var tax4JurisName: String?
        public var tax4JurisCode: String?
        public var status: Chargebee.CsvTaxRule.Status?
        public var timeZone: String?
        public var validFrom: Int64?
        public var validTill: Int64?
        public var serviceType: Chargebee.CsvTaxRule.ServiceType?
        public var ruleWeight: Int32?

        public init(
            tax1Name: String,
            tax1Rate: Double,
            overwrite: Bool,
            taxProfileName: String? = nil,
            country: String? = nil,
            state: String? = nil,
            zipCode: String? = nil,
            zipCodeStart: Int32? = nil,
            zipCodeEnd: Int32? = nil,
            tax1JurisType: Chargebee.CsvTaxRule.Tax1JurisType? = nil,
            tax1JurisName: String? = nil,
            tax1JurisCode: String? = nil,
            tax2Name: String? = nil,
            tax2Rate: Double? = nil,
            tax2JurisType: Chargebee.CsvTaxRule.Tax2JurisType? = nil,
            tax2JurisName: String? = nil,
            tax2JurisCode: String? = nil,
            tax3Name: String? = nil,
            tax3Rate: Double? = nil,
            tax3JurisType: Chargebee.CsvTaxRule.Tax3JurisType? = nil,
            tax3JurisName: String? = nil,
            tax3JurisCode: String? = nil,
            tax4Name: String? = nil,
            tax4Rate: Double? = nil,
            tax4JurisType: Chargebee.CsvTaxRule.Tax4JurisType? = nil,
            tax4JurisName: String? = nil,
            tax4JurisCode: String? = nil,
            status: Chargebee.CsvTaxRule.Status? = nil,
            timeZone: String? = nil,
            validFrom: Int64? = nil,
            validTill: Int64? = nil,
            serviceType: Chargebee.CsvTaxRule.ServiceType? = nil,
            ruleWeight: Int32? = nil
        ) {
            self.tax1Name = tax1Name
            self.tax1Rate = tax1Rate
            self.overwrite = overwrite
            self.taxProfileName = taxProfileName
            self.country = country
            self.state = state
            self.zipCode = zipCode
            self.zipCodeStart = zipCodeStart
            self.zipCodeEnd = zipCodeEnd
            self.tax1JurisType = tax1JurisType
            self.tax1JurisName = tax1JurisName
            self.tax1JurisCode = tax1JurisCode
            self.tax2Name = tax2Name
            self.tax2Rate = tax2Rate
            self.tax2JurisType = tax2JurisType
            self.tax2JurisName = tax2JurisName
            self.tax2JurisCode = tax2JurisCode
            self.tax3Name = tax3Name
            self.tax3Rate = tax3Rate
            self.tax3JurisType = tax3JurisType
            self.tax3JurisName = tax3JurisName
            self.tax3JurisCode = tax3JurisCode
            self.tax4Name = tax4Name
            self.tax4Rate = tax4Rate
            self.tax4JurisType = tax4JurisType
            self.tax4JurisName = tax4JurisName
            self.tax4JurisCode = tax4JurisCode
            self.status = status
            self.timeZone = timeZone
            self.validFrom = validFrom
            self.validTill = validTill
            self.serviceType = serviceType
            self.ruleWeight = ruleWeight
        }
    }
}

extension Chargebee.CsvTaxRule.Tax1JurisType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "country": .country
            case "federal": .federal
            case "state": .state
            case "county": .county
            case "city": .city
            case "special": .special
            case "unincorporated": .unincorporated
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .country: "country"
        case .federal: "federal"
        case .state: "state"
        case .county: "county"
        case .city: "city"
        case .special: "special"
        case .unincorporated: "unincorporated"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Chargebee.CsvTaxRule.Tax2JurisType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "country": .country
            case "federal": .federal
            case "state": .state
            case "county": .county
            case "city": .city
            case "special": .special
            case "unincorporated": .unincorporated
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .country: "country"
        case .federal: "federal"
        case .state: "state"
        case .county: "county"
        case .city: "city"
        case .special: "special"
        case .unincorporated: "unincorporated"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Chargebee.CsvTaxRule.Tax3JurisType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "country": .country
            case "federal": .federal
            case "state": .state
            case "county": .county
            case "city": .city
            case "special": .special
            case "unincorporated": .unincorporated
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .country: "country"
        case .federal: "federal"
        case .state: "state"
        case .county: "county"
        case .city: "city"
        case .special: "special"
        case .unincorporated: "unincorporated"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Chargebee.CsvTaxRule.Tax4JurisType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "country": .country
            case "federal": .federal
            case "state": .state
            case "county": .county
            case "city": .city
            case "special": .special
            case "unincorporated": .unincorporated
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .country: "country"
        case .federal: "federal"
        case .state: "state"
        case .county: "county"
        case .city: "city"
        case .special: "special"
        case .unincorporated: "unincorporated"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Chargebee.CsvTaxRule.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "expired": .expired
            case "scheduled": .scheduled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .expired: "expired"
        case .scheduled: "scheduled"
        case .other(let value): value
        }
    }
}

extension Chargebee.CsvTaxRule.ServiceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "digital": .digital
            case "other": .other
            case "not_applicable": .notApplicable
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .digital: "digital"
        case .other: "other"
        case .notApplicable: "not_applicable"
        case .otherValue(let value): value
        }
    }
}

extension Chargebee.CsvTaxRule {
    public enum Tax1JurisType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case country
        case federal
        case state
        case county
        case city
        case special
        case unincorporated
        case other
        case otherValue(String)
    }
}

extension Chargebee.CsvTaxRule {
    public enum Tax2JurisType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case country
        case federal
        case state
        case county
        case city
        case special
        case unincorporated
        case other
        case otherValue(String)
    }
}

extension Chargebee.CsvTaxRule {
    public enum Tax3JurisType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case country
        case federal
        case state
        case county
        case city
        case special
        case unincorporated
        case other
        case otherValue(String)
    }
}

extension Chargebee.CsvTaxRule {
    public enum Tax4JurisType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case country
        case federal
        case state
        case county
        case city
        case special
        case unincorporated
        case other
        case otherValue(String)
    }
}

extension Chargebee.CsvTaxRule {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case expired
        case scheduled
        case other(String)
    }
}

extension Chargebee.CsvTaxRule {
    public enum ServiceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case digital
        case other
        case notApplicable
        case otherValue(String)
    }
}
