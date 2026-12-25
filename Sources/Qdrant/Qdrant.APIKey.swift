public import IETF_RFC_9110

extension Qdrant {
    @frozen public struct APIKey: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension Qdrant.APIKey: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}

extension Qdrant.APIKey: LosslessStringConvertible {
    public init(_ description: String) {
        self.init(rawValue: description)
    }

    public var description: String { rawValue }
}

extension Qdrant.APIKey {
    public static var field: IETF.RFC.`9110`.Field.Name { .init(unchecked: "api-key") }
}
