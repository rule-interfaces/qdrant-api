public import JSON
public import JSON_Macros

extension Qdrant {
    public enum Indexes: Hashable, Sendable, JSON.Coded {
        indirect case object(Qdrant.Indexes.Object)
        indirect case objectValue(Qdrant.Indexes.ObjectValue)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("plain") { return .object(try Qdrant.Indexes.Object.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("hnsw") { return .objectValue(try Qdrant.Indexes.ObjectValue.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .object(let value): try Qdrant.Indexes.Object.coder.json(value)
                    case .objectValue(let value): try Qdrant.Indexes.ObjectValue.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.Indexes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var options: JSON

        public init(type: String, options: JSON) {
            self.type = type
            self.options = options
        }
    }
}

extension Qdrant.Indexes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValue: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var options: Qdrant.HnswConfig

        public init(type: String, options: Qdrant.HnswConfig) {
            self.type = type
            self.options = options
        }
    }
}
