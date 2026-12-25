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
        public var highCpuThreads: UInt
        public var highIoThreads: UInt

        public init(mode: String, highCpuThreads: UInt, highIoThreads: UInt) {
            self.mode = mode
            self.highCpuThreads = highCpuThreads
            self.highIoThreads = highIoThreads
        }
    }
}
