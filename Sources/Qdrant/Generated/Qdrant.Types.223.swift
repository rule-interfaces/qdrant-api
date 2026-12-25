public import JSON

extension Qdrant {
    public enum Expression: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        indirect case any(Qdrant.Condition)
        indirect case geoDistance(Qdrant.GeoDistance)
        indirect case datetimeExpression(Qdrant.DatetimeExpression)
        indirect case datetimeKeyExpression(Qdrant.DatetimeKeyExpression)
        indirect case multExpression(Qdrant.MultExpression)
        indirect case sumExpression(Qdrant.SumExpression)
        indirect case maxExpression(Qdrant.MaxExpression)
        indirect case minExpression(Qdrant.MinExpression)
        indirect case negExpression(Qdrant.NegExpression)
        indirect case absExpression(Qdrant.AbsExpression)
        indirect case divExpression(Qdrant.DivExpression)
        indirect case sqrtExpression(Qdrant.SqrtExpression)
        indirect case powExpression(Qdrant.PowExpression)
        indirect case expExpression(Qdrant.ExpExpression)
        indirect case log10Expression(Qdrant.Log10Expression)
        indirect case lnExpression(Qdrant.LnExpression)
        indirect case acoshExpression(Qdrant.AcoshExpression)
        indirect case linDecayExpression(Qdrant.LinDecayExpression)
        indirect case expDecayExpression(Qdrant.ExpDecayExpression)
        indirect case gaussDecayExpression(Qdrant.GaussDecayExpression)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["geo_distance"]) { return .geoDistance(try Qdrant.GeoDistance.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["datetime"]) { return .datetimeExpression(try Qdrant.DatetimeExpression.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["datetime_key"]) { return .datetimeKeyExpression(try Qdrant.DatetimeKeyExpression.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["mult"]) { return .multExpression(try Qdrant.MultExpression.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["sum"]) { return .sumExpression(try Qdrant.SumExpression.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["max"]) { return .maxExpression(try Qdrant.MaxExpression.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["min"]) { return .minExpression(try Qdrant.MinExpression.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["neg"]) { return .negExpression(try Qdrant.NegExpression.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["abs"]) { return .absExpression(try Qdrant.AbsExpression.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["div"]) { return .divExpression(try Qdrant.DivExpression.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["sqrt"]) { return .sqrtExpression(try Qdrant.SqrtExpression.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["pow"]) { return .powExpression(try Qdrant.PowExpression.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["exp"]) { return .expExpression(try Qdrant.ExpExpression.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["log10"]) { return .log10Expression(try Qdrant.Log10Expression.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["ln"]) { return .lnExpression(try Qdrant.LnExpression.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["acosh"]) { return .acoshExpression(try Qdrant.AcoshExpression.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["lin_decay"]) { return .linDecayExpression(try Qdrant.LinDecayExpression.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["exp_decay"]) { return .expDecayExpression(try Qdrant.ExpDecayExpression.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["gauss_decay"]) { return .gaussDecayExpression(try Qdrant.GaussDecayExpression.coder.parse(json: json)) }
                    if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if true { return .any(try Qdrant.Condition.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .number(let value): try Double.coder.json(value)
                    case .text(let value): try String.coder.json(value)
                    case .any(let value): try Qdrant.Condition.coder.json(value)
                    case .geoDistance(let value): try Qdrant.GeoDistance.coder.json(value)
                    case .datetimeExpression(let value): try Qdrant.DatetimeExpression.coder.json(value)
                    case .datetimeKeyExpression(let value): try Qdrant.DatetimeKeyExpression.coder.json(value)
                    case .multExpression(let value): try Qdrant.MultExpression.coder.json(value)
                    case .sumExpression(let value): try Qdrant.SumExpression.coder.json(value)
                    case .maxExpression(let value): try Qdrant.MaxExpression.coder.json(value)
                    case .minExpression(let value): try Qdrant.MinExpression.coder.json(value)
                    case .negExpression(let value): try Qdrant.NegExpression.coder.json(value)
                    case .absExpression(let value): try Qdrant.AbsExpression.coder.json(value)
                    case .divExpression(let value): try Qdrant.DivExpression.coder.json(value)
                    case .sqrtExpression(let value): try Qdrant.SqrtExpression.coder.json(value)
                    case .powExpression(let value): try Qdrant.PowExpression.coder.json(value)
                    case .expExpression(let value): try Qdrant.ExpExpression.coder.json(value)
                    case .log10Expression(let value): try Qdrant.Log10Expression.coder.json(value)
                    case .lnExpression(let value): try Qdrant.LnExpression.coder.json(value)
                    case .acoshExpression(let value): try Qdrant.AcoshExpression.coder.json(value)
                    case .linDecayExpression(let value): try Qdrant.LinDecayExpression.coder.json(value)
                    case .expDecayExpression(let value): try Qdrant.ExpDecayExpression.coder.json(value)
                    case .gaussDecayExpression(let value): try Qdrant.GaussDecayExpression.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
