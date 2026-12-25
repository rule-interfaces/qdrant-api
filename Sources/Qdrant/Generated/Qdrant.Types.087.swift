public import JSON

extension Qdrant {
    public enum Query: Hashable, Sendable, JSON.Coded {
        indirect case nearestQuery(Qdrant.NearestQuery)
        indirect case recommendQuery(Qdrant.RecommendQuery)
        indirect case discoverQuery(Qdrant.DiscoverQuery)
        indirect case contextQuery(Qdrant.ContextQuery)
        indirect case orderByQuery(Qdrant.OrderByQuery)
        indirect case fusionQuery(Qdrant.FusionQuery)
        indirect case rrfQuery(Qdrant.RrfQuery)
        indirect case dbsfQuery(Qdrant.DbsfQuery)
        indirect case formulaQuery(Qdrant.FormulaQuery)
        indirect case sampleQuery(Qdrant.SampleQuery)
        indirect case relevanceFeedbackQuery(Qdrant.RelevanceFeedbackQuery)
        indirect case textQuery(Qdrant.TextQuery)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["sample"] == .string("random") { return .sampleQuery(try Qdrant.SampleQuery.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["nearest"]) { return .nearestQuery(try Qdrant.NearestQuery.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["recommend"]) { return .recommendQuery(try Qdrant.RecommendQuery.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["discover"]) { return .discoverQuery(try Qdrant.DiscoverQuery.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["context"]) { return .contextQuery(try Qdrant.ContextQuery.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["order_by"]) { return .orderByQuery(try Qdrant.OrderByQuery.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["fusion"]) { return .fusionQuery(try Qdrant.FusionQuery.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["rrf"]) { return .rrfQuery(try Qdrant.RrfQuery.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["dbsf"]) { return .dbsfQuery(try Qdrant.DbsfQuery.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["formula"]) { return .formulaQuery(try Qdrant.FormulaQuery.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["relevance_feedback"]) { return .relevanceFeedbackQuery(try Qdrant.RelevanceFeedbackQuery.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["text"]) { return .textQuery(try Qdrant.TextQuery.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .nearestQuery(let value): try Qdrant.NearestQuery.coder.json(value)
                    case .recommendQuery(let value): try Qdrant.RecommendQuery.coder.json(value)
                    case .discoverQuery(let value): try Qdrant.DiscoverQuery.coder.json(value)
                    case .contextQuery(let value): try Qdrant.ContextQuery.coder.json(value)
                    case .orderByQuery(let value): try Qdrant.OrderByQuery.coder.json(value)
                    case .fusionQuery(let value): try Qdrant.FusionQuery.coder.json(value)
                    case .rrfQuery(let value): try Qdrant.RrfQuery.coder.json(value)
                    case .dbsfQuery(let value): try Qdrant.DbsfQuery.coder.json(value)
                    case .formulaQuery(let value): try Qdrant.FormulaQuery.coder.json(value)
                    case .sampleQuery(let value): try Qdrant.SampleQuery.coder.json(value)
                    case .relevanceFeedbackQuery(let value): try Qdrant.RelevanceFeedbackQuery.coder.json(value)
                    case .textQuery(let value): try Qdrant.TextQuery.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
