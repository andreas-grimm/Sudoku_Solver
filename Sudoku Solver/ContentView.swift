//
//  ContentView.swift
//  Sudoku Solver
//
//  Created by Andreas Grimm on 21.06.2026.
//

import SwiftUI
import AppKit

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

struct SudokuValidator {
    static func validate(grid: [[String]]) -> ValidationError {
        var violations: [(row: Int, col: Int)] = []

        for row in 0..<9 {
            let rowNumbers = extractNumbers(from: grid[row])
            if hasDuplicates(rowNumbers) {
                for (col, number) in rowNumbers.enumerated() {
                    if number != nil && isDuplicate(number, in: rowNumbers, at: col) {
                        violations.append((row, col))
                    }
                }
            }
        }

        if !violations.isEmpty {
            return ValidationError(errorCode: .duplicateInRow, violatingCells: violations)
        }

        for col in 0..<9 {
            let colNumbers = extractNumbers(from: (0..<9).map { grid[$0][col] })
            if hasDuplicates(colNumbers) {
                for (row, number) in colNumbers.enumerated() {
                    if number != nil && isDuplicate(number, in: colNumbers, at: row) {
                        violations.append((row, col))
                    }
                }
            }
        }

        if !violations.isEmpty {
            return ValidationError(errorCode: .duplicateInColumn, violatingCells: violations)
        }

        for blockRow in 0..<3 {
            for blockCol in 0..<3 {
                var blockNumbers: [Int?] = []
                var cellPositions: [(row: Int, col: Int)] = []

                for row in 0..<3 {
                    for col in 0..<3 {
                        let gridRow = blockRow * 3 + row
                        let gridCol = blockCol * 3 + col
                        let number = Int(grid[gridRow][gridCol]) ?? nil
                        blockNumbers.append(number)
                        cellPositions.append((gridRow, gridCol))
                    }
                }

                if hasDuplicates(blockNumbers) {
                    for (index, number) in blockNumbers.enumerated() {
                        if number != nil && isDuplicate(number, in: blockNumbers, at: index) {
                            violations.append(cellPositions[index])
                        }
                    }
                }
            }
        }

        if !violations.isEmpty {
            return ValidationError(errorCode: .duplicateInBlock, violatingCells: violations)
        }

        return ValidationError(errorCode: .valid, violatingCells: [])
    }

    private static func extractNumbers(from values: [String]) -> [Int?] {
        return values.map { Int($0) ?? nil }
    }

    private static func hasDuplicates(_ numbers: [Int?]) -> Bool {
        let nonNilNumbers = numbers.compactMap { $0 }
        return nonNilNumbers.count != Set(nonNilNumbers).count
    }

    private static func isDuplicate(_ number: Int?, in numbers: [Int?], at index: Int) -> Bool {
        guard let num = number else { return false }
        var foundCount = 0
        for val in numbers {
            if val == num {
                foundCount += 1
            }
        }
        return foundCount > 1
    }
}

struct ContentView: View {
    @State private var grid: [[String]] = Array(repeating: Array(repeating: "", count: 9), count: 9)
    @State private var frozenCells: Set<String> = []
    @State private var violatingCells: Set<String> = []
    @State private var isPlaying = false
    @State private var isSolving = false
    @State private var validationError: String = ""

