public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollectionParamsDiff: Hashable, Sendable, JSON.Coded {
        public var replicationFactor: UInt32?
        public var writeConsistencyFactor: UInt32?
        public var readFanOutFactor: UInt32?
        public var readFanOutDelayMs: UInt64?
        public var onDiskPayload: Bool?
        public var payload: Qdrant.CollectionParamsDiff.Payload?
        public var idTracker: Qdrant.CollectionParamsDiff.IdTracker?

        public init(
            replicationFactor: UInt32? = nil,
            writeConsistencyFactor: UInt32? = nil,
            readFanOutFactor: UInt32? = nil,
            readFanOutDelayMs: UInt64? = nil,
            onDiskPayload: Bool? = nil,
            payload: Qdrant.CollectionParamsDiff.Payload? = nil,
            idTracker: Qdrant.CollectionParamsDiff.IdTracker? = nil
        ) {
            self.replicationFactor = replicationFactor
            self.writeConsistencyFactor = writeConsistencyFactor
            self.readFanOutFactor = readFanOutFactor
            self.readFanOutDelayMs = readFanOutDelayMs
            self.onDiskPayload = onDiskPayload
            self.payload = payload
            self.idTracker = idTracker
        }
    }
}

extension Qdrant.CollectionParamsDiff.Payload {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .payloadStorageParams(try Qdrant.PayloadStorageParams.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .payloadStorageParams(let value): try Qdrant.PayloadStorageParams.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.CollectionParamsDiff.IdTracker {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .idTrackerParams(try Qdrant.IdTrackerParams.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .idTrackerParams(let value): try Qdrant.IdTrackerParams.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.CollectionParamsDiff {
    public enum Payload: Hashable, Sendable, JSON.Coded {
        indirect case payloadStorageParams(Qdrant.PayloadStorageParams)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.CollectionParamsDiff {
    public enum IdTracker: Hashable, Sendable, JSON.Coded {
        indirect case idTrackerParams(Qdrant.IdTrackerParams)
        indirect case any(JSON)
        case other(JSON)
    }
}
