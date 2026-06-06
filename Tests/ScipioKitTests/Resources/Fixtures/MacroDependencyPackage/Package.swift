// swift-tools-version: 5.9

import CompilerPluginSupport
import PackageDescription

let package = Package(
    name: "MacroDependencyPackage",
    platforms: [
        .iOS(.v13),
        .macOS(.v13),
    ],
    targets: [
        .target(
            name: "Dependencies",
            dependencies: ["Client"]
        ),
        .target(
            name: "Client",
            dependencies: ["MacroPlugin"]
        ),
        .macro(
            name: "MacroPlugin",
            dependencies: ["SyntaxSupport"]
        ),
        .target(name: "SyntaxSupport"),
    ]
)
