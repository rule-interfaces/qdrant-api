public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MemoryTelemetry: Hashable, Sendable, JSON.Coded {
        public var activeBytes: Int64
        public var allocatedBytes: Int64
        public var metadataBytes: Int64
        public var residentBytes: Int64
        public var retainedBytes: Int64

        public init(activeBytes: Int64, allocatedBytes: Int64, metadataBytes: Int64, residentBytes: Int64, retainedBytes: Int64) {
            self.activeBytes = activeBytes
            self.allocatedBytes = allocatedBytes
            self.metadataBytes = metadataBytes
            self.residentBytes = residentBytes
            self.retainedBytes = retainedBytes
        }
    }
}
