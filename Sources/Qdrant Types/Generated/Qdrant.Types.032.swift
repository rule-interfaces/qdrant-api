public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Record: Hashable, Sendable, JSON.Coded {
        public var id: Qdrant.ExtendedPointId
        public var payload: Qdrant.Record.Payload?
        public var vector: Qdrant.Record.Vector?
        public var shardKey: Qdrant.Record.ShardKey?
        public var orderValue: Qdrant.Record.OrderValue?

        public init(
            id: Qdrant.ExtendedPointId,
            payload: Qdrant.Record.Payload? = nil,
            vector: Qdrant.Record.Vector? = nil,
            shardKey: Qdrant.Record.ShardKey? = nil,
            orderValue: Qdrant.Record.OrderValue? = nil
        ) {
            self.id = id
            self.payload = payload
            self.vector = vector
            self.shardKey = shardKey
            self.orderValue = orderValue
        }
    }
}

extension Qdrant.Record.Payload {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .payload(try JSON.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .payload(let value): try JSON.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.Record.Vector {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true {
                    do throws(JSON.Error) {
                        return .vectorStructOutput(try Qdrant.VectorStructOutput.coder.parse(json: json))
                    } catch {}
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .vectorStructOutput(let value): try Qdrant.VectorStructOutput.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.Record.ShardKey {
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

extension Qdrant.Record.OrderValue {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true {
                    do throws(JSON.Error) {
                        return .orderValue(try Qdrant.OrderValue.coder.parse(json: json))
                    } catch {}
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .orderValue(let value): try Qdrant.OrderValue.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.Record {
    public enum Payload: Hashable, Sendable, JSON.Coded {
        indirect case payload(JSON)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.Record {
    public enum Vector: Hashable, Sendable, JSON.Coded {
        indirect case vectorStructOutput(Qdrant.VectorStructOutput)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.Record {
    public enum ShardKey: Hashable, Sendable, JSON.Coded {
        indirect case shardKey(Qdrant.ShardKey)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.Record {
    public enum OrderValue: Hashable, Sendable, JSON.Coded {
        indirect case orderValue(Qdrant.OrderValue)
        indirect case any(JSON)
        case other(JSON)
    }
}
