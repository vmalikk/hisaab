//
//  hisabApp.swift
//  hisab
//
//  Created by vikram on 12/19/25.
//

import SwiftUI

@main
struct hisabApp: App {
    var body: some Scene {
        WindowGroup {
            AppSidebarNavigation()
        }
        #if os(macOS)
        .windowStyle(.hiddenTitleBar)
        #endif
    }
}
