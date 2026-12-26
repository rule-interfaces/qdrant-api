public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986

extension Qdrant {
    public enum ShardSnapshotLocation: Hashable, Sendable, JSON.Coded {
        indirect case uri(Coder::Coder.Text<IETF.RFC.`3986`.URI>)
        indirect case text(String)
        case other(JSON)
    }
}

extension Qdrant.ShardSnapshotLocation {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .uri(try Coder::Coder.Text<IETF.RFC.`3986`.URI>.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .uri(let value): try Coder::Coder.Text<IETF.RFC.`3986`.URI>.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
