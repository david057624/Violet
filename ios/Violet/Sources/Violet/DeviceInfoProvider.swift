import Foundation
import UIKit
import Darwin

struct VioletDeviceInfo {
    let modelName: String
    let hardwareIdentifier: String
    let systemVersion: String
    let buildVersion: String
    let architecture: String

    static var current: VioletDeviceInfo {
        let hardware = readSysctl("hw.machine") ?? "Unknown"
        let build = readSysctl("kern.osversion") ?? "Unavailable"
        return VioletDeviceInfo(
            modelName: modelName(for: hardware),
            hardwareIdentifier: hardware,
            systemVersion: UIDevice.current.systemVersion,
            buildVersion: build,
            architecture: readSysctl("hw.cputype") ?? "Available on device",
        )
    }

    private static func readSysctl(_ name: String) -> String? {
        var size = 0
        guard sysctlbyname(name, nil, &size, nil, 0) == 0, size > 1 else { return nil }
        var buffer = [CChar](repeating: 0, count: size)
        guard sysctlbyname(name, &buffer, &size, nil, 0) == 0 else { return nil }
        return String(cString: buffer)
    }

    private static func modelName(for identifier: String) -> String {
        let known: [String: String] = [
            "iPhone14,4": "iPhone 13 mini",
            "iPhone14,5": "iPhone 13",
            "iPhone14,2": "iPhone 13 Pro",
            "iPhone14,3": "iPhone 13 Pro Max",
            "iPhone15,4": "iPhone 15",
            "iPhone15,5": "iPhone 15 Plus",
            "iPhone16,1": "iPhone 15 Pro",
            "iPhone16,2": "iPhone 15 Pro Max",
            "iPhone17,3": "iPhone 16",
            "iPhone17,4": "iPhone 16 Plus",
            "iPhone17,1": "iPhone 16 Pro",
            "iPhone17,2": "iPhone 16 Pro Max",
            "iPhone18,3": "iPhone 17"
        ]
        return known[identifier] ?? (identifier.hasPrefix("iPhone") ? "iPhone (model mapping pending)" : UIDevice.current.model)
    }
}
