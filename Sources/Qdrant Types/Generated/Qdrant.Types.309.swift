public import JSON
public import JSON_Macros

extension Qdrant {
    public enum Indexes: Hashable, Sendable, JSON.Coded {
        indirect case plain(Qdrant.Indexes.Plain)
        indirect case hnsw(Qdrant.Indexes.Hnsw)
        case other(JSON)
    }
}

extension Qdrant.Indexes.Plain.TypeValue {
    public var description: String { rawValue }
}

extension Qdrant.Indexes.Plain {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case plain
    }
}

extension Qdrant.Indexes.Hnsw.TypeValue {
    public var description: String { rawValue }
}

extension Qdrant.Indexes.Hnsw {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hnsw
    }
}

extension Qdrant.Indexes {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("plain") { return .plain(try Qdrant.Indexes.Plain.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("hnsw") { return .hnsw(try Qdrant.Indexes.Hnsw.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .plain(let value): try Qdrant.Indexes.Plain.coder.json(value)
                case .hnsw(let value): try Qdrant.Indexes.Hnsw.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.Indexes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Plain: Hashable, Sendable, JSON.Coded {
        public let type: Qdrant.Indexes.Plain.TypeValue
        public var options: JSON

        public init(options: JSON) {
            self.options = options
            self.type = .plain
        }

        private init(type: Qdrant.Indexes.Plain.TypeValue, options: JSON) {
            self.type = type
            self.options = options
        }
    }
}

extension Qdrant.Indexes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hnsw: Hashable, Sendable, JSON.Coded {
        public let type: Qdrant.Indexes.Hnsw.TypeValue
        public var options: Qdrant.HnswConfig

        public init(options: Qdrant.HnswConfig) {
            self.options = options
            self.type = .hnsw
        }

        private init(type: Qdrant.Indexes.Hnsw.TypeValue, options: Qdrant.HnswConfig) {
            self.type = type
            self.options = options
        }
    }
}
