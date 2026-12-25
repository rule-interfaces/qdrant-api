public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SparseVectorParams: Hashable, Sendable, JSON.Coded {
        public var index: Qdrant.SparseVectorParams.Index?
        public var modifier: Qdrant.SparseVectorParams.Modifier?

        public init(index: Qdrant.SparseVectorParams.Index? = nil, modifier: Qdrant.SparseVectorParams.Modifier? = nil) {
            self.index = index
            self.modifier = modifier
        }
    }
}

extension Qdrant.SparseVectorParams.Index {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .sparseIndexParams(try Qdrant.SparseIndexParams.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .sparseIndexParams(let value): try Qdrant.SparseIndexParams.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.SparseVectorParams.Modifier.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "idf": .idf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .idf: "idf"
        case .other(let value): value
        }
    }
}

extension Qdrant.SparseVectorParams.Modifier {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("none"), .string("idf")].contains(json) { return .choice(try Qdrant.SparseVectorParams.Modifier.Choice.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.SparseVectorParams.Modifier.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.SparseVectorParams.Modifier {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case idf
        case other(String)
    }
}

extension Qdrant.SparseVectorParams {
    public enum Index: Hashable, Sendable, JSON.Coded {
        indirect case sparseIndexParams(Qdrant.SparseIndexParams)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.SparseVectorParams {
    public enum Modifier: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.SparseVectorParams.Modifier.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}
