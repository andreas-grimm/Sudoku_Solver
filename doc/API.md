# Sudoku Solver - API Reference

## Overview

This document provides complete API reference for Sudoku Solver's public and internal interfaces.

---

## Data Structures

### ValidationError

Complete error information from validation process.

```swift
struct ValidationError {
    enum ErrorCode: Int {
        case valid = 0
        case duplicateInRow = 1
        case duplicateInColumn = 2
        case duplicateInBlock = 3
    }
    
    let errorCode: ErrorCode
    let violatingCells: [(row: Int, col: Int)]
}
```

#### Properties

**errorCode: ErrorCode**
- Enum indicating type of error
- `valid`: No violations found
- `duplicateInRow`: Duplicate number in row
- `duplicateInColumn`: Duplicate number in column
- `duplicateInBlock`: Duplicate number in 3×3 block

**violatingCells: [(row: Int, col: Int)]**
- Array of cell coordinates with violations
- Empty array if `errorCode` is `valid`
- Coordinates are 0-indexed (0-8)
- Format: `(row: 0, col: 5)` means row 1, column 6

#### Example

```swift
let result = SudokuValidator.validate(grid: myGrid)

if result.errorCode == .valid {
    print("Grid is valid!")
} else {
    print("Error: \(result.errorCode)")
    for cell in result.violatingCells {
        print("  Violating cell: [\(cell.row), \(cell.col)]")
    }
}
```

---

## SudokuValidator

Grid validation and rule checking.

### Class Type

```swift
struct SudokuValidator
```

### Methods

#### validate(grid:) -> ValidationError

Validates entire grid against Sudoku rules.

**Signature:**
```swift
static func validate(grid: [[String]]) -> ValidationError
```

**Parameters:**
- `grid`: 9×9 array where each element is String ("1"-"9" or "")

**Returns:**
- `ValidationError` containing error code and violating cells

**Behavior:**
1. Checks all rows for duplicates
2. Checks all columns for duplicates
3. Checks all 3×3 blocks for duplicates
4. Returns immediately on first error type

**Time Complexity:** O(81) = O(1)
**Space Complexity:** O(9)

**Example:**
```swift
let grid: [[String]] = [
    ["5", "3", "", "", "7", "", "", "", ""],
    // ... remaining rows
]

let validation = SudokuValidator.validate(grid: grid)

switch validation.errorCode {
case .valid:
    print("✓ Grid is valid")
case .duplicateInRow:
    print("✗ Duplicate in row")
case .duplicateInColumn:
    print("✗ Duplicate in column")
case .duplicateInBlock:
    print("✗ Duplicate in 3×3 block")
}
```

#### extractNumbers(from:) -> [Int?]

Converts String values to optional Integers.

**Signature:**
```swift
private static func extractNumbers(from values: [String]) -> [Int?]
```

**Parameters:**
- `values`: Array of String values ("1"-"9" or "")

**Returns:**
- Array of `Int?` where empty strings become `nil`

**Example:**
```swift
let row = ["5", "3", "", "", "7", "", "", "", ""]
let numbers = extractNumbers(from: row)
// Result: [5, 3, nil, nil, 7, nil, nil, nil, nil]
```

#### hasDuplicates(_:) -> Bool

Checks if array contains duplicate non-nil values.

**Signature:**
```swift
private static func hasDuplicates(_ numbers: [Int?]) -> Bool
```

**Parameters:**
- `numbers`: Array of `Int?` values

**Returns:**
- `true` if duplicates found, `false` otherwise
- `nil` values ignored

**Example:**
```swift
let withDups = [1, 2, 3, 1]
let noDups = [1, 2, 3, 4]
let withNils = [1, nil, 2, nil, 3]

hasDuplicates(withDups)    // true
hasDuplicates(noDups)      // false
hasDuplicates(withNils)    // false
```

#### isDuplicate(_:in:at:) -> Bool

Checks if specific value is duplicated in array.

**Signature:**
```swift
private static func isDuplicate(_ number: Int?, in numbers: [Int?], at index: Int) -> Bool
```

