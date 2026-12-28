public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImpactedSubscription: Hashable, Sendable, JSON.Coded {
        public var count: Int32?
        public var subscriptionIds: [JSON]?
        public var download: Chargebee.ImpactedSubscription.Download?

        public init(count: Int32? = nil, subscriptionIds: [JSON]? = nil, download: Chargebee.ImpactedSubscription.Download? = nil) {
            self.count = count
            self.subscriptionIds = subscriptionIds
            self.download = download
        }
    }
}

extension Chargebee.ImpactedSubscription {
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
