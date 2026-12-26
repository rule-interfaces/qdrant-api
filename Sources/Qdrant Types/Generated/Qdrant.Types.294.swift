public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShardGeneration: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var start: UInt64

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, start: UInt64) {
            self.id = id
            self.start = start
        }
    }
}
