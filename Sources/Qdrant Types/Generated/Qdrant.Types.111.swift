public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MemoryTelemetry: Hashable, Sendable, JSON.Coded {
        public var activeBytes: UInt
        public var allocatedBytes: UInt
        public var metadataBytes: UInt
        public var residentBytes: UInt
        public var retainedBytes: UInt

        public init(activeBytes: UInt, allocatedBytes: UInt, metadataBytes: UInt, residentBytes: UInt, retainedBytes: UInt) {
            self.activeBytes = activeBytes
            self.allocatedBytes = allocatedBytes
            self.metadataBytes = metadataBytes
            self.residentBytes = residentBytes
            self.retainedBytes = retainedBytes
        }
    }
}
