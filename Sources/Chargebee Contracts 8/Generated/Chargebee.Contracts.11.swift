public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ChargebeeContracts8 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UsageFiles: UsageFiles.Interface, Sendable {
        public protocol Interface {
            var processingStatus: ChargebeeContracts8.UsageFiles.ProcessingStatus { get }
            var uploadUrl: ChargebeeContracts8.UsageFiles.UploadUrl { get }
        }
    }
}

extension ChargebeeContracts8.UsageFiles: HTTP.Interface {}