    var body: some View {
        VStack(spacing: 20) {
            Text("Sudoku Solver")
                .font(.title)
                .fontWeight(.bold)
                .padding(.top, 8)

            if !validationError.isEmpty {
                Text(validationError)
                    .foregroundColor(.red)
                    .font(.caption)
            }

            VStack(spacing: 2) {
                ForEach(0..<3, id: \.self) { blockRow in
                    HStack(spacing: 2) {
                        ForEach(0..<3, id: \.self) { blockCol in
                            SudokuBlock(grid: $grid, frozenCells: $frozenCells, violatingCells: $violatingCells, blockRow: blockRow, blockCol: blockCol, isSolving: isSolving)
                        }
                    }
                    .padding(0)
                }
            }
            .padding(8)
            .border(Color.black, width: 3)

            if isPlaying {
                HStack(spacing: 12) {
                    Button(action: { stopPlaying() }) {
                        Text("Stop")
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 10)
                            .background(Color.red)
                            .foregroundColor(.white)
                            .cornerRadius(8)
                    }
                }
                .padding(.horizontal, 8)
            } else {
                HStack(spacing: 20) {
                    Button(action: { cleanBoard() }) {
                        Text("Clean")
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 10)
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(8)
                    }

                    Button(action: { solvePuzzle() }) {
                        Text("Solve")
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 10)
                            .background(Color.orange)
                            .foregroundColor(.white)
                            .cornerRadius(8)
                    }
                }
                .padding(.horizontal, 8)
            }

            Spacer()
        }
        .padding()
    }

    private func cleanBoard() {
        grid = Array(repeating: Array(repeating: "", count: 9), count: 9)
        frozenCells.removeAll()
        violatingCells.removeAll()
        validationError = ""
        isSolving = false
    }

    private func playPuzzle() {
        isPlaying = true
    }

    private func stopPlaying() {
        NSApplication.shared.terminate(nil)
    }

    private func solvePuzzle() {
        violatingCells.removeAll()
        validationError = ""

        let validation = SudokuValidator.validate(grid: grid)
        if validation.errorCode != .valid {
            violatingCells = Set(validation.violatingCells.map { "\($0.row),\($0.col)" })
            validationError = "Error: \(getErrorMessage(validation.errorCode))"
            return
        }

        isSolving = true
        frozenCells.removeAll()

        for row in 0..<9 {
            for col in 0..<9 {
                if !grid[row][col].isEmpty {
                    frozenCells.insert("\(row),\(col)")
                }
            }
        }

        DispatchQueue.global().async {
            var solverGrid = self.grid
            if self.solveBacktrack(&solverGrid) {
                DispatchQueue.main.async {
                    self.grid = solverGrid
                    self.isSolving = false
                    self.validationError = ""
                }
            } else {
                DispatchQueue.main.async {
                    self.isSolving = false
                    self.validationError = "Could not solve the puzzle"
                }
            }
        }
    }

    private func getErrorMessage(_ errorCode: ValidationError.ErrorCode) -> String {
        switch errorCode {
        case .valid:
            return "No errors"
        case .duplicateInRow:
            return "Duplicate numbers in row"
        case .duplicateInColumn:
            return "Duplicate numbers in column"
        case .duplicateInBlock:
            return "Duplicate numbers in 3×3 block"
        }
    }

    private func solveBacktrack(_ grid: inout [[String]]) -> Bool {
        for row in 0..<9 {
            for col in 0..<9 {
                if grid[row][col].isEmpty {
                    for num in 1...9 {
                        let numStr = String(num)
                        grid[row][col] = numStr

                        if isValidPlacement(grid, row: row, col: col) {
                            if solveBacktrack(&grid) {
                                return true
                            }
                        }

                        grid[row][col] = ""
                    }
                    return false
                }
            }
        }

        let validation = SudokuValidator.validate(grid: grid)
        return validation.errorCode == .valid
    }

    private func isValidPlacement(_ grid: [[String]], row: Int, col: Int) -> Bool {
        guard let num = Int(grid[row][col]) else { return false }
        let numStr = String(num)

        for c in 0..<9 where c != col {
            if grid[row][c] == numStr {
                return false
            }
        }

        for r in 0..<9 where r != row {
            if grid[r][col] == numStr {
                return false
            }
        }

        let blockRow = (row / 3) * 3
        let blockCol = (col / 3) * 3
        for r in blockRow..<blockRow + 3 {
            for c in blockCol..<blockCol + 3 {
                if (r != row || c != col) && grid[r][c] == numStr {
                    return false
                }
            }
        }

        return true
    }
}

struct SudokuBlock: View {
    @Binding var grid: [[String]]
    @Binding var frozenCells: Set<String>
    @Binding var violatingCells: Set<String>
    let blockRow: Int
    let blockCol: Int
    let isSolving: Bool

    var body: some View {
        VStack(spacing: 2) {
            ForEach(0..<3, id: \.self) { row in
                HStack(spacing: 2) {
                    ForEach(0..<3, id: \.self) { col in
                        let gridRow = blockRow * 3 + row
                        let gridCol = blockCol * 3 + col
                        let cellKey = "\(gridRow),\(gridCol)"
                        let isFrozen = frozenCells.contains(cellKey)
                        let isViolating = violatingCells.contains(cellKey)

                        SudokuCell(value: $grid[gridRow][gridCol], isFrozen: isFrozen, isViolating: isViolating)
                    }
                }
            }
        }
        .padding(2)
        .border(Color.black, width: 2)
    }
}

struct SudokuCell: View {
    @Binding var value: String
    let isFrozen: Bool
    let isViolating: Bool

    var body: some View {
        TextField("", text: isFrozen ? .constant(value) : $value)
            .frame(height: 40)
            .frame(maxWidth: .infinity)
            .multilineTextAlignment(.center)
            .font(.system(size: 18, weight: .semibold))
            .border(Color.gray, width: 1)
            .background(isViolating ? Color.red.opacity(0.3) : Color.clear)
            .disabled(isFrozen)
            .opacity(isFrozen ? 0.6 : 1.0)
            .onChange(of: value) { oldValue, newValue in
                guard !isFrozen else { return }
                let filtered = newValue.filter { $0.isNumber }
                let limited = String(filtered.prefix(1))
                if value != limited {
                    value = limited
                }
            }
    }
}

#Preview {
    ContentView()
}
