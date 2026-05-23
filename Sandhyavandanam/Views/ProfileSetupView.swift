import SwiftUI

struct ProfileSetupView: View {
    @EnvironmentObject var settings: UserSettings
    @Environment(\.dismiss) var dismiss
    @State private var copiedTransliteration = false
    @State private var copiedSanskrit = false
    
    var body: some View {
        NavigationView {
            ZStack {
                Theme.backgroundGradient
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 24) {
                        // Profile Inputs
                        VStack(spacing: 16) {
                            Text("Lineage & Sect Settings")
                                .font(.system(.headline, design: .serif))
                                .foregroundColor(Theme.gold)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(.horizontal, 4)
                            
                            VStack(spacing: 12) {
                                // Name Input
                                inputField(title: "Vedic Name") {
                                    TextField("Enter your name (e.g. Rāmachandran)", text: $settings.name)
                                        .foregroundColor(Theme.textLight)
                                        .autocorrectionDisabled()
                                }
                                
                                // Sect Selector
                                dropdownSelector(title: "Sect / Sampradaya", selection: $settings.sect, options: Sect.allCases)
                                
                                // Veda Selector
                                dropdownSelector(title: "Veda Shakha", selection: $settings.veda, options: Veda.allCases)
                                
                                // Sutra Selector
                                dropdownSelector(title: "Grihya Sutra", selection: $settings.sutra, options: Sutra.allCases)
                                
                                // Gotra Selector
                                dropdownSelector(title: "Gotra", selection: $settings.gotra, options: Gotra.allCases)
                            }
                            .padding(.all, 16)
                            .glassmorphicCard()
                        }
                        
                        // Dynamic Abhivadanam Script Card
                        VStack(spacing: 16) {
                            Text("Your Personalized Abhivādanam")
                                .font(.system(.headline, design: .serif))
                                .foregroundColor(Theme.gold)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(.horizontal, 4)
                            
                            VStack(spacing: 20) {
                                // Sanskrit
                                scriptDisplayCard(
                                    title: "DEVANAGARI SANSKRIT",
                                    text: settings.abhivadanamDevanagari,
                                    isCopied: $copiedSanskrit,
                                    copyAction: {
                                        UIPasteboard.general.string = settings.abhivadanamDevanagari
                                        triggerCopyNotification(forSanskrit: true)
                                    }
                                )
                                
                                Divider()
                                    .background(Theme.textMuted.opacity(0.2))
                                
                                // Transliteration
                                scriptDisplayCard(
                                    title: "IAST ROMANIZATION",
                                    text: settings.abhivadanamTransliteration,
                                    isCopied: $copiedTransliteration,
                                    copyAction: {
                                        UIPasteboard.general.string = settings.abhivadanamTransliteration
                                        triggerCopyNotification(forSanskrit: false)
                                    }
                                )
                            }
                            .padding(.all, 20)
                            .glassmorphicCard()
                        }
                        
                        // Ritual Instructions
                        VStack(alignment: .leading, spacing: 12) {
                            Text("How to perform Abhivādanam")
                                .font(.system(.headline, design: .serif))
                                .foregroundColor(Theme.gold)
                            
                            VStack(alignment: .leading, spacing: 10) {
                                instructionRow(num: "1", text: "Cross your arms at your chest: your right hand goes to your right ear, and left hand to your left ear.")
                                instructionRow(num: "2", text: "Bend forward slowly from the waist as you chant the Sanskrit script above.")
                                instructionRow(num: "3", text: "Say 'bhoḥ' at the end, then release your hands to touch the ground near the feet of the elder or towards the deity.")
                                instructionRow(num: "4", text: "Touch your chest, then raise your hands to your head to complete the salutation.")
                            }
                            .padding(.all, 16)
                            .glassmorphicCard()
                        }
                        
                        Spacer(minLength: 40)
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 20)
                }
            }
            .navigationTitle("Configure Profile")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                    .foregroundColor(Theme.saffron)
                    .fontWeight(.bold)
                }
            }
        }
    }
    
    private func inputField<Content: View>(title: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.caption)
                .fontWeight(.bold)
                .foregroundColor(Theme.textMuted)
            
            content()
                .padding(.all, 12)
                .background(Color.black.opacity(0.2))
                .cornerRadius(8)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.white.opacity(0.1), lineWidth: 1)
                )
        }
    }
    
    private func dropdownSelector<T: RawRepresentable & CaseIterable & Hashable & Identifiable>(
        title: String,
        selection: Binding<T>,
        options: [T]
    ) -> some View where T.RawValue == String, T.ID == String {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.caption)
                .fontWeight(.bold)
                .foregroundColor(Theme.textMuted)
            
            Picker(title, selection: selection) {
                ForEach(options) { option in
                    Text(option.rawValue).tag(option)
                }
            }
            .pickerStyle(.menu)
            .accentColor(Theme.saffron)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.all, 6)
            .background(Color.black.opacity(0.2))
            .cornerRadius(8)
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(Color.white.opacity(0.1), lineWidth: 1)
            )
        }
    }
    
    private func scriptDisplayCard(title: String, text: String, isCopied: Binding<Bool>, copyAction: @escaping () -> Void) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text(title)
                    .font(.system(size: 11, weight: .bold))
                    .foregroundColor(Theme.gold)
                    .tracking(1)
                
                Spacer()
                
                Button(action: copyAction) {
                    HStack(spacing: 4) {
                        Image(systemName: isCopied.wrappedValue ? "checkmark" : "doc.on.doc")
                        Text(isCopied.wrappedValue ? "Copied" : "Copy")
                    }
                    .font(.system(size: 11, weight: .bold))
                    .foregroundColor(isCopied.wrappedValue ? .green : Theme.saffron)
                }
            }
            
            Text(text)
                .font(.system(.body, design: .serif))
                .foregroundColor(Theme.textLight)
                .lineSpacing(4)
                .frame(maxWidth: .infinity, alignment: .leading)
                .multilineTextAlignment(.leading)
        }
    }
    
    private func instructionRow(num: String, text: String) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Text(num)
                .font(.system(.body, design: .serif))
                .fontWeight(.bold)
                .foregroundColor(Theme.saffron)
                .frame(width: 24, height: 24)
                .background(Color.white.opacity(0.06))
                .clipShape(Circle())
            
            Text(text)
                .font(.caption)
                .foregroundColor(Theme.textLight)
                .fixedSize(horizontal: false, vertical: true)
                .lineSpacing(2)
        }
    }
    
    private func triggerCopyNotification(forSanskrit: Bool) {
        if forSanskrit {
            copiedSanskrit = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                copiedSanskrit = false
            }
        } else {
            copiedTransliteration = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                copiedTransliteration = false
            }
        }
    }
}
