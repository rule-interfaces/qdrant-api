public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScrollResult: Hashable, Sendable, JSON.Coded {
        public var points: [Qdrant.Record]
        public var nextPageOffset: Qdrant.ScrollResult.NextPageOffset?

        public init(points: [Qdrant.Record], nextPageOffset: Qdrant.ScrollResult.NextPageOffset? = nil) {
            self.points = points
            self.nextPageOffset = nextPageOffset
        }
    }
}

extension Qdrant.ScrollResult {
    public enum NextPageOffset: Hashable, Sendable, JSON.Coded {
        indirect case any(Qdrant.ExtendedPointId)
        indirect case anyValue(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if true {
                        do throws(JSON.Error) { return .any(try Qdrant.ExtendedPointId.coder.parse(json: json)) } catch {}
                    }
                    if true { return .anyValue(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .any(let value): try Qdrant.ExtendedPointId.coder.json(value)
                    case .anyValue(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
