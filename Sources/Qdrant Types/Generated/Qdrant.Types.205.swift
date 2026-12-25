public import JSON

extension Qdrant {
    public enum RangeInterface: Hashable, Sendable, JSON.Coded {
        indirect case range(Qdrant.Range)
        indirect case datetimeRange(Qdrant.DatetimeRange)
        case other(JSON)
    }
}

extension Qdrant.RangeInterface {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .range(try Qdrant.Range.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .datetimeRange(try Qdrant.DatetimeRange.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .range(let value): try Qdrant.Range.coder.json(value)
                case .datetimeRange(let value): try Qdrant.DatetimeRange.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
