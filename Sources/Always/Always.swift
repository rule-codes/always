@frozen
public struct Always<Value> {

    public let value: Value

    @inlinable
    public init(_ value: Value) {
        self.value = value
    }
}

extension Always: Swift::Sendable where Value: Swift::Sendable {}

extension Always: Swift::Equatable where Value: Swift::Equatable {}

extension Always: Swift::Hashable where Value: Swift::Hashable {}
