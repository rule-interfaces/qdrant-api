import Byte
import HTTP
import HTTP_Router
import Qdrant
import Qdrant_Test_Support
import Testing

@Suite struct `Qdrant.Failure Tests` {}

extension `Qdrant.Failure Tests` {
    @Test
    func `a refusal carries the words of Qdrant's error`() async {
        let api = Qdrant.API(sending: { _ in
            HTTP.Router.Response(status: .notFound, headers: [], content: #"{"status":{"error":"Not found: Collection `x` doesn't exist!"},"time":0.001}"#.utf8.map(Byte.init(bitPattern:)))
        })

        await #expect(throws: Qdrant.Failure.refused(.notFound, reason: "Not found: Collection `x` doesn't exist!")) {
            _ = try await api.collections.get(collectionName: "x")
        }
    }

    @Test
    func `a call is printed and read back by the router`() throws {
        #expect(try Qdrant.API.Laws.reads(.healthz(.get(.init()))))
        #expect(try Qdrant.API.Laws.reads(.collections(.get(.init()))))
    }
}
