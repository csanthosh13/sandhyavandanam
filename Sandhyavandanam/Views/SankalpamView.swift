import SwiftUI

struct SankalpamView: View {
    @EnvironmentObject var settings: UserSettings
    @Environment(\.dismiss) var dismiss
    
    // Panchangam States (Defaults initialized to current 2026-05 values)
    @State private var selectedYear = "Krodhi (क्रोधि)"
    @State private var selectedAyana = "Uttarayana (उत्तरायण)"
    @State private var selectedRitu = "Grishma (ग्रीष्म - Summer)"
    @State private var selectedMasa = "Vaishakha (वैशाख)"
    @State private var selectedPaksha = "Shukla (शुक्ल - Waxing)"
    @State private var selectedTithi = "Prathama (प्रथमा)"
    @State private var selectedNakshatra = "Ashwini (अश्विनी)"
    @State private var selectedVara = ""
    @State private var selectedVaraDevanagari = ""
    
    @State private var copiedTransliteration = false
    @State private var copiedSanskrit = false
    
    // Lists
    let years = ["Prabhava", "Vibhava", "Shukla", "Pramodoota", "Prajapati", "Angirasa", "Shrimukha", "Bhava", "Yuva", "Dhatri", "Ishvara", "Bahudhanya", "Pramathi", "Vikrama", "Vrishapraja", "Chitrabanu", "Subhanu", "Tarana", "Parthiva", "Vyaya", "Sarvajit", "Sarvadhari", "Virodhikrit", "Vikriti", "Khara", "Nandana", "Vijaya", "Jaya", "Manmatha", "Durmukhi", "Hevilambi", "Vilambi", "Vikari", "Sharvari", "Plava", "Shubhakrit", "Sobhakrit", "Krodhi", "Vishvavasu", "Paridhavi", "Pramadicha", "Ananda", "Rakshasa", "Nala", "Pingala", "Kalayukti", "Siddharthin", "Raudri", "Durmati", "Dundubhi", "Rudhirodgari", "Raktakshi", "Krodhana", "Akshaya"]
    
    let ayanas = ["Uttarayana (उत्तरायण)", "Dakshinayana (दक्षिणायन)"]
    let ritus = ["Vasanta (वसन्त - Spring)", "Grishma (ग्रीष्म - Summer)", "Varsha (वर्ष - Monsoon)", "Sharad (शरद - Autumn)", "Hemanta (हेमन्त - Pre-winter)", "Shishira (शिशिर - Winter)"]
    let masas = ["Chaitra (चैत्र)", "Vaishakha (वैशाख)", "Jyeshtha (ज्येष्ठ)", "Ashadha (आषाढ)", "Shravana (श्रावण)", "Bhadrapada (भाद्रपद)", "Ashvina (अश्विन)", "Kartika (कार्तिक)", "Margashirsha (मार्गशीर्ष)", "Pausha (पौष)", "Magha (माघ)", "Phalguna (फाल्गुन)"]
    let pakshas = ["Shukla (शुक्ल - Waxing)", "Krishna (कृष्ण - Waning)"]
    let tithis = ["Prathama (प्रथमा)", "Dwitiya (द्वितीया)", "Tritiya (तृतीया)", "Chaturthi (चतुर्थी)", "Panchami (पञ्चमी)", "Shashthi (षष्ठी)", "Saptami (सप्तमी)", "Ashtami (अष्टमी)", "Navami (नवमी)", "Dashami (दशमी)", "Ekadashi (एकादशी)", "Dwadashi (द्वादशी)", "Trayodashi (त्रयोदशी)", "Chaturdashi (चतुर्दशी)", "Paurnami (पौर्णिमा - Full Moon)", "Amavasya (अमावास्या - New Moon)"]
    let nakshatras = ["Ashwini (अश्विनी)", "Bharani (भरणी)", "Krittika (कृत्तिका)", "Rohini (रोहिणी)", "Mrigashirsha (मृगशिर्ष)", "Ardra (आर्द्रा)", "Punarvasu (पुनर्वसु)", "Pushya (पुष्य)", "Ashlesha (आश्लेषा)", "Magha (मघा)", "Purva Phalguni (पूर्वाफाल्गुनी)", "Uttara Phalguni (उत्तराफाल्गुनी)", "Hasta (हस्त)", "Chitra (चित्रा)", "Swati (स्वाती)", "Vishakha (विशाखा)", "Anuradha (अनुराधा)", "Jyeshtha (ज्येष्ठा)", "Mula (मूला)", "Purva Ashadha (पूर्वाषाढा)", "Uttara Ashadha (उत्तराषाढा)", "Shravana (श्रवण)", "Dhanishta (धनिष्ठा)", "Shatabhisha (शतभिषा)", "Purva Bhadrapada (पूर्वाभाद्रपदा)", "Uttara Bhadrapada (उत्तराभाद्रपदा)", "Revati (रेवती)"]

