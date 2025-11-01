//
//  SoundexUtil.swift
//  SwiftUITesting
//
//  Created by Ishwarendra Jha on 02/11/25.
//

final class SoundexUtil {
    static let shared = SoundexUtil()

    private init() {}

    func match(name: String, data: [ContactUIModel]) -> [ContactUIModel] {
        let baseSoundex = soundex(for: name)
        var result: [ContactUIModel] = []
        for contact in data {
            if baseSoundex == soundex(for: contact.firstName) {
                result.append(contact)
            }
        }

        return result
    }

    private func soundex(for name: String) -> String {
        let upper = name.uppercased().filter { $0.isLetter }
        guard let firstLetter = upper.first else { return "" }

        let mapping: [Character: Character] = [
            "B": "1", "F": "1", "P": "1", "V": "1",
            "C": "2", "G": "2", "J": "2", "K": "2", "Q": "2", "S": "2", "X": "2", "Z": "2",
            "D": "3", "T": "3",
            "L": "4",
            "M": "5", "N": "5",
            "R": "6"
        ]

        var code = [firstLetter]
        var lastCode: Character = mapping[firstLetter] ?? "0"

        for char in upper.dropFirst() {
            let mapped = mapping[char] ?? "0"

            if mapped != "0" && mapped != lastCode {
                code.append(mapped)
            }

            lastCode = mapped
        }

        let filtered = code.enumerated().compactMap { index, value -> Character? in
            if index == 0 { return value }
            return value.isNumber ? value : nil
        }

        let final = String(code.first!) + String(filtered).padding(toLength: 3, withPad: "0", startingAt: 0)
        return String(final.prefix(4))
    }
}
