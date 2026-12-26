public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderBy: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var direction: Qdrant.OrderBy.Direction?
        public var startFrom: Qdrant.OrderBy.StartFrom?

        public init(key: String, direction: Qdrant.OrderBy.Direction? = nil, startFrom: Qdrant.OrderBy.StartFrom? = nil) {
            self.key = key
            self.direction = direction
            self.startFrom = startFrom
        }
    }
}

extension Qdrant.OrderBy.Direction.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asc": .asc
            case "desc": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "asc"
        case .desc: "desc"
        case .other(let value): value
        }
    }
}

extension Qdrant.OrderBy.Direction {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("asc"), .string("desc")].contains(json) { return .choice(try Qdrant.OrderBy.Direction.Choice.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.OrderBy.Direction.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.OrderBy.Direction {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension Qdrant.OrderBy.StartFrom {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true {
                    do throws(JSON.Error) {
                        return .startFrom(try Qdrant.StartFrom.coder.parse(json: json))
                    } catch {}
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .startFrom(let value): try Qdrant.StartFrom.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.OrderBy {
    public enum Direction: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.OrderBy.Direction.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.OrderBy {
    public enum StartFrom: Hashable, Sendable, JSON.Coded {
        indirect case startFrom(Qdrant.StartFrom)
        indirect case any(JSON)
        case other(JSON)
    }
}
