
def scores =
        [
                A:1,    D:2,    B:3,    F:4,    K:5,    J:8,    Q:10,
                E:1,    G:2,    C:3,    H:4,            X:8,    Z:10,
                I:1,            M:3,    V:4,
                O:1,            P:3,    W:4,
                U:1,                    Y:4,
                L:1,
                N:1,
                R:1,
                S:1,
                T:1,
        ]

static def calculateScores(String word, Map values) {
    word.toUpperCase().collect { character ->
        values[character] ?: 0
    }.sum()
}
while (true) {
    print "Enter a Word (type 'Exit' to Exit Scrabble): "
    def userInput = System.in.newReader().readLine().toUpperCase()
    if (userInput.equalsIgnoreCase('exit')) {
        break
    }
    if (userInput) {
        userInput.each { letter ->
            def point = scores[letter] ?: 0
            println "${point} point${point > 1 ? 's' : ''} for ${letter}"
        }
    }
    if (userInput && userInput.trim()) {
        def score = calculateScores(userInput.trim(), scores)
        println "Total Score: ${score} \n"
    }
}