public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339

extension Qdrant {
    public enum StartFrom: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case number(Double)
        indirect case text(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        case other(JSON)
    }
}

extension Qdrant.StartFrom {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
