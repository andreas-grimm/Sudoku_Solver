//
//  SudokuApp.swift
//  Sudoku
//
//  Created by Andreas Grimm on 21.06.2026.
//

import SwiftUI
import AppKit

@main
struct SudokuApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .onAppear {
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                        if let window = NSApplication.shared.windows.first {
                            window.styleMask.remove(.resizable)
                        }
                    }
                }
        }
        .commands {
            CommandMenu("File") {
                Button("Quit") {
                    NSApplication.shared.terminate(nil)
                }
                .keyboardShortcut("q", modifiers: .command)
            }
            CommandMenu("Help") {
                Button("About") {
                    showAboutDialog()
                }
            }
        }
    }

    private func showAboutDialog() {
        let alert = NSAlert()
        alert.messageText = "Sudoku Solver"
        alert.informativeText = "© 2026 Andreas Grimm\nVersion 0.1"
        alert.alertStyle = .informational
        alert.addButton(withTitle: "OK")
        alert.runModal()
    }
}
