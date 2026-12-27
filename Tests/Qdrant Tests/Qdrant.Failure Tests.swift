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

extension `Qdrant.Failure Tests` {
    struct Offline: Swift.Error {}

    @Test
    func `a call that gets no answer is unreachable`() async {
        let api = Qdrant.API(sending: { _ in throw Offline() })

        await #expect(throws: Qdrant.Failure.unreachable) {
            _ = try await api.collections.get(collectionName: "x")
        }
    }

    @Test
    func `an answer that cannot be read is unreadable`() async {
        let api = Qdrant.API(sending: { _ in
            HTTP.Router.Response(status: .ok, headers: [], content: "not JSON".utf8.map(Byte.init(bitPattern:)))
        })

        await #expect(throws: Qdrant.Failure.unreadable) {
            _ = try await api.collections.get(collectionName: "x")
        }
    }

    @Test(arguments: ["Not found", nil] as [Swift.String?])
    func `a refusal is written as it is read`(reason: Swift.String?) throws {
        let failure = Qdrant.Failure.refused(.notFound, reason: reason)
        var response = HTTP.Router.Response(status: .ok)
        try Qdrant.Failure.refusal.serialize(failure, into: &response)

        #expect(try Qdrant.Failure.refusal.parse(&response) == failure)
    }

    @Test
    func `a failure without a refusal is not written`() {
        var response = HTTP.Router.Response(status: .ok)

        #expect(throws: HTTP.Router.Error.unprintable) {
            try Qdrant.Failure.refusal.serialize(.unreachable, into: &response)
        }
    }
}
