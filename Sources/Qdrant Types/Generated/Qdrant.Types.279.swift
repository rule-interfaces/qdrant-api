public import JSON
public import JSON_Macros

extension Qdrant {
    public enum ShardCleanStatusTelemetry: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.ShardCleanStatusTelemetry.Choice)
        indirect case progress(Qdrant.ShardCleanStatusTelemetry.Progress)
        indirect case failed(Qdrant.ShardCleanStatusTelemetry.Failed)
        case other(JSON)
    }
}

extension Qdrant.ShardCleanStatusTelemetry.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "started": .started
            case "done": .done
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .started: "started"
        case .done: "done"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension Qdrant.ShardCleanStatusTelemetry {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("started"), .string("done"), .string("cancelled")].contains(json) { return .choice(try Qdrant.ShardCleanStatusTelemetry.Choice.coder.parse(json: json)) }
                if json.isObject && Qdrant.has(json, ["progress"]) { return .progress(try Qdrant.ShardCleanStatusTelemetry.Progress.coder.parse(json: json)) }
                if json.isObject && Qdrant.has(json, ["failed"]) { return .failed(try Qdrant.ShardCleanStatusTelemetry.Failed.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.ShardCleanStatusTelemetry.Choice.coder.json(value)
                case .progress(let value): try Qdrant.ShardCleanStatusTelemetry.Progress.coder.json(value)
                case .failed(let value): try Qdrant.ShardCleanStatusTelemetry.Failed.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.ShardCleanStatusTelemetry {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case started
        case done
        case cancelled
        case other(String)
    }
}

extension Qdrant.ShardCleanStatusTelemetry {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Progress: Hashable, Sendable, JSON.Coded {
        public var progress: Qdrant.ShardCleanStatusProgressTelemetry

        public init(progress: Qdrant.ShardCleanStatusProgressTelemetry) {
            self.progress = progress
        }
    }
}

extension Qdrant.ShardCleanStatusTelemetry {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Failed: Hashable, Sendable, JSON.Coded {
        public var failed: Qdrant.ShardCleanStatusFailedTelemetry

        public init(failed: Qdrant.ShardCleanStatusFailedTelemetry) {
            self.failed = failed
        }
    }
}
