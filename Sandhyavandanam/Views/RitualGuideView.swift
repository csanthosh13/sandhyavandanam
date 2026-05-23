import SwiftUI
import AVFoundation
import UIKit

struct RitualGuideView: View {
    let timeOfDay: TimeOfDay
    @EnvironmentObject var settings: UserSettings
    @Environment(\.dismiss) var dismiss
    @State private var currentStepIndex = 0
    @State private var steps: [RitualStep] = []
    @State private var showCompleteScreen = false
    @StateObject private var audioManager = RitualAudioManager()
    
    var body: some View {
        ZStack {
            Theme.backgroundGradient
                .ignoresSafeArea()
            
            if showCompleteScreen {
                completionView
            } else if !steps.isEmpty {
                VStack(spacing: 16) {
                    // Header with dismiss
                    headerView
                    
                    // Stepper / Progress Bar
                    progressBar
                    
                    // Step Content Card
                    ScrollView(showsIndicators: false) {
                        VStack(spacing: 20) {
                            stepMainCard
                            
                            instructionsCard
                            
                            audioCard
                        }
                        .padding(.bottom, 24)
                    }
                    
                    // Bottom Navigation Buttons
                    navigationControls
                }
                .padding(.horizontal, 20)
            } else {
                ProgressView()
                    .tint(Theme.saffron)
            }
        }
        .navigationBarHidden(true)
        .onAppear {
            steps = SandhyaData.getSteps(for: timeOfDay, settings: settings)
        }
        .onDisappear {
            audioManager.stop()
        }
    }
    
    private var headerView: some View {
        HStack {
            Button(action: { dismiss() }) {
                HStack(spacing: 6) {
                    Image(systemName: "chevron.left")
                    Text("Exit")
                }
                .foregroundColor(Theme.saffron)
                .fontWeight(.bold)
            }
            Spacer()
            
            Text(timeOfDay.displayName)
                .font(.system(.subheadline, design: .serif))
                .fontWeight(.bold)
                .foregroundColor(Theme.textMuted)
            
            Spacer()
            
            // Spacer to balance the "Exit" button
            Text("Exit")
                .fontWeight(.bold)
                .foregroundColor(.clear)
                .accessibilityHidden(true)
        }
        .padding(.vertical, 10)
    }
    
    private var progressBar: some View {
        VStack(spacing: 6) {
            ProgressView(value: Double(currentStepIndex), total: Double(steps.count - 1))
                .tint(Theme.saffron)
                .background(Color.white.opacity(0.1))
                .scaleEffect(x: 1, y: 1.5, anchor: .center)
                .cornerRadius(4)
            
            HStack {
                Text("Step \(currentStepIndex + 1) of \(steps.count)")
                    .font(.caption)
                    .foregroundColor(Theme.textMuted)
                Spacer()
                Text(steps[currentStepIndex].title.replacingOccurrences(of: #"^\d+\.\s*"#, with: "", options: .regularExpression))
                    .font(.caption)
                    .fontWeight(.bold)
                    .foregroundColor(Theme.gold)
            }
        }
    }
    
    private var stepMainCard: some View {
        VStack(spacing: 18) {
            // Visual Gesture Image
            ritualIllustration(for: steps[currentStepIndex])
            .frame(height: 180)
            
            // Sanskrit Mantra Text
            VStack(spacing: 12) {
                Text("MANTRA")
                    .font(.system(size: 10, weight: .bold))
                    .foregroundColor(Theme.gold)
                    .tracking(2)
                
                Text(steps[currentStepIndex].sanskritMantra)
                    .font(.system(size: 20, weight: .semibold, design: .serif))
                    .foregroundColor(Theme.textLight)
                    .multilineTextAlignment(.center)
                    .lineSpacing(6)
                    .padding(.horizontal, 8)
            }
            
            Divider()
                .background(Color.white.opacity(0.08))
            
            // Transliteration
            VStack(spacing: 6) {
                Text("TRANSLITERATION")
                    .font(.system(size: 10, weight: .bold))
                    .foregroundColor(Theme.gold)
                    .tracking(2)
                
                Text(steps[currentStepIndex].transliteration)
                    .font(.system(.body, design: .serif))
                    .foregroundColor(Theme.textMuted)
                    .multilineTextAlignment(.center)
                    .lineSpacing(4)
                    .padding(.horizontal, 8)
            }
        }
        .padding(.all, 20)
        .glassmorphicCard()
    }
    
    private var instructionsCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "hand.point.up.left.fill")
                    .foregroundColor(Theme.saffron)
                Text("Action & Meaning")
                    .font(.system(.headline, design: .serif))
                    .foregroundColor(Theme.textLight)
            }
            
            // Step-by-step physical actions
            ForEach(0..<steps[currentStepIndex].instructions.count, id: \.self) { idx in
                HStack(alignment: .top, spacing: 10) {
                    Circle()
                        .fill(Theme.saffron)
                        .frame(width: 6, height: 6)
                        .offset(y: 6)
                    
                    Text(steps[currentStepIndex].instructions[idx])
                        .font(.footnote)
                        .foregroundColor(Theme.textLight.opacity(0.9))
                        .lineSpacing(2)
                }
            }
            
