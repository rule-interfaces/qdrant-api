public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HnswConfigDiff: Hashable, Sendable, JSON.Coded {
        public var m: UInt?
        public var efConstruct: UInt?
        public var fullScanThreshold: UInt?
        public var maxIndexingThreads: UInt?
        public var onDisk: Bool?
        public var memory: Qdrant.HnswConfigDiff.Memory?
        public var payloadM: UInt?
        public var inlineStorage: Bool?
        public var indexingAlgorithm: Qdrant.HnswConfigDiff.IndexingAlgorithm?
        public var indexingEffort: Qdrant.HnswConfigDiff.IndexingEffort?

        public init(
            m: UInt? = nil,
            efConstruct: UInt? = nil,
            fullScanThreshold: UInt? = nil,
            maxIndexingThreads: UInt? = nil,
            onDisk: Bool? = nil,
            memory: Qdrant.HnswConfigDiff.Memory? = nil,
            payloadM: UInt? = nil,
            inlineStorage: Bool? = nil,
            indexingAlgorithm: Qdrant.HnswConfigDiff.IndexingAlgorithm? = nil,
            indexingEffort: Qdrant.HnswConfigDiff.IndexingEffort? = nil
        ) {
            self.m = m
            self.efConstruct = efConstruct
            self.fullScanThreshold = fullScanThreshold
            self.maxIndexingThreads = maxIndexingThreads
            self.onDisk = onDisk
            self.memory = memory
            self.payloadM = payloadM
            self.inlineStorage = inlineStorage
            self.indexingAlgorithm = indexingAlgorithm
            self.indexingEffort = indexingEffort
        }
    }
}

extension Qdrant.HnswConfigDiff.Memory.Choice {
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

extension Qdrant.HnswConfigDiff.Memory {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("cold"), .string("cached"), .string("pinned")].contains(json) { return .choice(try Qdrant.HnswConfigDiff.Memory.Choice.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.HnswConfigDiff.Memory.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.HnswConfigDiff.Memory {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cold
        case cached
        case pinned
        case other(String)
    }
}

extension Qdrant.HnswConfigDiff.IndexingAlgorithm.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "hnsw": .hnsw
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .hnsw: "hnsw"
        case .other(let value): value
        }
    }
}

extension Qdrant.HnswConfigDiff.IndexingAlgorithm {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("auto"), .string("hnsw")].contains(json) { return .choice(try Qdrant.HnswConfigDiff.IndexingAlgorithm.Choice.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.HnswConfigDiff.IndexingAlgorithm.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.HnswConfigDiff.IndexingAlgorithm {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case hnsw
        case other(String)
    }
}

extension Qdrant.HnswConfigDiff.IndexingEffort.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "xhigh": .xhigh
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .xhigh: "xhigh"
        case .other(let value): value
        }
    }
}

extension Qdrant.HnswConfigDiff.IndexingEffort {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("low"), .string("medium"), .string("high"), .string("xhigh")].contains(json) {
                    return .choice(try Qdrant.HnswConfigDiff.IndexingEffort.Choice.coder.parse(json: json))
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.HnswConfigDiff.IndexingEffort.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.HnswConfigDiff.IndexingEffort {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case xhigh
        case other(String)
    }
}

extension Qdrant.HnswConfigDiff {
    public enum Memory: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.HnswConfigDiff.Memory.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.HnswConfigDiff {
    public enum IndexingAlgorithm: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.HnswConfigDiff.IndexingAlgorithm.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.HnswConfigDiff {
    public enum IndexingEffort: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.HnswConfigDiff.IndexingEffort.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}
