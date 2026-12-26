public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecayParamsExpression: Hashable, Sendable, JSON.Coded {
        public var x: Qdrant.Expression
        public var target: Qdrant.DecayParamsExpression.Target?
        public var scale: Double?
        public var midpoint: Double?

        public init(x: Qdrant.Expression, target: Qdrant.DecayParamsExpression.Target? = nil, scale: Double? = nil, midpoint: Double? = nil) {
            self.x = x
            self.target = target
            self.scale = scale
            self.midpoint = midpoint
        }
    }
}

extension Qdrant.DecayParamsExpression.Target {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true {
                    do throws(JSON.Error) {
                        return .expression(try Qdrant.Expression.coder.parse(json: json))
                    } catch {}
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .expression(let value): try Qdrant.Expression.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.DecayParamsExpression {
    public enum Target: Hashable, Sendable, JSON.Coded {
        indirect case expression(Qdrant.Expression)
        indirect case any(JSON)
        case other(JSON)
    }
}
