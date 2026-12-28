public import Chargebee_Types_1
public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationDetail: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var organizationName: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var addressLine1: String?
        public var addressLine2: String?
        public var addressLine3: String?
        public var city: String?
        public var stateCode: String?
        public var state: String?
        public var countryCode: String?
        public var zip: String?
        public var phone: String?
        public var fax: String?
        public var website: String?
        public var isVatNumberPresent: Bool?
        public var vatNumber: String?
        public var resourceVersion: Int64?
        public var updatedAt: Int64?
        public var businessEntityId: String?

        public init(
            id: String,
            organizationName: String? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            addressLine1: String? = nil,
            addressLine2: String? = nil,
            addressLine3: String? = nil,
            city: String? = nil,
            stateCode: String? = nil,
            state: String? = nil,
            countryCode: String? = nil,
            zip: String? = nil,
            phone: String? = nil,
            fax: String? = nil,
            website: String? = nil,
            isVatNumberPresent: Bool? = nil,
            vatNumber: String? = nil,
            resourceVersion: Int64? = nil,
            updatedAt: Int64? = nil,
            businessEntityId: String? = nil
        ) {
            self.id = id
            self.organizationName = organizationName
            self.email = email
            self.addressLine1 = addressLine1
            self.addressLine2 = addressLine2
            self.addressLine3 = addressLine3
            self.city = city
            self.stateCode = stateCode
            self.state = state
            self.countryCode = countryCode
            self.zip = zip
            self.phone = phone
            self.fax = fax
            self.website = website
            self.isVatNumberPresent = isVatNumberPresent
            self.vatNumber = vatNumber
            self.resourceVersion = resourceVersion
            self.updatedAt = updatedAt
            self.businessEntityId = businessEntityId
        }
    }
}