**Parameters:**
- `number`: Value to check (Int or nil)
- `numbers`: Array to search
- `index`: Current position (not used for logic)

**Returns:**
- `true` if value appears more than once
- `false` if value appears once or is `nil`

**Example:**
```swift
let numbers: [Int?] = [1, 2, 3, 1, nil]

isDuplicate(1, in: numbers, at: 0)    // true
isDuplicate(2, in: numbers, at: 1)    // false
isDuplicate(nil, in: numbers, at: 4)  // false
```

---

## ContentView

Main user interface and puzzle solving logic.

### Class Type

```swift
struct ContentView: View
```

### State Variables

```swift
@State private var grid: [[String]]
@State private var frozenCells: Set<String>
@State private var violatingCells: Set<String>
@State private var isPlaying: Bool
@State private var isSolving: Bool
@State private var validationError: String
```

**grid: [[String]]**
- 9×9 array representing puzzle
- Each cell contains "1"-"9" or "" (empty)
- Index: [row][col] where 0 ≤ row,col ≤ 8

**frozenCells: Set<String>**
- Set of frozen cell coordinates
- Format: "row,col" (e.g., "4,7")
- Populated when solving begins
- Non-editable cells

**violatingCells: Set<String>**
- Set of cells with rule violations
- Format: "row,col"
- Shown with red highlighting
- Populated during validation

**isPlaying: Bool**
- Flag indicating play mode active
- Currently not used (legacy)

**isSolving: Bool**
- Flag indicating solving in progress
- Prevents UI interaction during solving

**validationError: String**
- Error message for user display
- Empty if no error
- Shown in red above grid

### Methods

#### cleanBoard()

Clear entire board and reset all state.

**Signature:**
```swift
private func cleanBoard()
```

**Effects:**
- Clears all grid cells
- Removes frozen cells
- Removes violation marks
- Clears error messages
- Resets solving flag

**Example:**
```swift
// User clicked Clean button
cleanBoard()
// Board now empty and ready for new puzzle
```

#### solvePuzzle()

Validate and solve current puzzle.

**Signature:**
```swift
private func solvePuzzle()
```

**Process:**
1. Clear violations and errors
2. Validate grid using SudokuValidator
3. If invalid:
   - Mark violating cells
   - Display error message
   - Return (do not solve)
4. If valid:
   - Freeze all filled cells
   - Start background solving
   - Update grid when complete

**Example:**
```swift
// User clicked Solve button
solvePuzzle()

// If valid: Grid fills with solution
// If invalid: Red cells show errors
```

#### solveBacktrack(_ grid: inout [[String]]) -> Bool

Recursive backtracking solver.

**Signature:**
```swift
private func solveBacktrack(_ grid: inout [[String]]) -> Bool
```

**Parameters:**
- `grid`: Mutable reference to 9×9 grid

**Returns:**
- `true` if puzzle solved successfully
- `false` if no solution exists

**Algorithm:**
1. Find first empty cell
2. Try values 1-9:
   - Place value
   - Check validity
   - Recursively solve remaining
   - Backtrack if needed
3. Return true if complete, false if stuck

**Time Complexity:** O(9^empty_cells)
**Space Complexity:** O(empty_cells)

**Example:**
```swift
var puzzle = grid
if solveBacktrack(&puzzle) {
    // Solution found in puzzle
    grid = puzzle
} else {
    // No solution exists
}
```

#### isValidPlacement(_ grid: [[String]], row: Int, col: Int) -> Bool

Check if current cell value is valid.

**Signature:**
```swift
private func isValidPlacement(_ grid: [[String]], row: Int, col: Int) -> Bool
```

**Parameters:**
- `grid`: Current grid state
- `row`: Cell row (0-8)
- `col`: Cell column (0-8)

**Returns:**
- `true` if value doesn't violate rules
- `false` if duplicate exists

**Checks:**
1. Row constraint: No duplicate in row
2. Column constraint: No duplicate in column
3. Block constraint: No duplicate in 3×3 block

