# Sudoku Solver - User Guide

## Getting Started

### Launching the Application

1. Locate **Sudoku Solver** in your Applications folder
2. Double-click the application icon
3. The main window will open with an empty 9×9 grid

### First Time Setup

The application requires no configuration:
- The window is fixed size and cannot be resized
- All necessary tools are accessible from the main window
- Menu bar provides additional options

---

## The Main Grid

### Understanding the Grid Layout

```
┌───────┬───────┬───────┐
│ 1 2 3 │ 4 5 6 │ 7 8 9 │
│       │       │       │
├───────┼───────┼───────┤
│10 11  │14 15  │18 19  │
│   12  │   16  │   20  │
├───────┼───────┼───────┤
│21 22  │25 26  │29 30  │
│   23  │   27  │   31  │
├───────┼───────┼───────┤
│32 ... │39 ... │46 ... │
│   40  │   47  │   54  │
├───────┼───────┼───────┤
│55 ... │62 ... │69 ... │
│   63  │   70  │   77  │
├───────┼───────┼───────┤
│73 ... │80 ... │81 ... │
└───────┴───────┴───────┘
```

**Grid Structure:**
- **81 Cells Total**: Arranged in 9 rows and 9 columns
- **9 Blocks**: Each block contains 3 rows × 3 columns
- **Thick Black Borders**: Separate the nine 3×3 blocks
- **Thin Gray Borders**: Separate individual cells
- **Text Input Fields**: Each cell accepts a single digit

### Cell Types and States

#### Normal Cell (Empty)
- **Appearance:** White background with thin gray border
- **Status:** Ready for input
- **Action:** Click and type 1-9

#### Filled Cell (During Input)
- **Appearance:** White background with number displayed
- **Status:** Editable until solving begins
- **Action:** Click to edit or clear

#### Frozen Cell (After Solving)
- **Appearance:** Gray background (60% opacity)
- **Status:** Non-editable, locked
- **Reason:** Contains your original puzzle entries
- **Note:** These numbers cannot be changed during solving

#### Violating Cell (Rule Violation)
- **Appearance:** Red tinted background (30% opacity)
- **Status:** Indicates rule violation
- **Action:** Remove or modify the number
- **Reason:** Duplicate in row, column, or block

---

## Entering a Puzzle

### Step-by-Step Instructions

1. **Start Fresh**
   - Click the **Clean** button if needed to clear existing puzzle
   - All cells will be empty and ready for input

2. **Click on First Cell**
   - Click any cell in the 9×9 grid
   - The cell will receive focus

3. **Enter First Number**
   - Type a digit from 1 to 9
   - The number appears in the cell
   - To clear: Delete or backspace

4. **Move to Next Cell**
   - Click the next empty cell
   - Use Tab key to move through cells
   - Continue entering known numbers

5. **Complete Your Puzzle**
   - Enter all known numbers from your Sudoku puzzle
   - Leave unknowns blank
   - Check entries for accuracy

### Input Rules

- **Allowed Input:** Digits 1 through 9 only
- **Cell Capacity:** One digit per cell
- **Empty Cells:** Leave blank for unknowns
- **No Validation Yet:** Input validation happens only when solving

### Example Entry Sequence

```
Easy Puzzle (First Block):
1. Click first cell
2. Type "5" → appears in cell
3. Click next cell
4. Type "3" → appears in cell
5. Continue for remaining known numbers
```

---

## Solving Your Puzzle

### Before You Solve

**Preparation Checklist:**
- [ ] All known numbers are entered
- [ ] No duplicate numbers in same row
- [ ] No duplicate numbers in same column
- [ ] No duplicate numbers in same block
- [ ] Ready to verify entries

### Solving Process

1. **Click the Solve Button**
   - Orange button in control area
   - Located below the grid

2. **Application Validates**
   - Checks all entered numbers for rule violations
   - If violations found → Shows error message and red highlighting
   - If valid → Begins automatic solving

3. **Solving in Progress**
   - Background algorithm fills empty cells
   - May take a few seconds for complex puzzles
   - UI remains responsive
   - Cannot interact with grid during solving

4. **Solution Complete**
   - All cells filled with numbers 1-9
   - Frozen cells (original entries) remain highlighted
   - Solution follows all Sudoku rules
   - Ready to review

### Interpreting Error Messages

#### "Duplicate numbers in row"
- **Meaning:** Same number appears twice in a horizontal line
- **Example:** Row contains two "5"s
- **Solution:** Find and change one of the duplicate numbers
- **Visual:** Red cells in the conflicting row are highlighted

#### "Duplicate numbers in column"
- **Meaning:** Same number appears twice in a vertical line
- **Example:** Column contains two "3"s
- **Solution:** Find and change one of the duplicate numbers
- **Visual:** Red cells in the conflicting column are highlighted

#### "Duplicate numbers in 3×3 block"
- **Meaning:** Same number appears twice in a block
- **Example:** Block contains two "7"s
- **Solution:** Find and change one of the duplicate numbers
- **Visual:** Red cells in the conflicting block are highlighted

### Correcting Errors

1. **Identify Red Cells**
   - Red highlighting shows problem areas
   - Multiple violations shown simultaneously

2. **Read Error Message**
   - Message describes violation type
   - Appears in red text above the grid

3. **Locate Duplicates**
   - Look at red cells in affected row/column/block
   - Identify which numbers are duplicated

4. **Make Correction**
   - Click on error cell
   - Change or delete the number
   - Consider the actual puzzle constraints

5. **Attempt Solving Again**
   - Click **Solve** button
   - Revalidates and solves if correct

### Understanding Frozen Cells

