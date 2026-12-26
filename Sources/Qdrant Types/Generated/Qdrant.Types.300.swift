public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SegmentConfig: Hashable, Sendable, JSON.Coded {
        public var payloadStorageType: Qdrant.PayloadStorageType
        public var vectorData: [String: Qdrant.VectorDataConfig]?
        public var sparseVectorData: [String: Qdrant.SparseVectorDataConfig]?
        public var idTrackerMemory: Qdrant.SegmentConfig.IdTrackerMemory?

        public init(
            payloadStorageType: Qdrant.PayloadStorageType,
            vectorData: [String: Qdrant.VectorDataConfig]? = nil,
            sparseVectorData: [String: Qdrant.SparseVectorDataConfig]? = nil,
            idTrackerMemory: Qdrant.SegmentConfig.IdTrackerMemory? = nil
        ) {
            self.payloadStorageType = payloadStorageType
            self.vectorData = vectorData
            self.sparseVectorData = sparseVectorData
            self.idTrackerMemory = idTrackerMemory
        }
    }
}

extension Qdrant.SegmentConfig.IdTrackerMemory.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cold": .cold
            case "cached": .cached
            case "pinned": .pinned
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cold: "cold"
        case .cached: "cached"
        case .pinned: "pinned"
        case .other(let value): value
        }
    }
}

extension Qdrant.SegmentConfig.IdTrackerMemory {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("cold"), .string("cached"), .string("pinned")].contains(json) { return .choice(try Qdrant.SegmentConfig.IdTrackerMemory.Choice.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.SegmentConfig.IdTrackerMemory.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.SegmentConfig.IdTrackerMemory {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cold
        case cached
        case pinned
        case other(String)
    }
}

extension Qdrant.SegmentConfig {
    public enum IdTrackerMemory: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.SegmentConfig.IdTrackerMemory.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}
