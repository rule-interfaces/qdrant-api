public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdTrackerParams: Hashable, Sendable, JSON.Coded {
        public var memory: Qdrant.IdTrackerParams.Memory?

        public init(memory: Qdrant.IdTrackerParams.Memory? = nil) {
            self.memory = memory
        }
    }
}

extension Qdrant.IdTrackerParams.Memory.Choice {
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

extension Qdrant.IdTrackerParams.Memory {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("cold"), .string("cached"), .string("pinned")].contains(json) { return .choice(try Qdrant.IdTrackerParams.Memory.Choice.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.IdTrackerParams.Memory.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.IdTrackerParams.Memory {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cold
        case cached
        case pinned
        case other(String)
    }
}

extension Qdrant.IdTrackerParams {
    public enum Memory: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.IdTrackerParams.Memory.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}