            Divider()
                .background(Color.white.opacity(0.08))
                .padding(.vertical, 4)
            
            // English translation
            VStack(alignment: .leading, spacing: 4) {
                Text("ENGLISH TRANSLATION")
                    .font(.system(size: 9, weight: .bold))
                    .foregroundColor(Theme.gold)
                    .tracking(1)
                
                Text(steps[currentStepIndex].translation)
                    .font(.footnote)
                    .italic()
                    .foregroundColor(Theme.textMuted)
                    .lineSpacing(3)
            }
        }
        .padding(.all, 18)
        .glassmorphicCard()
    }
    
    private var audioCard: some View {
        HStack(spacing: 16) {
            Button(action: toggleAudio) {
                Image(systemName: audioManager.isPlaying ? "pause.circle.fill" : "play.circle.fill")
                    .font(.system(size: 40))
                    .foregroundColor(Theme.saffron)
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text("Guide Chanting Audio")
                    .font(.subheadline)
                    .fontWeight(.bold)
                    .foregroundColor(Theme.textLight)
                
                Text(audioManager.isPlaying ? "Speaking the current step aloud..." : "Tap to hear a spoken guide in the simulator")
                    .font(.caption2)
                    .foregroundColor(Theme.textMuted)
            }
            
            Spacer()
        }
        .padding(.all, 14)
        .glassmorphicCard()
    }
    
    private var navigationControls: some View {
        HStack(spacing: 16) {
            // Back Button
            Button(action: previousStep) {
                HStack {
                    Image(systemName: "chevron.left")
                    Text("Back")
                }
                .foregroundColor(currentStepIndex > 0 ? Theme.saffron : Color.white.opacity(0.15))
                .padding(.vertical, 14)
                .frame(maxWidth: .infinity)
                .background(Color.white.opacity(0.05))
                .cornerRadius(12)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(currentStepIndex > 0 ? Theme.saffron.opacity(0.3) : Color.clear, lineWidth: 1)
                )
            }
            .disabled(currentStepIndex == 0)
            
            // Next Button
            Button(action: nextStep) {
                HStack {
                    Text(currentStepIndex == steps.count - 1 ? "Complete" : "Next")
                        .fontWeight(.bold)
                    Image(systemName: currentStepIndex == steps.count - 1 ? "checkmark" : "chevron.right")
                }
                .foregroundColor(Theme.templeDark)
                .padding(.vertical, 14)
                .frame(maxWidth: .infinity)
                .background(Theme.accentGradient)
                .cornerRadius(12)
                .shadow(color: Theme.saffron.opacity(0.3), radius: 8, x: 0, y: 4)
            }
        }
        .padding(.vertical, 12)
    }
    
    private var completionView: some View {
        VStack(spacing: 28) {
            Spacer()
            
            // Checkmark glowing seal
            ZStack {
                Circle()
                    .fill(Theme.gold.opacity(0.1))
                    .frame(width: 140, height: 140)
                
                Circle()
                    .fill(Theme.saffron.opacity(0.2))
                    .frame(width: 110, height: 110)
                
                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 72))
                    .foregroundColor(Theme.gold)
                    .shadow(color: Theme.gold.opacity(0.5), radius: 10)
            }
            
            VStack(spacing: 8) {
                Text("RITUAL COMPLETED")
                    .font(.system(size: 12, weight: .bold))
                    .foregroundColor(Theme.gold)
                    .tracking(3)
                
                Text("Dharmo Rakshati Rakshitah")
                    .font(.system(.title2, design: .serif))
                    .fontWeight(.bold)
                    .foregroundColor(Theme.textLight)
                
                Text("Dharma protects those who protect it.")
                    .font(.caption)
                    .italic()
                    .foregroundColor(Theme.textMuted)
            }
            .padding(.horizontal, 20)
            
            VStack(spacing: 12) {
                Text("Session logged successfully.")
                    .font(.subheadline)
                    .foregroundColor(Theme.textLight)
                
                HStack(spacing: 8) {
                    Image(systemName: "flame.fill")
                        .foregroundColor(Theme.saffron)
                    Text("Streak Incremented!")
                        .fontWeight(.bold)
                        .foregroundColor(Theme.gold)
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(Color.white.opacity(0.06))
                .cornerRadius(20)
            }
            .padding(.all, 20)
            .glassmorphicCard()
            .padding(.horizontal, 20)
            
            Spacer()
            
            Button(action: { dismiss() }) {
                Text("Return to Dashboard")
                    .font(.system(.headline, design: .serif))
                    .fontWeight(.bold)
                    .foregroundColor(Theme.templeDark)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(Theme.accentGradient)
                    .cornerRadius(12)
            }
            .padding(.horizontal, 40)
            .padding(.bottom, 30)
        }
    }
    
    // Actions
    private func nextStep() {
        triggerHaptic()
        audioManager.stop()
        if currentStepIndex < steps.count - 1 {
            withAnimation {
                currentStepIndex += 1
            }
        } else {
            // Ritual finished
            settings.incrementStreak()
            withAnimation {
                showCompleteScreen = true
            }
        }
    }
    
    private func previousStep() {
        triggerHaptic()
        audioManager.stop()
        if currentStepIndex > 0 {
            withAnimation {
                currentStepIndex -= 1
            }
        }
    }
    
    private func toggleAudio() {
        if audioManager.isPlaying {
            audioManager.stop()
        } else {
            audioManager.play(step: steps[currentStepIndex])
        }
    }
    
    private func triggerHaptic() {
        let generator = UIImpactFeedbackGenerator(style: .medium)
        generator.impactOccurred()
    }
    
    private func cleanGestureName(_ filename: String) -> String {
        filename
            .replacingOccurrences(of: "_gesture", with: "")
            .replacingOccurrences(of: "_mudra", with: "")
            .replacingOccurrences(of: "_", with: " ")
            .capitalized
    }

    @ViewBuilder
    private func ritualIllustration(for step: RitualStep) -> some View {
        let assetExists = UIImage(named: step.imageName) != nil

        ZStack {
            RoundedRectangle(cornerRadius: 12)
                .fill(
                    LinearGradient(
                        colors: [Color.black.opacity(0.42), Color.white.opacity(0.04)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
            
            if assetExists {
                Image(step.imageName)
                    .resizable()
                    .scaledToFit()
                    .padding(.vertical, 12)
                    .padding(.horizontal, 12)
            } else {
                GenericRitualIllustration(label: cleanGestureName(step.imageName))
                    .padding(.vertical, 10)
                    .padding(.horizontal, 10)
            }
            
            VStack {
                Spacer()
                Text("Gesture: " + cleanGestureName(step.imageName))
                    .font(.system(size: 10, weight: .bold))
                    .foregroundColor(Theme.textMuted)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.black.opacity(0.6))
                    .cornerRadius(6)
                    .padding(.bottom, 8)
            }
        }
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.white.opacity(0.08), lineWidth: 1)
        )
        .shadow(color: Color.black.opacity(0.3), radius: 8)
    }
}

