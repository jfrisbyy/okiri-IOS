//
//  KidsKeychain.swift
//  OkiriKids
//
//  The two secrets the parent sync keeps on the device, in the iPhone keychain and nowhere else:
//  the parent's session (after they sign in) and this device's family token (after pairing). Both are
//  `ThisDeviceOnly` (never in a backup or iCloud Keychain) and readable only after first unlock.
//  Nothing about the child is stored here.
//

import Foundation
import Security

nonisolated enum KidsKeychain {
    static let service = "app.okiri.kids.family"

    enum Item: String {
        case parentSession = "parent-session"
        case deviceToken = "device-token"
    }

    private static func query(_ item: Item) -> [String: Any] {
        [kSecClass as String: kSecClassGenericPassword,
         kSecAttrService as String: service,
         kSecAttrAccount as String: item.rawValue]
    }

    static func read(_ item: Item) -> Data? {
        var q = query(item)
        q[kSecReturnData as String] = true
        q[kSecMatchLimit as String] = kSecMatchLimitOne
        var out: CFTypeRef?
        let status = SecItemCopyMatching(q as CFDictionary, &out)
        return status == errSecSuccess ? out as? Data : nil
    }

    @discardableResult
    static func write(_ item: Item, _ data: Data) -> Bool {
        delete(item)
        var q = query(item)
        q[kSecValueData as String] = data
        q[kSecAttrAccessible as String] = kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly
        return SecItemAdd(q as CFDictionary, nil) == errSecSuccess
    }

    static func delete(_ item: Item) {
        SecItemDelete(query(item) as CFDictionary)
    }

    static func readString(_ item: Item) -> String? {
        read(item).flatMap { String(data: $0, encoding: .utf8) }
    }

    @discardableResult
    static func writeString(_ item: Item, _ value: String) -> Bool {
        write(item, Data(value.utf8))
    }

    static func read<T: Decodable>(_ item: Item, as type: T.Type) -> T? {
        read(item).flatMap { try? JSONDecoder().decode(type, from: $0) }
    }

    @discardableResult
    static func write<T: Encodable>(_ item: Item, value: T) -> Bool {
        guard let data = try? JSONEncoder().encode(value) else { return false }
        return write(item, data)
    }
}
