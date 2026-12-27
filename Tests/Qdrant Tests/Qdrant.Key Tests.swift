import Qdrant
import Testing

@Suite struct `Qdrant.Key Tests` {}

extension `Qdrant.Key Tests` {
    @Test
    func `a key made from a text is that text`() {
        let text = Swift.String("secret")
        let key = Qdrant.Key(text)

        #expect(key.rawValue == "secret")
        #expect(key.description == "secret")
    }
}