final class RitualAudioManager: NSObject, ObservableObject, AVSpeechSynthesizerDelegate {
    @Published var isPlaying = false

    private let synthesizer = AVSpeechSynthesizer()

    override init() {
        super.init()
        synthesizer.delegate = self
    }

    func play(step: RitualStep) {
        stop()

        let spokenText = (step.audioName ?? step.transliteration)
            .folding(options: [.diacriticInsensitive, .widthInsensitive], locale: .current)
        let utterance = AVSpeechUtterance(string: spokenText)
        utterance.rate = AVSpeechUtteranceDefaultSpeechRate * 0.42
        utterance.pitchMultiplier = 1.0
        utterance.volume = 1.0
        utterance.preUtteranceDelay = 0.1
        utterance.postUtteranceDelay = 0.15
        utterance.voice = preferredIndianVoice()

        DispatchQueue.main.async {
            self.isPlaying = true
        }
        synthesizer.speak(utterance)
    }

    func stop() {
        if synthesizer.isSpeaking || synthesizer.isPaused {
            synthesizer.stopSpeaking(at: .immediate)
        }
        DispatchQueue.main.async {
            self.isPlaying = false
        }
    }

    func speechSynthesizer(_ synthesizer: AVSpeechSynthesizer, didFinish utterance: AVSpeechUtterance) {
        DispatchQueue.main.async {
            self.isPlaying = false
        }
    }

    func speechSynthesizer(_ synthesizer: AVSpeechSynthesizer, didCancel utterance: AVSpeechUtterance) {
        DispatchQueue.main.async {
            self.isPlaying = false
        }
    }

    private func preferredIndianVoice() -> AVSpeechSynthesisVoice? {
        let preferredLanguages = [
            "en-IN",
            "hi-IN",
            "ta-IN",
            "te-IN",
            "ml-IN",
            "kn-IN"
        ]

        for language in preferredLanguages {
            if let voice = AVSpeechSynthesisVoice(language: language) {
                return voice
            }
        }

        let voices = AVSpeechSynthesisVoice.speechVoices()
        if let voice = voices.first(where: { $0.language.lowercased().contains("-in") }) {
            return voice
        }

        return AVSpeechSynthesisVoice(language: "en-US")
    }
}

private struct GenericRitualIllustration: View {
    let label: String

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 18)
                .fill(
                    LinearGradient(
                        colors: [Theme.templeDarkSecondary, Theme.templeDark],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
            
            Circle()
                .fill(Theme.saffron.opacity(0.18))
                .frame(width: 120, height: 120)
            
            Image(systemName: "sparkles")
                .font(.system(size: 40, weight: .semibold))
                .foregroundColor(Theme.gold)
        }
        .overlay(
            Text(label)
                .font(.system(size: 11, weight: .bold, design: .serif))
                .foregroundColor(Theme.textLight)
                .padding(.horizontal, 10)
                .padding(.vertical, 4)
                .background(Color.black.opacity(0.35))
                .cornerRadius(8)
                .padding(.bottom, 14),
            alignment: .bottom
        )
    }
}