**Time Complexity:** O(27) = O(1)

**Example:**
```swift
grid[5][3] = "7"
if isValidPlacement(grid, row: 5, col: 3) {
    // Value 7 is valid at position [5,3]
} else {
    // Duplicate 7 exists in row, column, or block
}
```

#### getErrorMessage(_ errorCode: ValidationError.ErrorCode) -> String

Convert error code to user-friendly message.

**Signature:**
```swift
private func getErrorMessage(_ errorCode: ValidationError.ErrorCode) -> String
```

**Parameters:**
- `errorCode`: ValidationError.ErrorCode enum value

**Returns:**
- Human-readable error message

**Mappings:**
- `.valid` → "No errors"
- `.duplicateInRow` → "Duplicate numbers in row"
- `.duplicateInColumn` → "Duplicate numbers in column"
- `.duplicateInBlock` → "Duplicate numbers in 3×3 block"

**Example:**
```swift
let error = ValidationError.ErrorCode.duplicateInRow
let message = getErrorMessage(error)
// Result: "Duplicate numbers in row"
```

#### playPuzzle()

Activate play mode.

**Signature:**
```swift
private func playPuzzle()
```

**Effects:**
- Sets `isPlaying = true`
- Currently not used (legacy feature)

**Status:** Deprecated

#### stopPlaying()

Exit play mode and terminate application.

**Signature:**
```swift
private func stopPlaying()
```

**Effects:**
- Calls NSApplication.shared.terminate(nil)
- Exits application immediately

---

## SudokuBlock

3×3 block container for cells.

### Class Type

```swift
struct SudokuBlock: View
```

### Properties

```swift
@Binding var grid: [[String]]
@Binding var frozenCells: Set<String>
@Binding var violatingCells: Set<String>
let blockRow: Int
let blockCol: Int
let isSolving: Bool
```

**grid: Binding<[[String]]>**
- Mutable reference to main grid
- Updates reflected in parent

**frozenCells: Binding<Set<String>>**
- Mutable reference to frozen cells
- Used to mark cells non-editable

**violatingCells: Binding<Set<String>>**
- Mutable reference to violation marks
- Used to highlight cells red

**blockRow: Int**
- Block row index (0-2)
- 0 = top, 1 = middle, 2 = bottom

**blockCol: Int**
- Block column index (0-2)
- 0 = left, 1 = center, 2 = right

**isSolving: Bool**
- Flag indicating solving in progress
- Passed to cells (currently unused)

### Rendering

Each block contains 9 cells in 3×3 layout with:
- Thick black borders
- Gray cell borders
- Input fields
- State indicators

---

## SudokuCell

Individual puzzle cell input.

### Class Type

```swift
struct SudokuCell: View
```

### Properties

```swift
@Binding var value: String
let isFrozen: Bool
let isViolating: Bool
```

**value: Binding<String>**
- Mutable reference to cell value
- "1"-"9" or "" (empty)
- Updates reflected in grid

**isFrozen: Bool**
- `true`: Cell non-editable, grayed out
- `false`: Cell editable, normal display

**isViolating: Bool**
- `true`: Cell red-tinted (violation)
- `false`: Cell normal background

### Rendering

Single cell with:
- 40×40 point size
- Center-aligned text
- Semibold 18pt font
- Input field
- State-dependent styling
- Single digit filtering

### Input Handling

- Accepts: 1-9 only
- Max length: 1 digit
- Delimiter filtering
- Real-time validation

---

## SudokuApp

Application entry point and menu setup.

### Class Type

```swift
@main
struct SudokuApp: App
```

### Methods

#### showAboutDialog()

Display "About" information dialog.

**Signature:**
```swift
private func showAboutDialog()
```

**Dialog Contents:**
- Title: "Sudoku Solver"
- Message: "© 2026 Sudoku Solutions\nVersion 1.0"
- Button: "OK"

**Behavior:**
- Blocks interaction with main window
- User must click OK to close
- Created using NSAlert

