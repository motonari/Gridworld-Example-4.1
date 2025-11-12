// The Swift Programming Language
// https://docs.swift.org/swift-book

@main
struct Gridworld {
    static func main() {
        let env = Environment()
        var agent = Agent(environment: env)

        var delta = 0.0
        repeat {
            agent.dumpValues()
            print()
            delta = agent.update()
        } while delta > 0.01
    }
}
