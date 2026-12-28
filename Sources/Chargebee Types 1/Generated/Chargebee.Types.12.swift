public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contact: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var enabled: Bool
        public var sendAccountEmail: Bool
        public var sendBillingEmail: Bool
        public var firstName: String?
        public var lastName: String?
        public var phone: String?
        public var label: String?

        public init(
            id: String,
            email: Coder::Coder.Text<Email::Email.Address>,
            enabled: Bool,
            sendAccountEmail: Bool,
            sendBillingEmail: Bool,
            firstName: String? = nil,
            lastName: String? = nil,
            phone: String? = nil,
            label: String? = nil
        ) {
            self.id = id
            self.email = email
            self.enabled = enabled
            self.sendAccountEmail = sendAccountEmail
            self.sendBillingEmail = sendBillingEmail
            self.firstName = firstName
            self.lastName = lastName
            self.phone = phone
            self.label = label
        }
    }
}
