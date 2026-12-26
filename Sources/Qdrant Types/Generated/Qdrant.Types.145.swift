public import JSON
public import JSON_Macros

extension Qdrant {
    public enum TrackerStatus: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.TrackerStatus.Choice)
        indirect case cancelled(Qdrant.TrackerStatus.Cancelled)
        indirect case error(Qdrant.TrackerStatus.Error)
        case other(JSON)
    }
}

extension Qdrant.TrackerStatus.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "optimizing": .optimizing
            case "done": .done
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .optimizing: "optimizing"
        case .done: "done"
        case .other(let value): value
        }
    }
}

extension Qdrant.TrackerStatus {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Qdrant.has(json, ["cancelled"]) { return .cancelled(try Qdrant.TrackerStatus.Cancelled.coder.parse(json: json)) }
                if json.isObject && Qdrant.has(json, ["error"]) { return .error(try Qdrant.TrackerStatus.Error.coder.parse(json: json)) }
                if json.isString && [.string("optimizing"), .string("done")].contains(json) { return .choice(try Qdrant.TrackerStatus.Choice.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.TrackerStatus.Choice.coder.json(value)
                case .cancelled(let value): try Qdrant.TrackerStatus.Cancelled.coder.json(value)
                case .error(let value): try Qdrant.TrackerStatus.Error.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.TrackerStatus {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case optimizing
        case done
        case other(String)
    }
}

extension Qdrant.TrackerStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cancelled: Hashable, Sendable, JSON.Coded {
        public var cancelled: String

        public init(cancelled: String) {
            self.cancelled = cancelled
        }
    }
}

extension Qdrant.TrackerStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var error: String

        public init(error: String) {
            self.error = error
        }
    }
}
