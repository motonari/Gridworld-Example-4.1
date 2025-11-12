struct State: Hashable {
    let position: Int

    init(position: Int) {
        if position == 15 {
            self.position = 0
        } else {
            self.position = position
        }
    }

    var isTerminal: Bool {
        position == 0
    }
}
