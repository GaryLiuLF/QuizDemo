//
//  SplashView.swift
//  QuizDemo
//
//  Created by 刘林飞 on 2026/6/30.
//

import SwiftUI

struct SplashView: View {
    let onContinue: () -> Void

    var body: some View {
        VStack(spacing: 24) {
            Spacer()

            Text("Quiz Demo")
                .font(.largeTitle.bold())

            Text("Welcome! Search Pokémon species and explore their abilities.")
                .font(.body)
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
                .padding(.horizontal, 32)

            Spacer()

            Button("Get Started", action: onContinue)
                .buttonStyle(.borderedProminent)
                .padding(.bottom, 40)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemBackground))
    }
}

#Preview {
    SplashView(onContinue: {})
}
