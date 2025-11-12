import Foundation

struct Agent {
    let environment: Environment
    var estimatedValues = [State: Double]()

    mutating func update() -> Double {
        var delta = 0.0

        for position in 1..<15 {
            let state = State(position: position)
            let currentValue = value(of: state)

            var newValue = 0.0
            let nextActions = environment.nextActions(for: state)
            for action in nextActions {
                let (reward, newState) = environment.takeStep(state: state, action: action)
                newValue += reward + value(of: newState)
            }
            newValue /= Double(nextActions.count)

            estimatedValues[state] = newValue
            delta = max(delta, abs(currentValue - newValue))
        }

        return delta
    }

    func value(of state: State) -> Double {
        estimatedValues[state] ?? 0.0
    }

    func dumpValues() {
        for y in 0..<4 {
            var row = ""
            for x in 0..<4 {
                let state = State(position: y * 4 + x)
                row.append(String(format: "% 4.0f", value(of: state)))
            }
            print(row)
        }
    }
}