    var body: some View {
        NavigationView {
            ZStack {
                Theme.backgroundGradient
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 24) {
                        // Panchangam Selectors
                        VStack(spacing: 16) {
                            Text("Panchāṅgam Parameters")
                                .font(.system(.headline, design: .serif))
                                .foregroundColor(Theme.gold)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(.horizontal, 4)
                            
                            VStack(spacing: 12) {
                                selectorRow(title: "Year (Samvatsara)", selection: $selectedYear, options: years)
                                selectorRow(title: "Ayana (Sun Run)", selection: $selectedAyana, options: ayanas)
                                selectorRow(title: "Ritu (Season)", selection: $selectedRitu, options: ritus)
                                selectorRow(title: "Masa (Month)", selection: $selectedMasa, options: masas)
                                selectorRow(title: "Paksha (Fortnight)", selection: $selectedPaksha, options: pakshas)
                                selectorRow(title: "Tithi (Lunar Day)", selection: $selectedTithi, options: tithis)
                                selectorRow(title: "Nakshatra (Star)", selection: $selectedNakshatra, options: nakshatras)
                            }
                            .padding(.all, 16)
                            .glassmorphicCard()
                        }
                        
                        // Compiled Sankalpam Card
                        VStack(spacing: 16) {
                            Text("Compiled Sankalpa Mantra")
                                .font(.system(.headline, design: .serif))
                                .foregroundColor(Theme.gold)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(.horizontal, 4)
                            
                            VStack(spacing: 20) {
                                scriptDisplayCard(
                                    title: "SANSKRIT DEVANAGARI",
                                    text: compiledSanskritText,
                                    isCopied: $copiedSanskrit,
                                    compactOneLine: true,
                                    copyAction: {
                                        UIPasteboard.general.string = compiledSanskritText
                                        copiedSanskrit = true
                                        DispatchQueue.main.asyncAfter(deadline: .now() + 2) { copiedSanskrit = false }
                                    }
                                )
                                
                                Divider()
                                    .background(Theme.textMuted.opacity(0.2))
                                
                                scriptDisplayCard(
                                    title: "IAST ROMANIZATION",
                                    text: compiledTranslitText,
                                    isCopied: $copiedTransliteration,
                                    compactOneLine: true,
                                    copyAction: {
                                        UIPasteboard.general.string = compiledTranslitText
                                        copiedTransliteration = true
                                        DispatchQueue.main.asyncAfter(deadline: .now() + 2) { copiedTransliteration = false }
                                    }
                                )
                            }
                            .padding(.all, 20)
                            .glassmorphicCard()
                        }
                        
                        Spacer(minLength: 40)
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 20)
                }
            }
            .navigationTitle("Sankalpa Compiler")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Close") {
                        dismiss()
                    }
                    .foregroundColor(Theme.saffron)
                    .fontWeight(.bold)
                }
            }
            .onAppear {
                calculateVara()
            }
        }
    }
    
    private func selectorRow(title: String, selection: Binding<String>, options: [String]) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.caption)
                .fontWeight(.bold)
                .foregroundColor(Theme.textMuted)
            
            Picker(title, selection: selection) {
                ForEach(options, id: \.self) { option in
                    Text(option).tag(option)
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
    
    private func scriptDisplayCard(title: String, text: String, isCopied: Binding<Bool>, compactOneLine: Bool = false, copyAction: @escaping () -> Void) -> some View {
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
                .font(.system(size: compactOneLine ? 11 : 15, weight: .regular, design: .serif))
                .foregroundColor(Theme.textLight)
                .lineSpacing(compactOneLine ? 0 : 6)
                .frame(maxWidth: .infinity, alignment: .leading)
                .multilineTextAlignment(.leading)
                .lineLimit(compactOneLine ? 1 : nil)
                .minimumScaleFactor(compactOneLine ? 0.18 : 1.0)
                .allowsTightening(compactOneLine)
                .fixedSize(horizontal: false, vertical: !compactOneLine)
        }
    }
    
    private func calculateVara() {
        let weekday = Calendar.current.component(.weekday, from: Date())
        switch weekday {
        case 1:
            selectedVara = "Bhānuvāsara"
            selectedVaraDevanagari = "भानुवासर"
        case 2:
            selectedVara = "Induvāsara"
            selectedVaraDevanagari = "इन्दुवासर"
        case 3:
            selectedVara = "Bhaumavāsara"
            selectedVaraDevanagari = "भौमवासर"
        case 4:
            selectedVara = "Saumyavāsara"
            selectedVaraDevanagari = "सौम्यवासर"
        case 5:
            selectedVara = "Guruvāsara"
            selectedVaraDevanagari = "गुरुवासर"
        case 6:
            selectedVara = "Bhr̥guvāsara"
            selectedVaraDevanagari = "भृगुवासर"
        case 7:
            selectedVara = "Sthiravāsara"
            selectedVaraDevanagari = "स्थिरवासर"
        default:
            selectedVara = "Induvāsara"
            selectedVaraDevanagari = "इन्दुवासर"
        }
    }
    
    // Clean extractors to get the Sanskrit base word out of display names like "Krodhi (क्रोधि)"
    private func clean(_ fullStr: String, isSanskrit: Bool) -> String {
        let components = fullStr.components(separatedBy: " ")
        if components.count >= 2 {
            if isSanskrit {
                let sans = components[1].replacingOccurrences(of: "(", with: "").replacingOccurrences(of: ")", with: "")
                return sans
            } else {
                return components[0]
            }
        }
        return fullStr
    }
    
    var compiledSanskritText: String {
        let yearSan = clean(selectedYear, isSanskrit: true)
        let ayanaSan = clean(selectedAyana, isSanskrit: true)
        let rituSan = clean(selectedRitu, isSanskrit: true)
        let masaSan = clean(selectedMasa, isSanskrit: true)
        let pakshaSan = clean(selectedPaksha, isSanskrit: true)
        let tithiSan = clean(selectedTithi, isSanskrit: true)
        let nakshatraSan = clean(selectedNakshatra, isSanskrit: true)
        
        return "ॐ भूरादि सप्तव्याहृतीनां महावामदेव ऋषिः गायत्र्युष्णिगनुष्टुब्बृहतीपङ्क्तित्रिष्टुब्जगत्यश्छन्दांसि अग्निवायुसूर्यरुद्रवरुणेन्द्रविश्वेदेवा देवताः प्राणायामे विनियोगः।\n\nममोपात्त समस्त दुरितक्षयद्वारा श्रीपरमेश्वरप्रीत्यर्थं द्वितीये परार्धे श्वेतवराहकल्पे वैवस्वतमन्वन्तरे अष्टाविंशतितमे कलियुगे प्रथमे पादे जम्बूद्वीपे भारतवर्षे भरतखण्डे मेरोः दक्षिणे पार्श्वे शकाब्दे अस्मिन् वर्तमाने व्यावहारिक प्रभवादि षष्टि संवत्सरणाम् मध्ये \(yearSan) संवत्सरे, \(ayanaSan)ायने, \(rituSan) ऋतौ, \(masaSan) मासे, \(pakshaSan) पक्षे, \(tithiSan) तिथौ, \(selectedVaraDevanagari) युक्तायाम्, \(nakshatraSan) नक्षत्र युक्तायाम्, शुभयोग शुभकरण सकलविशेषण विशिष्टायां अस्यां \(tithiSan) तिथौ प्रातः (or माध्याह्निक / सायं) सन्ध्यावन्दनं करिष्ये।"
    }
    
    var compiledTranslitText: String {
        let yearEng = clean(selectedYear, isSanskrit: false)
        let ayanaEng = clean(selectedAyana, isSanskrit: false)
        let rituEng = clean(selectedRitu, isSanskrit: false)
        let masaEng = clean(selectedMasa, isSanskrit: false)
        let pakshaEng = clean(selectedPaksha, isSanskrit: false)
        let tithiEng = clean(selectedTithi, isSanskrit: false)
        let nakshatraEng = clean(selectedNakshatra, isSanskrit: false)
        
        return "Om bhūrādi saptavyāhr̥tīnāṃ mahāvāmadeva r̥ṣiḥ gāyatryuṣṇiganuṣṭub-br̥hatī-paṅkti-triṣṭub-jagatyas-chandāṃsi agni-vāyu-sūrya-rudra-varuṇendra-viśvedevā devatāḥ prāṇāyāme viniyogaḥ.\n\nMamōpatta-samasta-duritakṣayadvārā śrī-parameśvara-prītyarthaṃ dvitīye parārdhe śvētavarāhakalpē vaivasvatamanvantarē aṣṭāviṃśatitamē kaliyugē prathamē pādē jambūdvīpē bhāratavarṣē bharatakhaṇḍē mērōḥ dakṣiṇē pārśvē śakābdē asmin vartamānē vyāvahārikē prabhavādi ṣaṣṭi saṃvatsarāṇam madhyē \(yearEng) saṃvatsarē, \(ayanaEng)āyanē, \(rituEng) r̥tāu, \(selectedMasa.components(separatedBy: " ")[0]) māsē, \(pakshaEng) pakṣē, \(tithiEng) tithāu, \(selectedVara) yuktāyām, \(nakshatraEng) nakṣatra yuktāyām, śubhayōga śubhakarana sakalaviśēṣaṇa viśiṣṭāyāṃ asyāṃ \(tithiEng) tithāu prātaḥ (or mādhyāhnika / sāyaṃ) sandhyāvandanam kariṣye."
    }
}
