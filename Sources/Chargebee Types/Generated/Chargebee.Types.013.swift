public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageFile: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var mimeType: String
        public var errorCode: String?
        public var errorReason: String?
        public var status: Chargebee.UsageFile.Status?
        public var totalRecordsCount: Int64?
        public var processedRecordsCount: Int64?
        public var failedRecordsCount: Int64?
        public var fileSizeInBytes: Int64?
        public var processingStartedAt: Int64?
        public var processingCompletedAt: Int64?
        public var uploadedBy: String?
        public var uploadedAt: Int64?
        public var errorFilePath: String?
        public var errorFileUrl: String?
        public var uploadDetails: Chargebee.UsageFile.UploadDetails?

        public init(
            id: String,
            name: String,
            mimeType: String,
            errorCode: String? = nil,
            errorReason: String? = nil,
            status: Chargebee.UsageFile.Status? = nil,
            totalRecordsCount: Int64? = nil,
            processedRecordsCount: Int64? = nil,
            failedRecordsCount: Int64? = nil,
            fileSizeInBytes: Int64? = nil,
            processingStartedAt: Int64? = nil,
            processingCompletedAt: Int64? = nil,
            uploadedBy: String? = nil,
            uploadedAt: Int64? = nil,
            errorFilePath: String? = nil,
            errorFileUrl: String? = nil,
            uploadDetails: Chargebee.UsageFile.UploadDetails? = nil
        ) {
            self.id = id
            self.name = name
            self.mimeType = mimeType
            self.errorCode = errorCode
            self.errorReason = errorReason
            self.status = status
            self.totalRecordsCount = totalRecordsCount
            self.processedRecordsCount = processedRecordsCount
            self.failedRecordsCount = failedRecordsCount
            self.fileSizeInBytes = fileSizeInBytes
            self.processingStartedAt = processingStartedAt
            self.processingCompletedAt = processingCompletedAt
            self.uploadedBy = uploadedBy
            self.uploadedAt = uploadedAt
            self.errorFilePath = errorFilePath
            self.errorFileUrl = errorFileUrl
            self.uploadDetails = uploadDetails
        }
    }
}

extension Chargebee.UsageFile.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "imported": .imported
            case "processing": .processing
            case "processed": .processed
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "queued"
        case .imported: "imported"
        case .processing: "processing"
        case .processed: "processed"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Chargebee.UsageFile {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case imported
        case processing
        case processed
        case failed
        case other(String)
    }
}

extension Chargebee.UsageFile {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UploadDetails: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var expiresAt: Int64

        public init(url: String, expiresAt: Int64) {
            self.url = url
            self.expiresAt = expiresAt
        }
    }
}
