public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecommendInput: Hashable, Sendable, JSON.Coded {
        public var positive: [Qdrant.VectorInput]?
        public var negative: [Qdrant.VectorInput]?
        public var strategy: Qdrant.RecommendInput.Strategy?

        public init(positive: [Qdrant.VectorInput]? = nil, negative: [Qdrant.VectorInput]? = nil, strategy: Qdrant.RecommendInput.Strategy? = nil) {
            self.positive = positive
            self.negative = negative
            self.strategy = strategy
        }
    }
}

extension Qdrant.RecommendInput.Strategy.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "average_vector": .averageVector
            case "best_score": .bestScore
            case "sum_scores": .sumScores
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .averageVector: "average_vector"
        case .bestScore: "best_score"
        case .sumScores: "sum_scores"
        case .other(let value): value
        }
    }
}

extension Qdrant.RecommendInput.Strategy {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("average_vector"), .string("best_score"), .string("sum_scores")].contains(json) {
                    return .choice(try Qdrant.RecommendInput.Strategy.Choice.coder.parse(json: json))
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Qdrant.RecommendInput.Strategy.Choice.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.RecommendInput.Strategy {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case averageVector
        case bestScore
        case sumScores
        case other(String)
    }
}

extension Qdrant.RecommendInput {
    public enum Strategy: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.RecommendInput.Strategy.Choice)
        indirect case any(JSON)
        case other(JSON)
    }
}
