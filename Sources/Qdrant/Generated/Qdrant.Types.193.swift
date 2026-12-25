public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditTelemetry: Hashable, Sendable, JSON.Coded {
        public var dir: String
        public var rotation: String
        public var maxLogFiles: Int64
        public var trustForwardedHeaders: Bool
        public var logApi: Bool
        public var output: String
        public var dirSizeBytes: Int64?

        public init(dir: String, rotation: String, maxLogFiles: Int64, trustForwardedHeaders: Bool, logApi: Bool, output: String, dirSizeBytes: Int64? = nil) {
            self.dir = dir
            self.rotation = rotation
            self.maxLogFiles = maxLogFiles
            self.trustForwardedHeaders = trustForwardedHeaders
            self.logApi = logApi
            self.output = output
            self.dirSizeBytes = dirSizeBytes
        }
    }
}
