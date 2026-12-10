public import Always

extension Always {

    @frozen
    public enum Laws {}
}

extension Always.Laws {

    @inlinable
    public static func preservation(_ value: Value, _ equal: (Value, Value) -> Bool) -> Bool {
        equal(Always(value).value, value)
    }
}

extension Always.Laws where Value: Equatable {

    @inlinable
    public static func equality(_ lhs: Value, _ rhs: Value) -> Bool {
        (Always(lhs) == Always(rhs)) == (lhs == rhs)
    }
}

extension Always.Laws where Value: Hashable {

    @inlinable
    public static func hashing(_ lhs: Value, _ rhs: Value) -> Bool {
        lhs != rhs || Always(lhs).hashValue == Always(rhs).hashValue
    }
}
