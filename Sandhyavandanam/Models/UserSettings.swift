import Foundation
import Combine

enum Sect: String, CaseIterable, Identifiable {
    case smartha = "Smartha"
    case vaishnavaVadakalai = "Vaishnava (Vadakalai)"
    case vaishnavaThenkalai = "Vaishnava (Thenkalai)"
    case madhva = "Madhva"
    
    var id: String { rawValue }
    
    var suffix: String {
        switch self {
        case .smartha: return "śarmā" // Sharma
        case .vaishnavaVadakalai, .vaishnavaThenkalai: return "dāsaḥ" // Dasaha
        case .madhva: return "śarmā"
        }
    }
    
    var suffixDevanagari: String {
        switch self {
        case .smartha: return "शर्मा"
        case .vaishnavaVadakalai, .vaishnavaThenkalai: return "दासः"
        case .madhva: return "शर्मा"
        }
    }
}

enum Veda: String, CaseIterable, Identifiable {
    case yajur = "Krishna Yajur Veda"
    case rig = "Rig Veda"
    case sama = "Sama Veda"
    
    var id: String { rawValue }
    
    var shakha: String {
        switch self {
        case .yajur: return "Yajus-śākhādhyāyī"
        case .rig: return "R̥g-śākhādhyāyī"
        case .sama: return "Sāma-śākhādhyāyī"
        }
    }
    
    var shakhaDevanagari: String {
        switch self {
        case .yajur: return "यजुःशाखाध्यायी"
        case .rig: return "ऋक्शाखाध्यायी"
        case .sama: return "सामशाखाध्यायी"
        }
    }
}

enum Sutra: String, CaseIterable, Identifiable {
    case apastamba = "Apastamba"
    case bodhayana = "Bodhayana"
    case ashvalayana = "Ashvalayana"
    case katyayana = "Katyayana"
    case drahyayana = "Drahyayana"
    
    var id: String { rawValue }
    
    var nameDevanagari: String {
        switch self {
        case .apastamba: return "आपस्तम्ब"
        case .bodhayana: return "बोधायन"
        case .ashvalayana: return "आश्वलायन"
        case .katyayana: return "कात्यायन"
        case .drahyayana: return "द्राह्यायण"
        }
    }
}

enum Gotra: String, CaseIterable, Identifiable {
    case bharadwaja = "Bharadwaja"
    case kashyapa = "Kashyapa"
    case harita = "Harita"
    case vasishta = "Vasishta"
    case gautama = "Gautama"
    case vishwamitra = "Vishwamitra"
    case srivatsa = "Srivatsa"
    case kaundinya = "Kaundinya"
    case atri = "Atri"
    
    var id: String { rawValue }
    
    var pravaraRishis: String {
        switch self {
        case .bharadwaja: return "Āṅgirasa, Bārhaspatya, Bhāradvāja"
        case .kashyapa: return "Kāśyapa, Āvatsāra, Naidhruva"
        case .harita: return "Āṅgirasa, Ambarīṣa, Yavanāśva"
        case .vasishta: return "Vāsiṣṭha, Indrapramada, Ābharadvasu"
        case .gautama: return "Āṅgirasa, Āyāsya, Gautama"
        case .vishwamitra: return "Vaiśvāmitra, Devarāta, Audala"
        case .srivatsa: return "Bhārgava, Cyāvana, Āpnavāna, Aurva, Jāmadagnya"
        case .kaundinya: return "Vāsiṣṭha, Maitrāvaruṇa, Kauṇḍinya"
        case .atri: return "Ātreya, Ārcanānasa, Śyāvāśva"
        }
    }
    
    var pravaraRishisDevanagari: String {
        switch self {
        case .bharadwaja: return "आङ्गिरस, बार्हस्पत्य, भारद्वाज"
        case .kashyapa: return "काश्यप, आवत्सार, नैध्रुव"
        case .harita: return "आङ्गिरस, अम्बरीष, यौवनाश्व"
        case .vasishta: return "वासिष्ठ, इन्द्रप्रमद, आभरद्वसु"
        case .gautama: return "आङ्गिरस, आयास्य, गौतम"
        case .vishwamitra: return "वैश्वामित्र, देवरात, औदल"
        case .srivatsa: return "भार्गव, च्यवान, आप्नवान, और्व, जामदग्न्य"
        case .kaundinya: return "वासिष्ठ, मैत्रावरुण, कौण्डिन्य"
        case .atri: return "आत्रेय, आर्चनानस, श्यावाश्व"
        }
    }
    
