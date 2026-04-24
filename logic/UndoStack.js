.pragma library

var stack = []
var MAX_DEPTH = 100

function push(snapshot) {
    stack.push(snapshot)
    if (stack.length > MAX_DEPTH) stack.shift()
}

function pop() {
    if (stack.length === 0) return null
    return stack.pop()
}

function clear() {
    stack = []
}

function canUndo() {
    return stack.length > 0
}
