.pragma library

// ── State ──────────────────────────────────────────────────────────────────
// card: { suit: "C"|"D"|"H"|"S", rank: 1..13, faceUp: bool }
// All arrays: index 0 = bottom, last = top

var state = {
    stock: [],
    waste: [],
    foundations: [[], [], [], []],   // order: C, D, H, S
    tableau: [[], [], [], [], [], [], []],
    score: 0,
    elapsedSeconds: 0,
    gameWon: false
}

// Suit index: C=0, D=1, H=2, S=3
var SUIT_INDEX = { "C": 0, "D": 1, "H": 2, "S": 3 }
var SUIT_COLOR = { "C": "black", "D": "red", "H": "red", "S": "black" }

var drawCount = 1   // 1 or 3 — set before newGame()

// ── PRNG (mulberry32) ──────────────────────────────────────────────────────
function mulberry32(seed) {
    return function() {
        seed |= 0; seed = seed + 0x6D2B79F5 | 0
        var t = Math.imul(seed ^ seed >>> 15, 1 | seed)
        t = t + Math.imul(t ^ t >>> 7, 61 | t) ^ t
        return ((t ^ t >>> 14) >>> 0) / 4294967296
    }
}

// ── New Game ───────────────────────────────────────────────────────────────
function newGame(seed) {
    if (seed === undefined) seed = Date.now() & 0xFFFFFFFF

    var deck = []
    var suits = ["C", "D", "H", "S"]
    for (var si = 0; si < 4; si++) {
        for (var r = 1; r <= 13; r++) {
            deck.push({ suit: suits[si], rank: r, faceUp: false })
        }
    }

    var rng = mulberry32(seed)
    for (var i = deck.length - 1; i > 0; i--) {
        var j = Math.floor(rng() * (i + 1))
        var tmp = deck[i]; deck[i] = deck[j]; deck[j] = tmp
    }

    state.stock = []
    state.waste = []
    state.foundations = [[], [], [], []]
    state.tableau = [[], [], [], [], [], [], []]
    state.score = 0
    state.elapsedSeconds = 0
    state.gameWon = false

    // Deal Klondike: col i gets i+1 cards, top face-up
    var idx = 0
    for (var col = 0; col < 7; col++) {
        for (var row = 0; row <= col; row++) {
            var card = copyCard(deck[idx++])
            card.faceUp = (row === col)
            state.tableau[col].push(card)
        }
    }
    // Remaining cards → stock (face-down)
    while (idx < deck.length) {
        state.stock.push(copyCard(deck[idx++]))
    }
}

// ── Stock / Waste ──────────────────────────────────────────────────────────
function clickStock() {
    if (state.stock.length > 0) {
        var count = Math.min(drawCount, state.stock.length)
        for (var i = 0; i < count; i++) {
            var card = state.stock.pop()
            card.faceUp = true
            state.waste.push(card)
        }
        return { ok: true, cardFlipped: false }
    } else {
        // Recycle waste → stock
        if (state.waste.length === 0) return { ok: false }
        while (state.waste.length > 0) {
            var c = state.waste.pop()
            c.faceUp = false
            state.stock.push(c)
        }
        state.score = Math.max(0, state.score - 100)
        return { ok: true, recycled: true, scoreChange: -100, cardFlipped: false }
    }
}

// ── Validation ─────────────────────────────────────────────────────────────
function canDropOnFoundation(card, foundIdx) {
    var pile = state.foundations[foundIdx]
    if (SUIT_INDEX[card.suit] !== foundIdx) return false
    if (pile.length === 0) return card.rank === 1
    return card.rank === pile[pile.length - 1].rank + 1
}

function canDropOnTableau(cards, colIdx) {
    if (cards.length === 0) return false
    var bottom = cards[0]
    var pile = state.tableau[colIdx]
    if (pile.length === 0) return bottom.rank === 13  // only King on empty
    var top = pile[pile.length - 1]
    if (!top.faceUp) return false
    return SUIT_COLOR[bottom.suit] !== SUIT_COLOR[top.suit] && bottom.rank === top.rank - 1
}

// ── Move helpers ───────────────────────────────────────────────────────────
function addScore(delta) {
    state.score = Math.max(0, state.score + delta)
}

function flipTop(colIdx) {
    var pile = state.tableau[colIdx]
    if (pile.length > 0 && !pile[pile.length - 1].faceUp) {
        pile[pile.length - 1].faceUp = true
        addScore(5)
        return true
    }
    return false
}

// ── Moves ──────────────────────────────────────────────────────────────────
function moveWasteToTableau(colIdx) {
    if (state.waste.length === 0) return { ok: false }
    var card = state.waste[state.waste.length - 1]
    if (!canDropOnTableau([card], colIdx)) return { ok: false }
    state.waste.pop()
    state.tableau[colIdx].push(card)
    addScore(5)
    return { ok: true, scoreChange: 5, cardFlipped: false }
}

