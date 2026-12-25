public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Qdrant.API.Collections.Points.Search {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Matrix: Matrix.Interface, Sendable {
        public protocol Interface {
            var pairs: Qdrant.API.Collections.Points.Search.Matrix.Pairs { get }
            var offsets: Qdrant.API.Collections.Points.Search.Matrix.Offsets { get }
        }
    }
}

extension Qdrant.API.Collections.Points.Search.Matrix: HTTP.Interface {}