**Example:**
```swift
// User clicked Help → About
showAboutDialog()
// Alert dialog appears
```

### Commands

**File Menu**
```swift
CommandMenu("File") {
    Button("Quit") {
        NSApplication.shared.terminate(nil)
    }
    .keyboardShortcut("q", modifiers: .command)
}
```

**Help Menu**
```swift
CommandMenu("Help") {
    Button("About") {
        showAboutDialog()
    }
}
```

---

## Type Definitions

### Grid Format

```swift
typealias Sudoku2D = [[String]]  // 9×9 grid
typealias CellCoord = (row: Int, col: Int)  // Cell position
typealias CellKey = String  // "row,col" format
```

### Constants

```swift
let GRID_SIZE = 9
let BLOCK_SIZE = 3
let MIN_VALUE = 1
let MAX_VALUE = 9
```

---

## Error Codes

### ValidationError.ErrorCode

**Enum Members:**

| Code | Value | Meaning |
|------|-------|---------|
| valid | 0 | No violations |
| duplicateInRow | 1 | Row contains duplicate |
| duplicateInColumn | 2 | Column contains duplicate |
| duplicateInBlock | 3 | Block contains duplicate |

---

## Threading and Concurrency

### Solving Execution

```swift
DispatchQueue.global().async {
    // Background thread
    var solverGrid = self.grid
    
    if self.solveBacktrack(&solverGrid) {
        DispatchQueue.main.async {
            // Main thread (UI update)
            self.grid = solverGrid
            self.isSolving = false
        }
    }
}
```

**Main Thread:**
- All UI updates
- State changes
- Event handling

**Background Thread:**
- Solving algorithm
- Grid computation
- No UI access

---

## Performance Guidelines

### Optimization Tips

1. **Grid Validation**
   - O(1) operation - safe to call frequently
   - Results can be cached

2. **Cell Checking**
   - O(1) operation - call for each placement
   - No need for optimization

3. **Solving**
   - Run on background thread
   - Can take 1-5 seconds
   - Check `isSolving` flag

### Batch Operations

Avoid frequent individual cell updates:
```swift
// Bad: Multiple state updates
for i in 0..<9 {
    grid[i][0] = String(i+1)
}

// Better: Update once
var newGrid = grid
for i in 0..<9 {
    newGrid[i][0] = String(i+1)
}
grid = newGrid
```

---

## Extension Points

### Future API Expansion

Potential additions for extensibility:

```swift
// Puzzle generation
static func generate(difficulty: Difficulty) -> [[String]]

// Hint system
func getHint(for grid: [[String]]) -> CellCoord?

// Statistics
struct PuzzleStats {
    let solveTime: TimeInterval
    let cellsFilled: Int
    let difficulty: Difficulty
}

// Undo/Redo
func undo()
func redo()
```

---

## Deprecations

### Legacy Features

**isPlaying Flag**
- No longer used
- May be removed in future versions
- Currently harmless

**playPuzzle() Function**
- No longer used
- May be removed in future versions

---

## Examples

### Complete Solving Example

```swift
// Create empty grid
var grid = Array(repeating: Array(repeating: "", count: 9), count: 9)

// Set initial values
grid[0][0] = "5"
grid[0][1] = "3"
grid[1][0] = "6"
// ... set more values

// Validate
let validation = SudokuValidator.validate(grid: grid)
if validation.errorCode == .valid {
    print("Valid puzzle")
    
    // Solve
    var solverGrid = grid
    if solveBacktrack(&solverGrid) {
        grid = solverGrid
        print("✓ Puzzle solved!")
    } else {
        print("✗ No solution exists")
    }
} else {
    print("✗ Invalid puzzle: \(validation.errorCode)")
    for cell in validation.violatingCells {
        print("  Problem at [\(cell.row), \(cell.col)]")
    }
}
```

---

## Version Information

**Current Version:** 1.0
**API Stability:** Stable
**Last Updated:** June 22, 2026

---

*Complete API documentation for Sudoku Solver v1.0*
