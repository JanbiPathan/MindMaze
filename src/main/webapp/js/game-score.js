function saveGameRecord({ game, level = 1, correctMatches = 0, flips = 0, score = 0 }) {
    const body = new URLSearchParams({
        game: String(game),
        level: String(level),
        correctMatches: String(correctMatches),
        flips: String(flips),
        score: String(score)
    });

    fetch('saveScore', {
        method: 'POST',
        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
        body: body.toString()
    }).catch(() => {});
}
