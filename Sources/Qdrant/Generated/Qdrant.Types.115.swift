public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HardwareTelemetry: Hashable, Sendable, JSON.Coded {
        public var collectionData: [String: Qdrant.HardwareUsage]

        public init(collectionData: [String: Qdrant.HardwareUsage]) {
            self.collectionData = collectionData
        }
    }
}

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchThreadPoolTelemetry: Hashable, Sendable, JSON.Coded {
        public var mode: String
        public var highCpuThreads: Int64
        public var highIoThreads: Int64

        public init(mode: String, highCpuThreads: Int64, highIoThreads: Int64) {
            self.mode = mode
            self.highCpuThreads = highCpuThreads
            self.highIoThreads = highIoThreads
        }
    }
}
