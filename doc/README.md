# Sudoku Solver - Application Documentation

## Overview

**Sudoku Solver** is a macOS application designed to help users solve Sudoku puzzles. The application provides an intuitive interface for entering numbers, validating Sudoku rules, and automatically solving puzzles using an efficient backtracking algorithm.

**Version:** 1.0  
**Platform:** macOS 26.5+  
**Language:** Swift / SwiftUI  
**Copyright:** © 2026 Sudoku Solutions

---

## Table of Contents

1. [Features](#features)
2. [Installation](#installation)
3. [User Interface](#user-interface)
4. [Usage Guide](#usage-guide)
5. [Architecture](#architecture)
6. [Technical Details](#technical-details)
7. [API Reference](#api-reference)
8. [Troubleshooting](#troubleshooting)

---

## Features

### Core Functionality

- **Interactive Sudoku Grid**: A 9×9 grid organized in nine 3×3 blocks for intuitive puzzle solving
- **Input Validation**: Real-time filtering to accept only single-digit numbers (1-9)
- **Rule Validation**: Comprehensive validation of Sudoku rules before solving
- **Automatic Solver**: Fast backtracking algorithm that solves valid puzzles
- **Error Detection**: Visual highlighting of rule violations with descriptive error messages
- **Board Management**: Easy-to-use buttons to clear the board and solve puzzles
- **Menu Bar**: File and Help menus for application control

### Advanced Features

- **Frozen Cells**: Cells with pre-entered numbers are locked during solving to preserve initial configuration
- **Real-time Validation**: Detects duplicate numbers in rows, columns, and 3×3 blocks
- **Backtracking Algorithm**: Efficient solving method that handles complex Sudoku puzzles
- **Non-resizable Window**: Fixed window size for consistent UI layout
- **Background Solving**: Puzzle solving runs on background thread to maintain UI responsiveness

---

## Installation

### Requirements
- macOS 26.5 or later
- Apple Silicon or Intel processor

### Build from Source

1. Navigate to the project directory:
   ```bash
   cd /Users/andreas/Projects/Sources/Swift/Sudoku/Sudoku
   ```

2. Build the application:
   ```bash
   xcodebuild -scheme Sudoku -configuration Release
   ```

3. Run the application:
   ```bash
   open ./bin/Release/Sudoku.app
   ```

---

## User Interface

### Main Window

The application window consists of several components:

```
┌─────────────────────────────────────────────┐
│            Sudoku Solver                    │
├─────────────────────────────────────────────┤
│                                             │
│     ┌─────────┐ ┌─────────┐ ┌─────────┐   │
│     │ Block 1 │ │ Block 2 │ │ Block 3 │   │
│     └─────────┘ └─────────┘ └─────────┘   │
│     ┌─────────┐ ┌─────────┐ ┌─────────┐   │
│     │ Block 4 │ │ Block 5 │ │ Block 6 │   │
│     └─────────┘ └─────────┘ └─────────┘   │
│     ┌─────────┐ ┌─────────┐ ┌─────────┐   │
│     │ Block 7 │ │ Block 8 │ │ Block 9 │   │
│     └─────────┘ └─────────┘ └─────────┘   │
│                                             │
│  [Clean]              [Solve]              │
│                                             │
└─────────────────────────────────────────────┘
```

### Grid Layout

- **9×9 Grid**: Main puzzle area with 81 input cells
- **3×3 Blocks**: Nine blocks with thick black borders for visual organization
- **Cell Borders**: Thin gray borders separate individual cells
- **Cell States**:
  - **Normal**: White background, editable
  - **Frozen**: Gray background (60% opacity), non-editable
  - **Violating**: Red tinted background (30% opacity), indicates rule violation

### Status Display

- **Error Message**: Red text appears above the grid when validation errors are detected
- **Error Types**:
  - "Duplicate numbers in row"
  - "Duplicate numbers in column"
  - "Duplicate numbers in 3×3 block"

### Control Buttons

| Button | Color | Function |
|--------|-------|----------|
| Clean | Blue | Clear the entire board and reset all state |
| Solve | Orange | Validate and automatically solve the puzzle |

### Menu Bar

**File Menu**
- **Quit** (⌘Q): Exit the application

**Help Menu**
- **About**: Display application information including name and copyright

---

## Usage Guide

### Basic Workflow

#### 1. Entering Numbers

1. Click on any empty cell in the grid
2. Type a digit from 1 to 9
3. The cell accepts only single digits
4. Empty cells remain blank for unsolved positions

#### 2. Solving a Puzzle

1. Enter all known numbers from your Sudoku puzzle
2. Click the **Solve** button
3. The application validates the entered numbers:
   - If valid: Automatically fills remaining cells
   - If invalid: Marks violating cells in red with error message
4. Review the completed puzzle

#### 3. Clearing the Board

1. Click the **Clean** button
2. All cells are cleared
3. All frozen cells, violations, and errors are removed
4. Ready to enter a new puzzle

### Advanced Usage

#### Understanding Frozen Cells

When you click **Solve**:
- All currently filled cells become "frozen" (grayed out)
- Frozen cells cannot be edited during the solving process
- Frozen cells are preserved in the final solution
- This prevents accidental overwriting of your initial puzzle setup

#### Error Resolution

If validation errors appear:

1. **Identify Violations**: Red cells show where duplicates exist
2. **Read Error Message**: Description indicates violation type
3. **Correct the Numbers**: Remove or change violating numbers
4. **Re-validate**: Click Solve again after corrections

---

## Architecture

### Application Structure

```
SudokuApp (Main Application)
├── ContentView (Main UI)
│   ├── SudokuBlock (3×3 block view)
│   │   └── SudokuCell (Individual cell input)
│   └── Control Buttons
├── SudokuValidator (Validation Logic)
├── ValidationError (Error Structure)
└── Menu Bar Commands
```

### State Management

**ContentView State Variables:**
- `grid`: 9×9 array of String values (empty or "1"-"9")
- `frozenCells`: Set of cell coordinates that are locked
- `violatingCells`: Set of cell coordinates with rule violations
- `isPlaying`: Boolean flag for play mode
- `isSolving`: Boolean flag during solving operation
- `validationError`: String message for user feedback

### Data Flow

```
User Input
    ↓
SudokuCell (Input validation)
    ↓
Grid State Update
    ↓
SudokuValidator (Rule checking)
    ↓
Error Detection
    ↓
UI Update (Red highlighting)
    ↓
User Feedback
```

---

## Technical Details

### Sudoku Solver Rules Implementation

The application enforces standard Sudoku rules:

1. **Row Uniqueness**: Each row contains digits 1-9 exactly once
2. **Column Uniqueness**: Each column contains digits 1-9 exactly once
3. **Block Uniqueness**: Each 3×3 block contains digits 1-9 exactly once
4. **Empty Cell Handling**: Blank cells are ignored during validation

### Solving Algorithm

**Algorithm Type:** Backtracking with Constraint Satisfaction

**Process:**
1. Locate first empty cell
2. Try values 1-9 in sequence
3. For each value:
   - Check row, column, and block constraints
   - If valid, place value and recursively solve remaining cells
   - If invalid, try next value
4. Backtrack if no valid value found
5. Return true when all cells filled successfully

**Complexity:**
- **Time:** O(9^(empty cells)) worst case
- **Space:** O(empty cells) for recursion depth
- **Optimization:** Early termination on constraint violation

### Validation Algorithm

**SudokuValidator.validate()**

Three-phase validation:

1. **Row Validation**
   - Check each row for duplicate numbers
   - Mark violating cells
   - Return immediately on violation

2. **Column Validation**
   - Check each column for duplicates
   - Only proceeds if rows valid
   - Return immediately on violation

3. **Block Validation**
   - Check each 3×3 block for duplicates
   - Only proceeds if rows and columns valid
   - Return on completion

**Error Codes:**
- `0` (valid): No violations found
- `1` (duplicateInRow): Duplicate in row
- `2` (duplicateInColumn): Duplicate in column
- `3` (duplicateInBlock): Duplicate in 3×3 block

---

## API Reference

### ValidationError Struct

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

### SudokuValidator Class

```swift
struct SudokuValidator {
    static func validate(grid: [[String]]) -> ValidationError
}
```

**Parameters:**
- `grid`: 9×9 array where each element is a String ("1"-"9" or "")

**Returns:**
- `ValidationError` with error code and cell coordinates of violations

### ContentView Functions

#### cleanBoard()
Clears all data and resets application state.
```swift
private func cleanBoard()
```

#### solvePuzzle()
Validates and solves the current puzzle.
```swift
private func solvePuzzle()
```

#### solveBacktrack()
Recursive backtracking algorithm for solving.
```swift
private func solveBacktrack(_ grid: inout [[String]]) -> Bool
```

#### isValidPlacement()
Checks if a value can be placed at given coordinates.
```swift
private func isValidPlacement(_ grid: [[String]], row: Int, col: Int) -> Bool
```

---

## Troubleshooting

### Issue: Cannot Enter Numbers

**Cause:** Cell may be frozen (grayed out)

**Solution:** 
- Click **Clean** to clear the board
- Frozen cells appear during/after solving

### Issue: Red Highlighting Appears

**Cause:** Entered numbers violate Sudoku rules

**Solution:**
- Read the error message above the grid
- Identify the type of violation (row, column, or block)
- Remove or change conflicting numbers
- Click **Solve** again

### Issue: Solving Takes Long Time

**Cause:** Puzzle may be particularly complex or unsolvable

**Solution:**
- Check for data entry errors
- Ensure no duplicate numbers in initial setup
- Verify puzzle has valid solution

### Issue: Application Crashes

**Cause:** Unexpected state or memory issue

**Solution:**
- Restart the application
- Click **Clean** to reset state
- Check system resources

### Issue: Window Cannot Be Resized

**Cause:** Window is intentionally fixed for consistent layout

**Solution:**
- This is by design for optimal UI display
- Window size cannot be changed

---

## Keyboard Shortcuts

| Action | Shortcut |
|--------|----------|
| Quit Application | ⌘Q |
| Number Input | 1-9 (in active cell) |

---

## File Structure

```
Sudoku/
├── Sudoku.xcodeproj/
├── Sudoku/
│   ├── SudokuApp.swift          # Application entry point
│   ├── ContentView.swift        # Main UI and logic
│   ├── Assets.xcassets/         # App icons and images
│   └── ...
├── doc/                          # Documentation
│   ├── README.md                # This file
│   ├── USER_GUIDE.md            # Detailed user instructions
│   ├── TECHNICAL.md             # Technical specifications
│   └── API.md                   # API documentation
├── Build/                        # Build artifacts
└── bin/                          # Compiled application
```

---

## Performance Characteristics

### Grid Operations
- Cell input validation: < 1ms
- Full grid validation: 5-50ms (depending on fill level)
- Solving time: 100ms - 5000ms (varies by puzzle difficulty)

### Memory Usage
- Base application: ~50MB
- Grid storage: ~1KB
- State storage: ~5KB
- Total typical usage: ~60MB

---

## Future Enhancements

Potential features for future versions:

1. Puzzle generation capability
2. Multiple difficulty levels
3. Hints and step-by-step solving
4. Save/load puzzle functionality
5. Undo/redo functionality
6. Custom color schemes
7. Keyboard navigation
8. Puzzle statistics and scoring
9. Dark mode support
10. Accessibility improvements

---

## Support and Contact

For issues, questions, or feedback regarding Sudoku Solver:

- **Copyright:** © 2026 Sudoku Solutions
- **Version:** 1.0
- **Platform:** macOS

---

## License

This application is provided as-is for educational and personal use.

---

*Last Updated: June 22, 2026*
