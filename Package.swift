// swift-tools-version: 5.4
import PackageDescription

let package = Package(
    name: "PAGMGamAdapter",
    platforms: [.iOS(.v13)],
    products: [
        .library(name: "PAGMGamAdapter", targets: ["PAGMGamAdapterStandard"]),
        .library(name: "PAGMGamAdapterCustom", targets: ["PAGMGamAdapter"]),
    ],
    dependencies: [
        .package(url: "https://github.com/googleads/swift-package-manager-google-mobile-ads.git", .exact("13.13.0")),
    ],
    targets: [
        .binaryTarget(name: "PAGMGamAdapter", url: "https://sf16-fe-tos-sg.i18n-pglstatp.com/obj/pangle-sdk-static-va/SPM/PAGMGamAdapter/13.13.0.0/revisions/5bd71e55e2ce2d0e395b531729318f82c8dc5474ae303fd46ebcce803e3617bd/normalized/f84117f9b99372a2a997588b3bc9d7d2f6ca5332b78180c9197fb19e0ecf9870/PAGMGamAdapter.xcframework.zip", checksum: "5bd71e55e2ce2d0e395b531729318f82c8dc5474ae303fd46ebcce803e3617bd"),
        .target(
            name: "PAGMGamAdapterStandard",
            dependencies: [
                .target(name: "PAGMGamAdapter"),
                .product(name: "GoogleMobileAds", package: "swift-package-manager-google-mobile-ads"),
            ]),
    ]
)