    var rishiCountWord: String {
        switch self {
        case .srivatsa: return "pañca-ārṣeya" // 5 rishis
        case .vasishta, .kashyapa, .bharadwaja, .harita, .gautama, .vishwamitra, .kaundinya, .atri: return "traya-ārṣeya" // 3 rishis
        }
    }
    
    var rishiCountWordDevanagari: String {
        switch self {
        case .srivatsa: return "पञ्चार्षेय"
        default: return "त्रयार्षेय"
        }
    }
    
    var nameDevanagari: String {
        switch self {
        case .bharadwaja: return "भारद्वाज"
        case .kashyapa: return "काश्यप"
        case .harita: return "हारीत"
        case .vasishta: return "वासिष्ठ"
        case .gautama: return "गौतम"
        case .vishwamitra: return "विश्वामित्र"
        case .srivatsa: return "श्रीवत्स"
        case .kaundinya: return "कौण्डिन्य"
        case .atri: return "अत्रेय"
        }
    }
}

class UserSettings: ObservableObject {
    @Published var name: String {
        didSet { UserDefaults.standard.set(name, forKey: "user_name") }
    }
    
    @Published var sect: Sect {
        didSet { UserDefaults.standard.set(sect.rawValue, forKey: "user_sect") }
    }
    
    @Published var veda: Veda {
        didSet { UserDefaults.standard.set(veda.rawValue, forKey: "user_veda") }
    }
    
    @Published var sutra: Sutra {
        didSet { UserDefaults.standard.set(sutra.rawValue, forKey: "user_sutra") }
    }
    
    @Published var gotra: Gotra {
        didSet { UserDefaults.standard.set(gotra.rawValue, forKey: "user_gotra") }
    }
    
    @Published var completedSessionsCount: Int {
        didSet { UserDefaults.standard.set(completedSessionsCount, forKey: "completed_sessions_count") }
    }
    
    @Published var lastCompletedDateString: String? {
        didSet { UserDefaults.standard.set(lastCompletedDateString, forKey: "last_completed_date") }
    }
    
    init() {
        self.name = UserDefaults.standard.string(forKey: "user_name") ?? "Rāmachandran"
        
        let savedSect = UserDefaults.standard.string(forKey: "user_sect") ?? Sect.smartha.rawValue
        self.sect = Sect(rawValue: savedSect) ?? .smartha
        
        let savedVeda = UserDefaults.standard.string(forKey: "user_veda") ?? Veda.yajur.rawValue
        self.veda = Veda(rawValue: savedVeda) ?? .yajur
        
        let savedSutra = UserDefaults.standard.string(forKey: "user_sutra") ?? Sutra.apastamba.rawValue
        self.sutra = Sutra(rawValue: savedSutra) ?? .apastamba
        
        let savedGotra = UserDefaults.standard.string(forKey: "user_gotra") ?? Gotra.kashyapa.rawValue
        self.gotra = Gotra(rawValue: savedGotra) ?? .kashyapa
        
        self.completedSessionsCount = UserDefaults.standard.integer(forKey: "completed_sessions_count")
        self.lastCompletedDateString = UserDefaults.standard.string(forKey: "last_completed_date")
    }
    
    // Dynamic Abhivadanam generator in English transliteration (IAST)
    var abhivadanamTransliteration: String {
        let pravaras = gotra.pravaraRishis
        let count = gotra.rishiCountWord
        let gotraName = gotra.rawValue
        let sutraName = sutra.rawValue
        let vedaShakha = veda.shakha
        let nameSuffix = sect.suffix
        
        return "Abhivādaye \(pravaras) \(count) pravarānvita \(gotraName) gotraḥ \(sutraName) sūtraḥ \(vedaShakha) \(name) \(nameSuffix) nāmā aham asmi bhoḥ."
    }
    
    // Dynamic Abhivadanam generator in Sanskrit (Devanagari)
    var abhivadanamDevanagari: String {
        let pravaras = gotra.pravaraRishisDevanagari
        let count = gotra.rishiCountWordDevanagari
        let gotraName = gotra.nameDevanagari
        let sutraName = sutra.nameDevanagari
        let vedaShakha = veda.shakhaDevanagari
        let nameSuffix = sect.suffixDevanagari
        
        return "अभिवादये \(pravaras) \(count) प्रवरान्वित \(gotraName) गोत्रः \(sutraName) सूत्रः \(vedaShakha) \(name) \(nameSuffix) नामा अहम् अस्मि भोः।"
    }
    
    func incrementStreak() {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        let todayStr = formatter.string(from: Date())
        
        if lastCompletedDateString != todayStr {
            completedSessionsCount += 1
            lastCompletedDateString = todayStr
        }
    }
}
