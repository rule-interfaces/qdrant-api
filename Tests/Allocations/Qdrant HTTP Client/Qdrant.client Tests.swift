#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Qdrant
    import Qdrant_HTTP_Client
    import Testing

    extension Allocations {
        @Test
        func `Client with the token`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .init(202), headers: [], content: [])
            }
            let origin = IETF.RFC.`3986`.URI(unchecked: "https://qdrant.example")
            let key: Qdrant.APIKey = "secret"
            // The client is a value of closures and texts: the origin and each header build theirs once.
            Self.record("Qdrant.client(origin:key:over:)", expected: 8) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Qdrant.client(origin: origin, key: key, over: network))
                } catch {}
            }
        }
    }
#endif
