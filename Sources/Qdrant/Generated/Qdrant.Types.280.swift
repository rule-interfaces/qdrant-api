public import JSON
public import JSON_Macros

extension Qdrant {
    public enum ShardCleanStatusTelemetry: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.ShardCleanStatusTelemetry.Choice)
        indirect case object(Qdrant.ShardCleanStatusTelemetry.Object)
        indirect case objectValue(Qdrant.ShardCleanStatusTelemetry.ObjectValue)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["progress"]) { return .object(try Qdrant.ShardCleanStatusTelemetry.Object.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["failed"]) { return .objectValue(try Qdrant.ShardCleanStatusTelemetry.ObjectValue.coder.parse(json: json)) }
                    if json.isString && [.string("started"), .string("done"), .string("cancelled")].contains(json) {
                        return .choice(try Qdrant.ShardCleanStatusTelemetry.Choice.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .choice(let value): try Qdrant.ShardCleanStatusTelemetry.Choice.coder.json(value)
                    case .object(let value): try Qdrant.ShardCleanStatusTelemetry.Object.coder.json(value)
                    case .objectValue(let value): try Qdrant.ShardCleanStatusTelemetry.ObjectValue.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.ShardCleanStatusTelemetry {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case started
        case done
        case cancelled
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "started": .started
                case "done": .done
                case "cancelled": .cancelled
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .started: "started"
            case .done: "done"
            case .cancelled: "cancelled"
            case .other(let value): value
            }
        }
    }
}

extension Qdrant.ShardCleanStatusTelemetry {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var progress: Qdrant.ShardCleanStatusProgressTelemetry

        public init(progress: Qdrant.ShardCleanStatusProgressTelemetry) {
            self.progress = progress
        }
    }
}

extension Qdrant.ShardCleanStatusTelemetry {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValue: Hashable, Sendable, JSON.Coded {
        public var failed: Qdrant.ShardCleanStatusFailedTelemetry

        public init(failed: Qdrant.ShardCleanStatusFailedTelemetry) {
            self.failed = failed
        }
    }
}
