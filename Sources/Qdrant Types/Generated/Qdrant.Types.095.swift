public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PointsList: Hashable, Sendable, JSON.Coded {
        public var points: [Qdrant.PointStruct]
        public var shardKey: Qdrant.PointsList.ShardKey?
        public var updateFilter: Qdrant.PointsList.UpdateFilter?
        public var updateMode: Qdrant.PointsList.UpdateMode?

        public init(points: [Qdrant.PointStruct], shardKey: Qdrant.PointsList.ShardKey? = nil, updateFilter: Qdrant.PointsList.UpdateFilter? = nil, updateMode: Qdrant.PointsList.UpdateMode? = nil) {
            self.points = points
            self.shardKey = shardKey
            self.updateFilter = updateFilter
            self.updateMode = updateMode
        }
    }
}

extension Qdrant.PointsList.ShardKey {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true {
                    do throws(JSON.Error) {
                        return .shardKeySelector(try Qdrant.ShardKeySelector.coder.parse(json: json))
                    } catch {}
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .shardKeySelector(let value): try Qdrant.ShardKeySelector.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.PointsList.UpdateFilter {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .filter(try Qdrant.Filter.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .filter(let value): try Qdrant.Filter.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.PointsList.UpdateMode.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "upsert": .upsert
            case "insert_only": .insertOnly
            case "update_only": .updateOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .upsert: "upsert"
        case .insertOnly: "insert_only"
        case .updateOnly: "update_only"
        case .other(let value): value
        }
    }
}

extension Qdrant.PointsList.UpdateMode {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("upsert"), .string("insert_only"), .string("update_only")].contains(json) {
                    return .choice(try Qdrant.PointsList.UpdateMode.Choice.coder.parse(json: json))
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.PointsList.UpdateMode.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.PointsList.UpdateMode {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case upsert
        case insertOnly
        case updateOnly
        case other(String)
    }
}

extension Qdrant.PointsList {
    public enum ShardKey: Hashable, Sendable, JSON.Coded {
        indirect case shardKeySelector(Qdrant.ShardKeySelector)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.PointsList {
    public enum UpdateFilter: Hashable, Sendable, JSON.Coded {
        indirect case filter(Qdrant.Filter)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.PointsList {
    public enum UpdateMode: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.PointsList.UpdateMode.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}
