public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HardwareUsage: Hashable, Sendable, JSON.Coded {
        public var cpu: UInt?
        public var payloadIoRead: UInt?
        public var payloadIoWrite: UInt?
        public var payloadIndexIoRead: UInt?
        public var payloadIndexIoWrite: UInt?
        public var vectorIoRead: UInt?
        public var vectorIoWrite: UInt?
        public var remoteIoCachedRead: UInt?
        public var remoteIoNonCachedRead: UInt?
        public var updatedBytes: UInt?
        public var updatedIndexedBytes: UInt?

        public init(
            cpu: UInt? = nil,
            payloadIoRead: UInt? = nil,
            payloadIoWrite: UInt? = nil,
            payloadIndexIoRead: UInt? = nil,
            payloadIndexIoWrite: UInt? = nil,
            vectorIoRead: UInt? = nil,
            vectorIoWrite: UInt? = nil,
            remoteIoCachedRead: UInt? = nil,
            remoteIoNonCachedRead: UInt? = nil,
            updatedBytes: UInt? = nil,
            updatedIndexedBytes: UInt? = nil
        ) {
            self.cpu = cpu
            self.payloadIoRead = payloadIoRead
            self.payloadIoWrite = payloadIoWrite
            self.payloadIndexIoRead = payloadIndexIoRead
            self.payloadIndexIoWrite = payloadIndexIoWrite
            self.vectorIoRead = vectorIoRead
            self.vectorIoWrite = vectorIoWrite
            self.remoteIoCachedRead = remoteIoCachedRead
            self.remoteIoNonCachedRead = remoteIoNonCachedRead
            self.updatedBytes = updatedBytes
            self.updatedIndexedBytes = updatedIndexedBytes
        }
    }
}
