public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filter: Hashable, Sendable, JSON.Coded {
        public var should: Qdrant.Filter.Should?
        public var minShould: Qdrant.Filter.MinShould?
        public var must: Qdrant.Filter.Must?
        public var mustNot: Qdrant.Filter.MustNot?

        public init(should: Qdrant.Filter.Should? = nil, minShould: Qdrant.Filter.MinShould? = nil, must: Qdrant.Filter.Must? = nil, mustNot: Qdrant.Filter.MustNot? = nil) {
            self.should = should
            self.minShould = minShould
            self.must = must
            self.mustNot = mustNot
        }
    }
}

extension Qdrant.Filter {
    public enum Should: Hashable, Sendable, JSON.Coded {
        indirect case any(Qdrant.Condition)
        indirect case list([Qdrant.Condition])
        indirect case anyValue(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if true {
                        do throws(JSON.Error) { return .any(try Qdrant.Condition.coder.parse(json: json)) } catch {}
                    }
                    if json.isArray { return .list(try JSON.Array(Qdrant.Condition.coder).parse(json: json)) }
                    if true { return .anyValue(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .any(let value): try Qdrant.Condition.coder.json(value)
                    case .list(let value): try JSON.Array(Qdrant.Condition.coder).json(value)
                    case .anyValue(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.Filter {
    public enum MinShould: Hashable, Sendable, JSON.Coded {
        indirect case minShould(Qdrant.MinShould)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["conditions", "min_count"]) { return .minShould(try Qdrant.MinShould.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .minShould(let value): try Qdrant.MinShould.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.Filter {
    public enum Must: Hashable, Sendable, JSON.Coded {
        indirect case any(Qdrant.Condition)
        indirect case list([Qdrant.Condition])
        indirect case anyValue(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if true {
                        do throws(JSON.Error) { return .any(try Qdrant.Condition.coder.parse(json: json)) } catch {}
                    }
                    if json.isArray { return .list(try JSON.Array(Qdrant.Condition.coder).parse(json: json)) }
                    if true { return .anyValue(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .any(let value): try Qdrant.Condition.coder.json(value)
                    case .list(let value): try JSON.Array(Qdrant.Condition.coder).json(value)
                    case .anyValue(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.Filter {
    public enum MustNot: Hashable, Sendable, JSON.Coded {
        indirect case any(Qdrant.Condition)
        indirect case list([Qdrant.Condition])
        indirect case anyValue(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if true {
                        do throws(JSON.Error) { return .any(try Qdrant.Condition.coder.parse(json: json)) } catch {}
                    }
                    if json.isArray { return .list(try JSON.Array(Qdrant.Condition.coder).parse(json: json)) }
                    if true { return .anyValue(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .any(let value): try Qdrant.Condition.coder.json(value)
                    case .list(let value): try JSON.Array(Qdrant.Condition.coder).json(value)
                    case .anyValue(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
