public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImpactedCustomer: Hashable, Sendable, JSON.Coded {
        public var actionType: String?
        public var download: Chargebee.ImpactedCustomer.Download?

        public init(actionType: String? = nil, download: Chargebee.ImpactedCustomer.Download? = nil) {
            self.actionType = actionType
            self.download = download
        }
    }
}

extension Chargebee.ImpactedCustomer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Download: Hashable, Sendable, JSON.Coded {
        public var downloadUrl: String
        public var validTill: Int64
        public var mimeType: String?

        public init(downloadUrl: String, validTill: Int64, mimeType: String? = nil) {
            self.downloadUrl = downloadUrl
            self.validTill = validTill
            self.mimeType = mimeType
        }
    }
}
