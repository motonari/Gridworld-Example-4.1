struct Environment {
    func nextActions(for state: State) -> [Action] {
        return Action.allCases
    }

    func takeStep(
        state: State,
        action: Action
    ) -> (Double, State) {
        var x = state.position % 4
        var y = state.position / 4

        switch action {
        case .up:
            y -= 1
        case .down:
            y += 1
        case .left:
            x -= 1
        case .right:
            x += 1
        }

        if x < 0 || 4 <= x {
            x = state.position % 4
        }
        if y < 0 || 4 <= y {
            y = state.position / 4
        }

        return (-1.0, State(position: y * 4 + x))
    }
}
