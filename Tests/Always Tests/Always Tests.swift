import Always
import Always_Test_Support
import Testing

enum `Always Tests` {}

extension `Always Tests` {
    @Suite
    struct `Always preserves its stored value` {

        @Test
        func `Always stores its value`() {
            let holds = Always<Int>.Laws.preservation(42, ==)

            #expect(holds)
        }

        @Test
        func `Always stores a Void value`() {
            let holds = Always<Void>.Laws.preservation((), { _, _ in true })

            #expect(holds)
        }
    }

    @Suite
    struct `Always compares and hashes as its value` {

        @Test(arguments: [(1, 1), (1, 2), (-3, -3)])
        func `Always is equal when its values are equal`(lhs: Int, rhs: Int) {
            let holds = Always<Int>.Laws.equality(lhs, rhs)

            #expect(holds)
        }

        @Test(arguments: [("a", "a"), ("a", "b")])
        func `Equal Always values hash equally`(lhs: String, rhs: String) {
            let holds = Always<String>.Laws.hashing(lhs, rhs)

            #expect(holds)
        }
    }
}