function moveWasteToFoundation(foundIdx) {
    if (state.waste.length === 0) return { ok: false }
    var card = state.waste[state.waste.length - 1]
    if (foundIdx === -1) {
        // Auto-detect correct foundation
        foundIdx = SUIT_INDEX[card.suit]
    }
    if (!canDropOnFoundation(card, foundIdx)) return { ok: false }
    state.waste.pop()
    state.foundations[foundIdx].push(card)
    addScore(10)
    return { ok: true, scoreChange: 10, foundIdx: foundIdx, cardFlipped: false }
}

function moveTableauToFoundation(colIdx, foundIdx) {
    var pile = state.tableau[colIdx]
    if (pile.length === 0) return { ok: false }
    var card = pile[pile.length - 1]
    if (!card.faceUp) return { ok: false }
    if (foundIdx === -1) foundIdx = SUIT_INDEX[card.suit]
    if (!canDropOnFoundation(card, foundIdx)) return { ok: false }
    pile.pop()
    state.foundations[foundIdx].push(card)
    addScore(10)
    var flipped = flipTop(colIdx)
    return { ok: true, scoreChange: 10, cardFlipped: flipped, foundIdx: foundIdx }
}

function moveFoundationToTableau(foundIdx, colIdx) {
    var fPile = state.foundations[foundIdx]
    if (fPile.length === 0) return { ok: false }
    var card = fPile[fPile.length - 1]
    if (!canDropOnTableau([card], colIdx)) return { ok: false }
    fPile.pop()
    state.tableau[colIdx].push(card)
    addScore(-15)
    return { ok: true, scoreChange: -15, cardFlipped: false }
}

function moveTableauToTableau(fromCol, cardIdx, toCol) {
    var pile = state.tableau[fromCol]
    if (cardIdx < 0 || cardIdx >= pile.length) return { ok: false }
    var cards = pile.slice(cardIdx)
    if (!cards[0].faceUp) return { ok: false }
    if (!canDropOnTableau(cards, toCol)) return { ok: false }
    state.tableau[fromCol] = pile.slice(0, cardIdx)
    for (var i = 0; i < cards.length; i++) {
        state.tableau[toCol].push(cards[i])
    }
    var flipped = flipTop(fromCol)
    return { ok: true, scoreChange: flipped ? 5 : 0, cardFlipped: flipped }
}

// ── Auto-complete ──────────────────────────────────────────────────────────
function allFaceUp() {
    for (var c = 0; c < 7; c++) {
        var p = state.tableau[c]
        for (var i = 0; i < p.length; i++) {
            if (!p[i].faceUp) return false
        }
    }
    return state.stock.length === 0 && state.waste.length === 0
}

function autoCompleteStep() {
    // Try to move any waste or tableau top card to a foundation
    if (state.waste.length > 0) {
        var wc = state.waste[state.waste.length - 1]
        var fi = SUIT_INDEX[wc.suit]
        if (canDropOnFoundation(wc, fi)) {
            var r = moveWasteToFoundation(fi)
            if (r.ok) return true
        }
    }
    for (var c = 0; c < 7; c++) {
        var pile = state.tableau[c]
        if (pile.length === 0) continue
        var top = pile[pile.length - 1]
        if (!top.faceUp) continue
        var fi2 = SUIT_INDEX[top.suit]
        if (canDropOnFoundation(top, fi2)) {
            var res = moveTableauToFoundation(c, fi2)
            if (res.ok) return true
        }
    }
    return false
}

function autoComplete() {
    // Returns array of snapshots after each auto-move
    var snapshots = []
    var maxSteps = 52
    while (maxSteps-- > 0) {
        if (!autoCompleteStep()) break
        snapshots.push(getSnapshot())
        if (checkWin()) break
    }
    return snapshots
}

// ── Win check ──────────────────────────────────────────────────────────────
function checkWin() {
    for (var i = 0; i < 4; i++) {
        if (state.foundations[i].length !== 13) return false
    }
    return true
}

// ── Snapshot (undo support) ────────────────────────────────────────────────
function copyCard(c) {
    return { suit: c.suit, rank: c.rank, faceUp: c.faceUp }
}

function copyPile(p) {
    return p.map(function(c) { return copyCard(c) })
}

function getSnapshot() {
    return {
        stock: copyPile(state.stock),
        waste: copyPile(state.waste),
        foundations: state.foundations.map(function(p) { return copyPile(p) }),
        tableau: state.tableau.map(function(p) { return copyPile(p) }),
        score: state.score,
        elapsedSeconds: state.elapsedSeconds,
        gameWon: state.gameWon
    }
}

function applySnapshot(snap) {
    state.stock = copyPile(snap.stock)
    state.waste = copyPile(snap.waste)
    state.foundations = snap.foundations.map(function(p) { return copyPile(p) })
    state.tableau = snap.tableau.map(function(p) { return copyPile(p) })
    state.score = snap.score
    state.elapsedSeconds = snap.elapsedSeconds
    state.gameWon = snap.gameWon
}

// ── Time penalty ───────────────────────────────────────────────────────────
function tickSecond() {
    state.elapsedSeconds++
    if (state.elapsedSeconds > 30 && state.elapsedSeconds % 10 === 0) {
        addScore(-2)
    }
}
