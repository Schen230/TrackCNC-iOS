//
//  Message.swift
//  TrackCNC
//
//  Created by Sunny Chen on 12/2/24.
//


import Foundation

// Create Message data model
// Add Codable conformance for encoding/decoding from JSON functionality
// Add Identifiable and Hashable conformance so you can use an array of messages later in a SwiftUI ForEach

struct Message: Hashable, Identifiable, Codable {
    let id: String
    let text: String
    let timestamp: Date
    let username: String
}

// Create and array of mocked messages
extension Message {
    static let mockedMessages: [Message] = [
        "Hey Sunny! How are you? :)",
        "Hey Leanne! :) I'm doing good how are you?",
        "I've been doing good! :) I just passed my board exam!",
        "That's great! I'm so proud of you! I knew you could do it!",
        "Thank you I appreciate it :)",
        "Do you want to get some boba to celebrate?",
        "I would love to! Do you want to get some tealicious? 😳🫣",
        "Yes!! I'd love to!",
        "Where do you want to get boba at?",
        "I kinda want to get tealicious 🫣",
        "Did you eat already?",
        "No not yet 🥺",
        "Do you want to get Choongman first and then tealicious? 🫣",
        "Yes I'm hungry 🥹",
        "Ok! I'll come pick you up in 15 mins!",
        "Ok drive safe!! 🥹"
    ].enumerated().map { index, text in
        Message(id: UUID().uuidString, text: text, timestamp: Date(), username: index % 2 == 0 ? "Leanne@abg.com" : "Sunny@mock.com")
    }
}
