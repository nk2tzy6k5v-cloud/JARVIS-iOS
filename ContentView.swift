
import SwiftUI

struct ContentView: View {
    @State private var message = ""
    @State private var isListening = false
    @State private var pulse = false

    private let blue = Color(red: 0.02, green: 0.59, blue: 0.87)

    var body: some View {
        ZStack {
            Color(red: 0.025, green: 0.055, blue: 0.11)
                .ignoresSafeArea()

            Circle()
                .fill(blue.opacity(0.13))
                .frame(width: 320, height: 320)
                .blur(radius: 100)
                .offset(y: -100)

            VStack(spacing: 0) {
                header

                Spacer()

                energyCore

                Text("JARVIS")
                    .font(.system(size: 30, weight: .light, design: .rounded))
                    .tracking(7)
                    .foregroundStyle(.white)
                    .padding(.top, 30)

                Text("Ваш персональный интеллект")
                    .font(.system(size: 14))
                    .foregroundStyle(.white.opacity(0.48))
                    .padding(.top, 8)

                Spacer()

                HStack(spacing: 12) {
                    Image(systemName: "sparkles")
                        .foregroundStyle(blue)

                    Text("Добрый день. Чем могу помочь?")
                        .font(.system(size: 15))
                        .foregroundStyle(.white.opacity(0.85))
                }
                .padding(.bottom, 28)

                inputPanel
            }
            .padding(.horizontal, 22)
            .padding(.top, 15)
            .padding(.bottom, 18)
        }
        .preferredColorScheme(.dark)
    }

    private var header: some View {
        HStack {
            Image(systemName: "line.3.horizontal")
                .font(.system(size: 21))
                .foregroundStyle(.white.opacity(0.8))

            Spacer()

            HStack(spacing: 7) {
                Circle()
                    .fill(Color.green)
                    .frame(width: 7, height: 7)

                Text("СИСТЕМА АКТИВНА")
                    .font(.system(size: 10, weight: .medium))
                    .tracking(1.2)
                    .foregroundStyle(.white.opacity(0.7))
            }

            Spacer()

            Image(systemName: "person.crop.circle")
                .font(.system(size: 23))
                .foregroundStyle(.white.opacity(0.8))
        }
        .padding(.vertical, 12)
    }

    private var energyCore: some View {
        ZStack {
            ForEach(0..<3) { index in
                Circle()
                    .stroke(blue.opacity(0.16 - Double(index) * 0.035), lineWidth: 1)
                    .frame(
                        width: CGFloat(190 + index * 35),
                        height: CGFloat(190 + index * 35)
                    )
                    .scaleEffect(pulse ? 1.08 : 0.94)
                    .animation(
                        .easeInOut(duration: 2.5 + Double(index))
                            .repeatForever(autoreverses: true),
                        value: pulse
                    )
            }

            Circle()
                .fill(
                    RadialGradient(
                        colors: [
                            Color.white.opacity(0.95),
                            blue,
                            Color(red: 0.02, green: 0.19, blue: 0.43),
                            .clear
                        ],
                        center: .center,
                        startRadius: 2,
                        endRadius: 95
                    )
                )
                .frame(width: 170, height: 170)
                .blur(radius: 2)

            Circle()
                .stroke(.white.opacity(0.35), lineWidth: 1)
                .frame(width: 125, height: 125)
                .blur(radius: 1)

            Circle()
                .fill(blue.opacity(0.22))
                .frame(width: 210, height: 210)
                .blur(radius: 35)
        }
        .onAppear {
            pulse = true
        }
    }

    private var inputPanel: some View {
        HStack(spacing: 12) {
            Image(systemName: "plus")
                .font(.system(size: 19))
                .foregroundStyle(.white.opacity(0.65))

            TextField("Спросите что-нибудь...", text: $message)
                .font(.system(size: 15))
                .foregroundStyle(.white)
                .tint(blue)

            Button {
                isListening.toggle()
            } label: {
                Image(systemName: isListening ? "waveform" : "mic")
                    .font(.system(size: 19))
                    .foregroundStyle(isListening ? blue : .white)
            }

            Button {
                message = ""
            } label: {
                Image(systemName: "arrow.up")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(.white)
                    .frame(width: 36, height: 36)
                    .background(blue, in: Circle())
            }
        }
        .padding(.horizontal, 15)
        .padding(.vertical, 10)
        .background(.white.opacity(0.07), in: RoundedRectangle(cornerRadius: 22))
        .overlay {
            RoundedRectangle(cornerRadius: 22)
                .stroke(.white.opacity(0.12), lineWidth: 1)
        }
    }
}
