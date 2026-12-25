public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HardwareUsage: Hashable, Sendable, JSON.Coded {
        public var cpu: Int64?
        public var payloadIoRead: Int64?
        public var payloadIoWrite: Int64?
        public var payloadIndexIoRead: Int64?
        public var payloadIndexIoWrite: Int64?
        public var vectorIoRead: Int64?
        public var vectorIoWrite: Int64?
        public var remoteIoCachedRead: Int64?
        public var remoteIoNonCachedRead: Int64?
        public var updatedBytes: Int64?
        public var updatedIndexedBytes: Int64?

        public init(
            cpu: Int64? = nil,
            payloadIoRead: Int64? = nil,
            payloadIoWrite: Int64? = nil,
            payloadIndexIoRead: Int64? = nil,
            payloadIndexIoWrite: Int64? = nil,
            vectorIoRead: Int64? = nil,
            vectorIoWrite: Int64? = nil,
            remoteIoCachedRead: Int64? = nil,
            remoteIoNonCachedRead: Int64? = nil,
            updatedBytes: Int64? = nil,
            updatedIndexedBytes: Int64? = nil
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
