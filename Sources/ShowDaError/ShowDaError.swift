// The Swift Programming Language
// https://docs.swift.org/swift-book

import SwiftUI

public extension ToolbarContent {

    @available(iOS 17, macOS 13, *)
    @ToolbarContentBuilder
    func removeSharedBackground3() -> some ToolbarContent {
        Group {
            if #available(iOS 26, macOS 26, *) {
                self.sharedBackgroundVisibility(.hidden)
            } else {
                self
            }
        }
    }

    /// Define the source of a zoom transition.
    @available(iOS 16, macOS 13, *)
    func addMatchedTransitionSource3(id: String, in namespace: Namespace.ID?) -> some ToolbarContent {
        Group {
            if #available(iOS 26, *), let namespace {
                self.matchedTransitionSource(id: id, in: namespace)
            } else {
                self
            }
        }
    }
}