**What Happens When You Solve:**
1. All filled cells become frozen
2. Frozen cells display slightly grayed out
3. Cannot edit frozen cells
4. These are your original puzzle entries

**Why Frozen?**
- Prevents accidental modification
- Ensures original puzzle is preserved
- Maintains solving integrity

**After Solving:**
- Solution is complete
- Frozen cells contain your entries
- Remaining cells contain solution

---

## Managing the Board

### Clearing the Board

**To Start Over:**
1. Click **Clean** button (blue, top-left)
2. Entire grid clears immediately
3. All state is reset:
   - Frozen cells cleared
   - Error messages removed
   - Violation highlighting removed
   - Solving state reset

**What Clean Does:**
- Empties all 81 cells
- Removes all frozen cells
- Clears all error indicators
- Resets application state
- Ready for new puzzle

### Saved State

**Important Note:**
- Application does NOT save puzzles automatically
- Clicking Clean removes all data
- No undo functionality available
- Always verify before clearing

---

## Menu Operations

### File Menu (⌘ key shortcuts)

**Quit (⌘Q)**
- Closes the application
- Exits immediately without saving
- All puzzle data is lost
- Confirm unsaved work before quitting

### Help Menu

**About**
- Opens information dialog
- Displays application name
- Shows copyright information
- Click OK to close dialog

---

## Tips and Best Practices

### Data Entry Tips

1. **Enter by Block**
   - Complete one 3×3 block at a time
   - Easier to track entry progress
   - Reduces entry errors

2. **Verify as You Go**
   - Don't wait until end to validate
   - Check rows/columns periodically
   - Catch errors early

3. **Use Clear Handwriting**
   - Type clearly on keyboard
   - Single digits only
   - Avoid accidental entries

4. **Keep Original Puzzle**
   - Keep paper puzzle nearby
   - Reference while entering
   - Prevent transcription errors

### Solving Tips

1. **Start Simple**
   - Try easy puzzles first
   - Verify solver works correctly
   - Build confidence

2. **Multiple Puzzles**
   - Solve multiple puzzles sequentially
   - Click Clean between puzzles
   - Test various difficulty levels

3. **Check Solutions**
   - Review filled cells
   - Verify all numbers present
   - Confirm all rules followed

### Troubleshooting Tips

1. **Before Solving**
   - Ensure all known numbers entered
   - Double-check for duplicates
   - Read error messages carefully

2. **After Error**
   - Don't panic about red cells
   - Make one correction at a time
   - Try solving again

3. **Slow Solving**
   - May indicate complex puzzle
   - Wait for completion
   - Check puzzle validity if takes too long

---

## Common Scenarios

### Scenario 1: Entering an Easy Puzzle

```
1. Launch application
2. Click Clean to ensure empty board
3. Enter first row numbers: 5, 3, [blank], [blank], 7, [blank], [blank], [blank], [blank]
4. Continue with remaining rows
5. Click Solve when all numbers entered
6. Application validates and fills remaining cells
```

### Scenario 2: Correcting a Duplicate

```
1. Click Solve
2. Red highlighting appears on duplicate cells
3. Error message shows "Duplicate numbers in row"
4. Click one red cell
5. Type new number or delete
6. Click Solve again
7. If still errors, repeat steps 2-6
```

### Scenario 3: Starting New Puzzle

```
1. Current puzzle complete on screen
2. Want to solve different puzzle
3. Click Clean button
4. Entire board clears
5. Enter new puzzle numbers
6. Click Solve
```

---

## Keyboard Input

### Standard Keys

| Key | Action |
|-----|--------|
| 1-9 | Enter digit in selected cell |
| Delete | Clear selected cell |
| Backspace | Clear selected cell |
| Tab | Move to next cell |
| Shift+Tab | Move to previous cell |
| ⌘Q | Quit application |

### Mouse Input

| Action | Result |
|--------|--------|
| Click cell | Select cell for input |
| Type | Enter number in selected cell |
| Click button | Activate button function |
| Click menu | Open menu options |

---

## Accessibility

### Text Size
- Large, readable fonts
- High contrast colors
- Clear cell borders

### Color Coding
- Red for violations (high visibility)
- Gray for frozen cells
- Blue for Clean button
- Orange for Solve button

### Navigation
- All controls accessible by mouse
- Menu bar provides alternative access
- Tab navigation through cells

---

## FAQ

**Q: Can I save my puzzle?**
A: No, the application does not include save functionality. Complete puzzles before closing.

**Q: What if solving takes very long?**
A: The puzzle may be particularly complex. Wait several seconds. If no progress, close and recheck entered numbers.

**Q: Can I undo a mistake?**
A: No undo available. Use Clean button to start over if needed.

**Q: Are there different puzzle difficulties?**
A: The solver handles any valid Sudoku puzzle regardless of difficulty.

**Q: Can I resize the window?**
A: No, the window size is fixed for optimal display layout.

**Q: What if I enter wrong numbers by mistake?**
A: Click the cell and change the number. Use Clean to start completely over.

**Q: How many puzzles can I solve?**
A: Unlimited. Solve one, click Clean, enter the next.

**Q: Is the application free?**
A: Yes, Sudoku Solver is provided as-is.

---

## Getting Help

### If Something Goes Wrong

1. **Read Error Message**
   - Red text above grid explains issue
   - Follow suggested correction

2. **Verify Input**
   - Check for typos in entries
   - Ensure single digits only

3. **Restart**
   - Click Clean to reset
   - Start fresh with careful entry

4. **About Dialog**
   - Menu → Help → About
   - Confirms application is running

5. **Close Application**
   - Menu → File → Quit
   - Reopen and try again

---

*Last Updated: June 22, 2026*
*Sudoku Solver v1.0*
