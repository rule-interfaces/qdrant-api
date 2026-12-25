public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppFeaturesTelemetry: Hashable, Sendable, JSON.Coded {
        public var debug: Bool
        public var serviceDebugFeature: Bool
        public var recoveryMode: Bool
        public var gpu: Bool
        public var rocksdb: Bool
        public var staging: Bool

        public init(debug: Bool, serviceDebugFeature: Bool, recoveryMode: Bool, gpu: Bool, rocksdb: Bool, staging: Bool) {
            self.debug = debug
            self.serviceDebugFeature = serviceDebugFeature
            self.recoveryMode = recoveryMode
            self.gpu = gpu
            self.rocksdb = rocksdb
            self.staging = staging
        }
    }
}
