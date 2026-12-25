public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartResharding: Hashable, Sendable, JSON.Coded {
        public var direction: Qdrant.StartResharding.Direction
        public var peerId: UInt64?
        public var shardKey: Qdrant.StartResharding.ShardKey?

        public init(direction: Qdrant.StartResharding.Direction, peerId: UInt64? = nil, shardKey: Qdrant.StartResharding.ShardKey? = nil) {
            self.direction = direction
            self.peerId = peerId
            self.shardKey = shardKey
        }
    }
}

extension Qdrant.StartResharding.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "up": .up
            case "down": .down
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .up: "up"
        case .down: "down"
        case .other(let value): value
        }
    }
}

extension Qdrant.StartResharding.ShardKey {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true {
                    do throws(JSON.Error) {
                        return .shardKey(try Qdrant.ShardKey.coder.parse(json: json))
                    } catch {}
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .shardKey(let value): try Qdrant.ShardKey.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.StartResharding {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case up
        case down
        case other(String)
    }
}

extension Qdrant.StartResharding {
    public enum ShardKey: Hashable, Sendable, JSON.Coded {
        indirect case shardKey(Qdrant.ShardKey)
        indirect case any(JSON)
        case other(JSON)
    }
}
