public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WithLookup: Hashable, Sendable, JSON.Coded {
        public var collection: String
        public var withPayload: Qdrant.WithLookup.WithPayload?
        public var withVectors: Qdrant.WithLookup.WithVectors?

        public init(collection: String, withPayload: Qdrant.WithLookup.WithPayload? = nil, withVectors: Qdrant.WithLookup.WithVectors? = nil) {
            self.collection = collection
            self.withPayload = withPayload
            self.withVectors = withVectors
        }
    }
}

extension Qdrant.WithLookup.WithPayload {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true {
                    do throws(JSON.Error) {
                        return .withPayloadInterface(try Qdrant.WithPayloadInterface.coder.parse(json: json))
                    } catch {}
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .withPayloadInterface(let value): try Qdrant.WithPayloadInterface.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.WithLookup.WithVectors {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true {
                    do throws(JSON.Error) {
                        return .withVector(try Qdrant.WithVector.coder.parse(json: json))
                    } catch {}
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .withVector(let value): try Qdrant.WithVector.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.WithLookup {
    public enum WithPayload: Hashable, Sendable, JSON.Coded {
        indirect case withPayloadInterface(Qdrant.WithPayloadInterface)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.WithLookup {
    public enum WithVectors: Hashable, Sendable, JSON.Coded {
        indirect case withVector(Qdrant.WithVector)
        indirect case any(JSON)
        case other(JSON)
    }
}
