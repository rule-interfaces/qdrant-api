import Qdrant
import Testing

@Suite struct `Qdrant.API Tests` {}

extension `Qdrant.API Tests` {
    @Test
    func `a call of the root is named and run through the public import`() async {
        let api = Qdrant.API(sending: { _ in HTTP.Router.Response(status: .serviceUnavailable) })
        let call: Qdrant.API.Call = .healthz(.get(.init()))

        await #expect(throws: Qdrant.Failure.refused(.serviceUnavailable, reason: nil)) { try await api(call) }
    }
}
