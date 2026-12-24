//
//  AIReadingTestView.swift
//  Final Project
//
//  Created by Samantha Chang on R 8/12/24.
//

import SwiftUI
import FoundationModels

@available(iOS 26.0, *)
struct AIReadingTestView: View {

    @State private var result = ""

    var body: some View {
        VStack(spacing: 20) {

            Text("Apple Intelligence Test")
                .font(.title2)

            Button("Test Reading") {
                Task {
                    await testReading()
                }
            }

            Text(result)
        }
        .padding()
    }

    private func testReading() async {

        // Check whether Apple Intelligence is available
        guard SystemLanguageModel.default.isAvailable else {
            result = "Apple Intelligence is unavailable"
            return
        }

        // Create a session with Apple's AI model
        let session = LanguageModelSession()

        do {
            // Ask the AI to determine the reading using context
            let response = try await session.respond(to: """
                次の文の「人気」の読み方を答えてください。

                「人気のない道を歩いた。」

                この文の「人気」は、人がいる気配を
                意味していますか？
                それとも、多くの人に好かれていることを
                意味していますか？

                正しい読み方をひらがなだけで答えてください。
                """)

            result = response.content

            print("AI reading:", response.content)

        } catch {
            result = error.localizedDescription
        }
    }
}
