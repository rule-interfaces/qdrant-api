public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorDataInfo: Hashable, Sendable, JSON.Coded {
        public var numVectors: UInt
        public var numIndexedVectors: UInt
        public var numDeletedVectors: UInt
        public var ioBackend: Qdrant.VectorDataInfo.IoBackend?

        public init(numVectors: UInt, numIndexedVectors: UInt, numDeletedVectors: UInt, ioBackend: Qdrant.VectorDataInfo.IoBackend? = nil) {
            self.numVectors = numVectors
            self.numIndexedVectors = numIndexedVectors
            self.numDeletedVectors = numDeletedVectors
            self.ioBackend = ioBackend
        }
    }
}

extension Qdrant.VectorDataInfo.IoBackend.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mmap": .mmap
            case "io_uring": .ioUring
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mmap: "mmap"
        case .ioUring: "io_uring"
        case .other(let value): value
        }
    }
}

extension Qdrant.VectorDataInfo.IoBackend {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("mmap"), .string("io_uring")].contains(json) { return .choice(try Qdrant.VectorDataInfo.IoBackend.Choice.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.VectorDataInfo.IoBackend.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.VectorDataInfo.IoBackend {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mmap
        case ioUring
        case other(String)
    }
}

extension Qdrant.VectorDataInfo {
    public enum IoBackend: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.VectorDataInfo.IoBackend.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}
