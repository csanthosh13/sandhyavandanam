import Foundation

enum TimeOfDay: String, CaseIterable, Identifiable {
    case pratah = "Morning (Prātah)"
    case madhyahna = "Noon (Mādhyāhnika)"
    case sayah = "Evening (Sāyah)"
    
    var id: String { rawValue }
    
    var displayName: String {
        switch self {
        case .pratah: return "Morning (Prātah)"
        case .madhyahna: return "Noon (Mādhyāhnika)"
        case .sayah: return "Evening (Sāyah)"
        }
    }
    
    var iconName: String {
        switch self {
        case .pratah: return "sunrise.fill"
        case .madhyahna: return "sun.max.fill"
        case .sayah: return "sunset.fill"
        }
    }
    
    var bannerColors: [String] {
        switch self {
        case .pratah: return ["E06A3F", "E0A93F"] // Orange to Gold
        case .madhyahna: return ["E0A93F", "FFD700"] // Gold to Bright Yellow
        case .sayah: return ["8B0000", "E06A3F"] // Red to Saffron
        }
    }
}

struct SandhyaData {
    static func getSteps(for timeOfDay: TimeOfDay, settings: UserSettings) -> [RitualStep] {
        var steps: [RitualStep] = []
        
        let facingDirection = timeOfDay == .sayah ? "North" : "East"
        let facingDirectionArghya = timeOfDay == .sayah ? "West" : "East"
        
        // ═══════════════════════════════════════
        // PART I — SANDHYĀVANDANAM
        // ═══════════════════════════════════════
        
        // 1. Achamanam
        steps.append(RitualStep(
            title: "1. Ācamanam",
            sanskritMantra: "ॐ अच्युताय नमः। ॐ अनन्ताय नमः। ॐ गोविन्दाय नमः॥",
            transliteration: "Om Acyutāya namaḥ. Om Anantāya namaḥ. Om Govindāya namaḥ.",
            translation: "Salutations to the Imperishable (Acyuta), the Infinite (Ananta), and the Protector of the senses (Govinda).",
            instructions: [
                "Sit facing \(facingDirection) with a Pañcapātra of water and an Uddharaṇi (spoon).",
                "Sip a spoonful of water three times, once for each name: Acyuta, Ananta, Govinda.",
                "Then touch body parts with fingers while uttering the twelve Viṣṇu names:",
                "• Kēśava (केशव) — Right thumb → Right cheek",
                "• Nārāyaṇa (नारायण) — Right thumb → Left cheek",
                "• Mādhava (माधव) — Ring finger → Right eye",
                "• Gōvinda (गोविन्द) — Ring finger → Left eye",
                "• Viṣṇu (विष्णु) — Index finger → Right nostril",
                "• Madhusūdana (मधुसूदन) — Index finger → Left nostril",
                "• Trivikrama (त्रिविक्रम) — Little finger → Right ear",
                "• Vāmana (वामन) — Little finger → Left ear",
                "• Śrīdhara (श्रीधर) — Middle finger → Right shoulder",
                "• Hṛṣīkēśa (हृषीकेश) — Middle finger → Left shoulder",
                "• Padmanābha (पद्मनाभ) — All fingers → Navel",
                "• Dāmōdara (दामोदर) — All fingers → Top of head"
            ],
            imageName: "achavana_gesture"
        ))
        
        // 2. Ganapati Dhyanam
        steps.append(RitualStep(
            title: "2. Gaṇapati Dhyānam",
            sanskritMantra: "शुक्लाम्बरधरं विष्णुं शशिवर्णं चतुर्भुजम्।\nप्रसन्नवदनं ध्यायेत् सर्वविघ्नोपशान्तये॥",
            transliteration: "Śuklāmbaradharaṃ Viṣṇuṃ Śaśivarṇaṃ Caturbhujam.\nPrasanna Vadanaṃ Dhyāyēt Sarvavighnōpaśāntayē.",
            translation: "We meditate on Lord Viṣṇu who wears white garments, is all-pervading, has a bright complexion like the moon, has four arms, and a cheerful face—for the removal of all obstacles.",
            instructions: [
                "Face \(facingDirection).",
                "Gently hit your temples with your knuckles five times during the śloka—once after each of the five marked pauses.",
                "This invocation of Lord Gaṇapati ensures an obstacle-free ritual."
            ],
            imageName: "avahana_gesture"
        ))
        
        // 3. Pranayamam
        steps.append(RitualStep(
            title: "3. Prāṇāyāmaḥ",
            sanskritMantra: "ॐ भूः। ॐ भुवः। ॐ सुवः। ॐ महः। ॐ जनः। ॐ तपः। ॐ सत्यम्।\nॐ तत्सवितुर्वरेण्यं भर्गो देवस्य धीमहि। धियो यो नः प्रचोदयात्।\nॐ आपोज्योती रसोऽमृतं ब्रह्म भूर्भुवस्सुवरोम्॥",
            transliteration: "Om bhūḥ. Om bhuvaḥ. Om suvaḥ. Om mahaḥ. Om janaḥ. Om tapaḥ. Om satyam.\nOm tat savitur vareṇyaṁ bhargo devasya dhīmahi. Dhiyo yo naḥ pracodayāt.\nOm āpo jyotī raso'mr̥taṁ brahma bhūrbhuvassuvarōm.",
            translation: "Salutations to the seven worlds. We meditate on the supreme radiant light of the Sun. May He inspire our intellect. The divine consciousness is water, light, essence, nectar, and the ultimate truth.",
            instructions: [
                "Close your right nostril with your right thumb; inhale slowly through the left nostril (Pūraka).",
                "Close both nostrils (right thumb + right ring finger); hold breath and mentally chant the Gāyatrī (Kumbhaka).",
                "Release the right nostril; exhale slowly through it (Rēcaka).",
                "Release both fingers."
            ],
            imageName: "pranayama_gesture"
        ))
        
        // 4. Sankalpam
        let sandhyaText: String
        let sandhyaTranslit: String
        let sandhyaEng: String
        
        switch timeOfDay {
        case .pratah:
            sandhyaText = "प्रातः सन्ध्यामुपासिष्ये"
            sandhyaTranslit = "prātaḥ sandhyām-upāsiṣyē"
            sandhyaEng = "Morning"
        case .madhyahna:
            sandhyaText = "माध्याह्निकं करिष्ये"
            sandhyaTranslit = "mādhyāhnikaṃ kariṣyē"
            sandhyaEng = "Noon"
        case .sayah:
            sandhyaText = "सायं सन्ध्यामुपासिष्ये"
            sandhyaTranslit = "sāyaṃ sandhyām-upāsiṣyē"
            sandhyaEng = "Evening"
        }
        
        steps.append(RitualStep(
            title: "4. Saṅkalpaḥ",
            sanskritMantra: "ममोपात्त-समस्त-दुरितक्षयद्वारा श्रीपरमेश्वरप्रीत्यर्थं \(sandhyaText)॥",
            transliteration: "Mamōpātta-samasta-duritakṣayadvārā śrī-paramēśvara-prītyarthaṃ \(sandhyaTranslit).",
            translation: "To cleanse all my accumulated sins and for the pleasure of the Supreme Lord, I perform this \(sandhyaEng) Sandhyāvandanam.",
            instructions: [
                "Face \(facingDirection).",
                "Place your left palm facing upwards on your right thigh.",
                "Place your closed right palm over the left palm.",
                "Chant the saṅkalpa and release the hands."
            ],
            imageName: "sankalpa_gesture"
        ))
        
        // 5. Marjanam
        steps.append(RitualStep(
            title: "5. Mārjanam",
            sanskritMantra: "ॐ आपो हि ष्ठा मयोभुवः। ता न ऊर्जे दधातन। महे रणाय चक्षसे। यो वः शिवतमो रसः। तस्य भाजयतेह नः। उशतीरिव मातरः। तस्मा अरं गमाम वः। यस्य क्षयाय जिन्वथ। आपो जनयथा च नः॥\nॐ भूर्भुवः सुवः॥",
            transliteration: "Om Āpo hi ṣṭhā mayobhuvaḥ. Tā na ūrje dadhātana. Mahe raṇāya cakṣase. Yo vaḥ śivatamo rasaḥ. Tasya bhājayateha naḥ. Uśatīriva mātaraḥ. Tasmā araṅgamāma vaḥ. Yasya kṣayāya jinvatha. Āpo janayathā ca naḥ.\nOm bhūrbhuvaḥ suvaḥ.",
            translation: "O divine Waters! You are the source of happiness. Grant us energy and strength. Partake of your most auspicious essence, like a loving mother. We run to you for the destruction of our sins. Give us new life.",
            instructions: [
                "Sprinkle water on your head and face seven times using your right ring finger—once at each verse pause (marked by ।).",
                "At 'Yasya kṣayāya…' sprinkle water on your knees/legs.",
                "At 'Āpo janayathā…' sprinkle water on your head again.",
                "At 'Om bhūrbhuvaḥ suvaḥ' sprinkle water around you in a clockwise direction."
            ],
            imageName: "marjana_gesture"
        ))
        
        // 6. Prasanam (Purification through Sipping)
        var prasanaSanskrit = ""
        var prasanaTranslit = ""
        var prasanaTranslation = ""
        
        switch timeOfDay {
        case .pratah:
            prasanaSanskrit = "सूर्यश्च मा मन्युश्च मन्युपतयश्च मन्युकृतेभ्यः पापेभ्यो रक्षन्ताम्। यद्रात्र्या पापमकार्षम्। मनसा वाचा हस्ताभ्यां पद्भ्यामुदरेण शिश्ना। रात्रिस्तदवलुम्पतु। यत्किञ्च दुरितं मयि। इदमहं माममृतयोनौ सूर्ये ज्योतिषि जुहोमि स्वाहा॥"
            prasanaTranslit = "Sūryaśca mā manyuśca manyupatayaśca manyukr̥tebhyaḥ pāpebhyo rakṣantām. Yadrātryā pāpamakārṣam. Manasā vācā hastābhyāṃ padbhyām-udareṇa śiśnā. Rātris-tadavalumpatu. Yatkiñca duritaṃ mayi. Idamahaṃ māmamr̥tayonau sūrye jyotiṣi juhomi svāhā."
            prasanaTranslation = "May the Sun, Anger, and the lords of anger protect me from sins committed in anger. Whatever sins I committed last night—by mind, speech, hands, feet, stomach, or organ—may the night wash them away. I offer the remnant into the radiant Sun, the source of immortality. Svāhā!"
        case .madhyahna:
            prasanaSanskrit = "आपः पुनन्तु पृथिवीं पृथिवी पूता पुनातु माम्। पुनन्तु ब्रह्मणस्पतिर्ब्रह्मपूता पुनातु माम्। यदुच्छिष्टमभोज्यं च यद्वा दुश्चरितं मम। सर्वं पुनन्तु मामापोऽसतां च प्रतिग्रहं स्वाहा॥"
            prasanaTranslit = "Āpaḥ punantu pr̥thivīm pr̥thivī pūtā punātu mām. Punantu brahmaṇaspatir-brahmapūtā punātu mām. Yaducchiṣṭam-abhōjyaṃ ca yadvā duścaritaṃ mama. Sarvaṃ punantu māmāpō'satāṃ ca pratigrahaṃ svāhā."
            prasanaTranslation = "May the waters purify the earth, and may the purified earth purify me. May the Lord of the Vedas purify me. Whatever impure food, misconduct, or bad deeds I have engaged in, may the waters wash them all away. Svāhā!"
        case .sayah:
            prasanaSanskrit = "अग्निश्च मा मन्युश्च मन्युपतयश्च मन्युकृतेभ्यः पापेभ्यो रक्षन्ताम्। यदह्ना पापमकार्षम्। मनसा वाचा हस्ताभ्यां पद्भ्यामुदरेण शिश्ना। अहस्तदवलुम्पतु। यत्किञ्च दुरितं मयि। इदमहं माममृतयोनौ सत्ये ज्योतिषि जुहोमि स्वाहा॥"
            prasanaTranslit = "Agniśca mā manyuśca manyupatayaśca manyukr̥tebhyaḥ pāpebhyo rakṣantām. Yadahnā pāpamakārṣam. Manasā vācā hastābhyāṃ padbhyām-udareṇa śiśnā. Ahas-tadavalumpatu. Yatkiñca duritaṃ mayi. Idamahaṃ māmamr̥tayonau satye jyotiṣi juhomi svāhā."
            prasanaTranslation = "May Fire (Agni), Anger, and the lords of anger protect me from sins committed in anger. Whatever sins I committed during the day—by mind, speech, hands, feet, stomach, or organ—may the day wash them away. I offer the remnant into the Truth and Light. Svāhā!"
        }
        
        steps.append(RitualStep(
            title: "6. Prāśanam",
            sanskritMantra: prasanaSanskrit,
            transliteration: prasanaTranslit,
            translation: prasanaTranslation,
            instructions: [
                "Take a small amount of water in your right palm.",
                "Recite the mantra carefully, visualizing the Sun/Fire burning away impurities.",
                "Sip the water completely after finishing.",
                "Perform Ācamanam again (sip water 3 times + touch the 12 body parts as in Step 1)."
            ],
            imageName: "achavana_gesture"
        ))
        
        // 7. Punar-Marjanam
        steps.append(RitualStep(
            title: "7. Punar Mārjanam",
            sanskritMantra: "दधिक्राव्णो अकारिषं जिष्णोरश्वस्य वाजिनः।\nसुरभि नो मुखा करत्प्रण आयूंषि तारिषत्॥\nॐ आपो हि ष्ठा मयोभुवः। ता न ऊर्जे दधातन। महे रणाय चक्षसे। यो वः शिवतमो रसः। तस्य भाजयतेह नः। उशतीरिव मातरः। तस्मा अरं गमाम वः। यस्य क्षयाय जिन्वथ। आपो जनयथा च नः॥\nॐ भूर्भुवः सुवः॥",
            transliteration: "Dadhikrāvṇo akāriṣaṃ jiṣṇōraśvasya vājinaḥ.\nSurabhi nō mukhā karat-praṇa āyūṃṣi tāriṣat.\nOm Āpo hi ṣṭhā mayobhuvaḥ. Tā na ūrje dadhātana. Mahe raṇāya cakṣase. Yo vaḥ śivatamo rasaḥ. Tasya bhājayateha naḥ. Uśatīriva mātaraḥ. Tasmā araṅgamāma vaḥ. Yasya kṣayāya jinvatha. Āpo janayathā ca naḥ.\nOm bhūrbhuvaḥ suvaḥ.",
            translation: "I praise the victorious, divine horse Dadhikrāvan. May he make our mouths fragrant and extend our lifespan. (Followed by the complete Āpo hi ṣṭhā mantra for secondary purification.)",
            instructions: [
                "Face \(facingDirection).",
                "Sprinkle water on your head with your right ring finger while reciting the Dadhikrāvṇo verse.",
                "Continue sprinkling seven times through the Āpo hi ṣṭhā mantras.",
                "At 'Yasya kṣayāya…' sprinkle on your knees; at the last line sprinkle on your head.",
                "At 'Om bhūrbhuvaḥ suvaḥ' sprinkle water around you clockwise."
            ],
            imageName: "marjana_gesture"
        ))
        
        // 8. Arghya Pradanam
        let arghyaCount = timeOfDay == .madhyahna ? "2" : "3"
        steps.append(RitualStep(
            title: "8. Arghya Pradānam",
            sanskritMantra: "ॐ भूर्भुवस्सुवः। तत्सवितुर्वरेण्यं भर्गो देवस्य धीमहि। धियो यो नः प्रचोदयात्॥",
            transliteration: "Om bhūrbhuvassuvaḥ. Tat savitur vareṇyaṁ bhargo devasya dhīmahi. Dhiyo yo naḥ pracodayāt.",
            translation: "We meditate on that adorable light of the divine Sun. May He inspire and guide our intellect.",
            instructions: [
                "Stand up facing \(facingDirectionArghya).",
                "Cup both hands together (Añjali mudrā) and fill with water.",
                "Recite the Gāyatrī mantra and pour the water through your fingertips.",
                "Repeat this offering \(arghyaCount) times."
            ],
            imageName: "arghya_gesture"
        ))
        
        // 9. Prayascitta Arghyam
        steps.append(RitualStep(
            title: "9. Prāyaścitta Arghyam",
            sanskritMantra: "कालातीत प्रायश्चित्तार्थं अर्घ्यप्रदानं करिष्ये।\nॐ भूर्भुवस्सुवः। तत्सवितुर्वरेण्यं भर्गो देवस्य धीमहि। धियो यो नः प्रचोदयात्॥",
            transliteration: "Kālātīta prāyaścittārtham arghyapradānaṃ kariṣyē.\nOm bhūrbhuvassuvaḥ. Tat savitur vareṇyaṁ bhargo devasya dhīmahi. Dhiyo yo naḥ pracodayāt.",
            translation: "As atonement for performing the sandhyā past its ideal time, I offer an additional arghya with the Gāyatrī mantra.",
            instructions: [
                "Face \(facingDirectionArghya).",
                "Declare: 'Kālātīta prāyaścittārtham arghyapradānaṃ kariṣyē.'",
                "Offer one additional arghya (water through cupped palms) with the Gāyatrī mantra.",
                "Pour the water on the ground."
            ],
            imageName: "arghya_gesture"
        ))
        
        // 10. Atma Pradakshinam
        steps.append(RitualStep(
            title: "10. Ātma Pradakṣiṇam",
            sanskritMantra: "ॐ भूर्भुवस्सुवः।",
            transliteration: "Om bhūrbhuvassuvaḥ.",
            translation: "Salutations to the physical, astral, and celestial planes. I circumambulate myself as an offering.",
            instructions: [
                "Hold a few drops of water in your palm.",
                "Turn yourself clockwise on the spot one full round while chanting 'Om bhūrbhuvassuvaḥ.'",
                "Pour the water at the end of the turn."
            ],
            imageName: "pradakshina_gesture"
        ))
        
        // 11. Dhyanam (Meditation)
        steps.append(RitualStep(
            title: "11. Dhyānam",
            sanskritMantra: "असावादित्यो ब्रह्म। ब्रह्मैवाहमस्मि।",
            transliteration: "Asāv-Ādityō brahma. Brahmaivāham-asmi.",
            translation: "That Sun is Brahman. I myself am Brahman. (The meditator realizes oneness with the Supreme.)",
            instructions: [
                "Face \(facingDirection).",
                "Close your eyes and meditate for a while.",
                "Contemplate that the Sun (Āditya) is Brahman, and that you and Brahman are one."
            ],
            imageName: "dhyanam_gesture"
        ))
        
        // 12. Navagraha Tarpanam
        steps.append(RitualStep(
            title: "12. Navagraha Tarpaṇam",
            sanskritMantra: "आदित्यं तर्पयामि। सोमं तर्पयामि। अङ्गारकं तर्पयामि। बुधं तर्पयामि। बृहस्पतिं तर्पयामि। शुक्रं तर्पयामि। शनैश्चरं तर्पयामि। राहुं तर्पयामि। केतुं तर्पयामि॥\nकेशवं तर्पयामि। नारायणं तर्पयामि। माधवं तर्पयामि। गोविन्दं तर्पयामि। विष्णुं तर्पयामि। मधुसूदनं तर्पयामि। त्रिविक्रमं तर्पयामि। वामनं तर्पयामि। श्रीधरं तर्पयामि। हृषीकेशं तर्पयामि। पद्मनाभं तर्पयामि। दामोदरं तर्पयामि॥",
            transliteration: "Ādityaṃ tarpayāmi. Sōmaṃ tarpayāmi. Aṅgārakaṃ tarpayāmi. Budhaṃ tarpayāmi. Br̥haspatim tarpayāmi. Śukraṃ tarpayāmi. Śanaiścaraṃ tarpayāmi. Rāhuṃ tarpayāmi. Kētuṃ tarpayāmi.\nKēśavaṃ tarpayāmi. Nārāyaṇaṃ tarpayāmi. Mādhavaṃ tarpayāmi. Gōvindaṃ tarpayāmi. Viṣṇuṃ tarpayāmi. Madhusūdanaṃ tarpayāmi. Trivikramaṃ tarpayāmi. Vāmanaṃ tarpayāmi. Śrīdharaṃ tarpayāmi. Hr̥ṣīkēśaṃ tarpayāmi. Padmanābhaṃ tarpayāmi. Dāmōdaraṃ tarpayāmi.",
            translation: "I offer water to the nine planetary deities: Sun, Moon, Mars, Mercury, Jupiter, Venus, Saturn, Rāhu, and Kētu. Then I offer to the twelve forms of Lord Viṣṇu: Kēśava through Dāmōdara.",
            instructions: [
                "Sit down and face \(facingDirection).",
                "Cup water in your right hand.",
                "Pour it out through the tips of your fingers (Dēva-Tīrtham) for each deity named.",
                "First offer to the nine planets, then to the twelve Viṣṇu names.",
                "Perform Ācamanam again after completing."
            ],
            imageName: "tarpana_gesture"
        ))
        
        // ═══════════════════════════════════════
        // PART II — GĀYATRĪ JAPAM
        // ═══════════════════════════════════════
        
        // 13. Gayatri Avahanam
        steps.append(RitualStep(
            title: "13. Gāyatrī Āvāhanam",
            sanskritMantra: "आयातु वरदा देवी अक्षरं ब्रह्म सम्मितम्।\nगायत्रीं छन्दसां मातेदं ब्रह्म जुषस्व नः॥\nओजोऽसि सहोऽसि बलमसि भ्राजोऽसि देवानां धामनामासि विश्वमसि विश्वायुः सर्वमसि सर्वायुरभिभूरों गायत्रीमावाहयामि सावित्रीमावाहयामि सरस्वतीमावाहयामि॥",
            transliteration: "Āyātu varadā dēvī akṣaraṃ brahma sammitam.\nGāyatrīṃ chandasāṃ mātēdaṃ brahma juṣasva naḥ.\nŌjō'si sahō'si balamasi bhrājō'si dēvānāṃ dhāma-nāmāsi viśvamasi viśvāyuḥ sarvamasi sarvāyur-abhibhūrōṃ gāyatrīm-āvāhayāmi sāvitrīm-āvāhayāmi sarasvatīm-āvāhayāmi.",
            translation: "May the boon-giving Goddess Gāyatrī, representing the eternal Brahman and the Mother of all Vedic metres, come and bless us. You are energy, strength, power, and radiance. I invoke Gāyatrī, Sāvitrī, and Sarasvatī.",
            instructions: [
                "Face \(facingDirectionArghya).",
                "Join your palms in prayer (Añjali mudrā) at chest level.",
                "Meditate on Goddess Gāyatrī coming and residing in your heart.",
                "Touch forehead while saying the Ṛṣi; nose for the Chandas; heart for the Dēvatā."
            ],
            imageName: "avahana_gesture"
        ))
        
        // 14. Gayatri Nyasa
        steps.append(RitualStep(
            title: "14. Gāyatrī Nyāsaḥ",
            sanskritMantra: "प्रणवस्य ऋषिः ब्रह्मा। देवी गायत्री छन्दः। परमात्मा देवता।\nभूरादिसप्तव्याहृतीनां अत्रि-भृगु-कुत्स-वसिष्ठ-गौतम-काश्यप-आङ्गिरस ऋषयः।\nगायत्री-उष्णिक्-अनुष्टुप्-बृहती-पंक्ती-त्रिष्टुप्-जगत्यः छन्दांसि।\nअग्नि-वायु-अर्क-वागीश-वरुण-इन्द्र-विश्वदेवा देवताः।",
            transliteration: "Praṇavasya R̥ṣiḥ Brahmā. Dēvī Gāyatrī Chandaḥ. Paramātmā Dēvatā.\nBhūrādi-sapta-vyāhr̥tīnāṃ Atri-Bhr̥gu-Kutsa-Vasiṣṭha-Gautama-Kāśyapa-Āṅgirasa R̥ṣayaḥ.\nGāyatrī-Uṣṇik-Anuṣṭup-Br̥hatī-Paṅktī-Tr̥ṣṭup-Jagatyaḥ Chandāṃsi.\nAgni-Vāyu-Arka-Vāgīśa-Varuṇa-Indra-Viśvadēvā Dēvatāḥ.",
            translation: "The seer (Ṛṣi) of Praṇava is Brahmā; the metre is Gāyatrī; the deity is Paramātmā. The seven great utterances have seven seers, seven metres, and seven deities.",
            instructions: [
                "Touch your forehead and say the Ṛṣi.",
                "Touch your nose and say the Chandas (metre).",
                "Touch below the heart and say the Dēvatā.",
                "Repeat this pattern for the seven Vyāhr̥tis (seers, metres, deities).",
                "Perform Prāṇāyāma once more before beginning the japa."
            ],
            imageName: "nyasa_gesture"
        ))
        
        // 15. Gayatri Japam
        let japaCount: String
        switch timeOfDay {
        case .pratah: japaCount = "108"
        case .madhyahna: japaCount = "32"
        case .sayah: japaCount = "64"
        }
        
        steps.append(RitualStep(
            title: "15. Gāyatrī Japam",
            sanskritMantra: "ॐ भूर्भुवस्सुवः। तत्सवितुर्वरेण्यं भर्गो देवस्य धीमहि। धियो यो नः प्रचोदयात्॥",
            transliteration: "Om bhūrbhuvassuvaḥ. Tat savitur vareṇyaṁ bhargo devasya dhīmahi. Dhiyo yo naḥ pracodayāt.",
            translation: "(The Gāyatrī Mantra) We meditate on the adorable light of the divine Sun who guides our intellect. May He inspire our minds.",
            instructions: [
                "Face \(facingDirectionArghya).",
                "Sit in a steady meditative posture.",
                "Cover your right hand with a clean cloth or towel.",
                "Chant the Gāyatrī mantra silently (Mānasika Japa) \(japaCount) times.",
                "Count using your right hand finger joints or a Japa Mālā.",
                "Perform Prāṇāyāma once after completing the japa."
            ],
            imageName: "gayatri_japa_mudra"
        ))
        
        // 16. Gayatri Utsarjanam
        steps.append(RitualStep(
            title: "16. Gāyatrī Utsarjanam",
            sanskritMantra: "उत्तमे शिखरे देवी भूम्यां पर्वतमूर्धनि।\nब्राह्मणेभ्योऽह्यनुज्ञानं गच्छ देवि यथासुखम्॥",
            transliteration: "Uttamē śikharē dēvi bhūmyāṃ parvatamūrdhani.\nBrāhmaṇēbhyō'hyanujñānaṃ gaccha dēvi yathāsukham.",
            translation: "O Goddess Gāyatrī! Go to the highest peak, the top of the mountain on earth. With the permission of the Brāhmaṇas, please depart at your pleasure.",
            instructions: [
                "This is the formal farewell to Goddess Gāyatrī after japa.",
                "Join palms and recite, bidding farewell to Dēvī Gāyatrī."
            ],
            imageName: "utsarjana_gesture"
        ))
        
        // ═══════════════════════════════════════
        // PART III — UPASTHĀNA & CONCLUDING
        // ═══════════════════════════════════════
        
        // 17. Upasthanam (Farewell/Salutation to the Sun)
        var upasthanaSanskrit = ""
        var upasthanaTranslit = ""
        var upasthanaTranslation = ""
        var upasthanaTitle = ""
        
        switch timeOfDay {
        case .pratah:
            upasthanaTitle = "17. Mitra Upasthānam"
            upasthanaSanskrit = "मित्रस्य चर्षणीधृतोऽवो देवस्य सानसि। द्युम्नं चित्रश्रवस्तमम्। मित्रो जनान्यातयति प्रजानन्मित्रो दाधार पृथिवीमुत द्याम्। मित्रः कृष्टीरनिमिषाभिचष्टे सत्याय हव्यं घृतवद्विधेम॥ प्र स मित्र मर्तोऽस्तु प्रयस्वान्यस्त आदित्य शिक्षति व्रतेन। न हन्यते न जीयते त्वोतो नैनमंहो अश्नोत्यन्तितो न दूरात्॥"
            upasthanaTranslit = "Mitrasya carṣaṇīdhr̥to'vo dēvasya sānasi. Dyumnaṃ citraśravastamam. Mitrō janān yātayati prajānan mitrō dādhāra pr̥thivīmuta dyām. Mitraḥ kr̥ṣṭīr-animiṣābhicaṣṭē satyāya havyaṃ ghr̥tavad vidhēma. Pra sa mitra martō'stu prayasvān yasta Āditya śikṣati vratēna. Na hanyatē na jīyatē tvōtō nainam-aṃhō aśnōtyantitō na dūrāt."
            upasthanaTranslation = "The protective grace of the Sun (Mitra) is eternal and glorious. He guides all mankind, knows all, and supports both heaven and earth. He watches over all creatures with sleepless eyes. We offer our devotion to this eternal truth. He who follows the vow of Āditya is never harmed or conquered."
        case .madhyahna:
            upasthanaTitle = "17. Sūrya Upasthānam"
            upasthanaSanskrit = "आ सत्येन रजसा वर्तमानो निवेशयन्नमृतं मर्त्यं च। हिरण्ययेन सविता रथेना देवो याति भुवनानि पश्यन्। उद्वयं तमसस्परि पश्यन्तो ज्योतिरुत्तरम्। देवं देवत्रा सूर्यमगन्म ज्योतिरुत्तमम्॥ उदुत्यं जातवेदसं देवं वहन्ति केतवः। दृशे विश्वाय सूर्यम्। चित्रं देवानामुदगादनीकं चक्षुर्मित्रस्य वरुणस्याग्नेः। आऽप्रा द्यावा पृथिवी अन्तरिक्षं सूर्य आत्मा जगतस्तस्थुषश्च। तच्चक्षुर्देवहितं पुरस्ताच्छुक्रमुच्चरत्। पश्येम शरदश्शतं जीवेम शरदश्शतं नन्दाम शरदश्शतं मोदाम शरदश्शतं भवाम शरदश्शतं शृणुवाम शरदश्शतं प्रब्रवाम शरदश्शतमजीतास्याम शरदश्शतं ज्योक्च सूर्यं दृशे।"
            upasthanaTranslit = "Ā satyēna rajasā vartamānō nivēśayan-amr̥taṃ martyaṃ ca. Hiraṇyayēna savitā rathēnā dēvō yāti bhuvanāni paśyan. Udvayaṃ tamasas-pari paśyantō jyōtir-uttaram. Dēvaṃ dēvatrā sūryam-aganma jyōtir-uttamam. Udutyaṃ jātavēdasaṃ dēvaṃ vahanti kētavaḥ. Dr̥śē viśvāya sūryam. Citraṃ dēvānām-udagād-anīkaṃ cakṣur-mitrasya varuṇasyāgnēḥ. Āprā dyāvā pr̥thivī antarikṣaṃ sūrya ātmā jagatas-tasthuṣaśca. Taccakṣur-dēvahitaṃ purastācchukram-uccarat. Paśyēma śaradaśśataṃ jīvēma śaradaśśataṃ…"
            upasthanaTranslation = "Moving through the sky, sustaining mortals and immortals, the divine Sun travels in his golden chariot, illuminating all worlds. We have risen above darkness to see the supreme light. May we see a hundred autumns, live a hundred autumns, rejoice a hundred autumns, and never be conquered."
        case .sayah:
            upasthanaTitle = "17. Varuṇa Upasthānam"
            upasthanaSanskrit = "इमं मे वरुण श्रुधी हवमद्या च मृडय। त्वामवस्युराचके। तत्त्वा यामि ब्रह्मणा वन्दमानस्तदाशास्ते यजमानो हविर्भिः। अहेडमानो वरुणेह बोध्युरुशंस मा न आयुः प्र मोषीः। यच्चिद्धि ते विशो यथा प्रदेव वरुण व्रतम्। मिनीमसि ध्यविध्यवि। यत्किञ्चेदं वरुण दैव्ये जनेभिद्रोहं मनुष्याश्चरामसि। अचित्ती यत्तव धर्मा युयोपिम मा नस्तस्मादेनसो देव रीरिषः। कितवासो यद्रिरिपुर्न दीवि यद्वा घा सत्यमुत यन्न विद्म। सर्वा ता विष्य शिथिरेव देवाथा ते स्याम वरुण प्रियासः॥"
            upasthanaTranslit = "Imaṃ mē varuṇa śrudhī havam-adyā ca mr̥ḍaya. Tvām-avasyur-ācakē. Tattvā yāmi brahmaṇā vandamānas-tadāśāstē yajamānō havirbhiḥ. Ahēḍamānō varuṇēha bōdhyuruśaṃsa mā na āyuḥ pra mōṣīḥ. Yacciddhi tē viśō yathā pradēva varuṇa vratam. Minīmasi dhyavidhyavi. Yatkiñcēdaṃ varuṇa daivyē janēbhidrōhaṃ manuṣyāścarāmasi. Acittī yattava dharmā yuyōpima mā nastasmādēnasō dēva rīriṣaḥ. Kitavāsō yadriripurna dīvi yadvā ghā satyamuta yanna vidma. Sarvā tā viṣya śithirēva dēvāthā tē syāma varuṇa priyāsaḥ."
            upasthanaTranslation = "O Lord Varuṇa! Hear my prayer today and make me happy. With Vedic hymns and offerings I pray: do not be angry, do not steal our lifespan. Whatever vows we have broken knowingly or unknowingly, whatever wrong we have done to divine or human beings, forgive us. Loosen all our sins like untied bonds, and may we be dear to you."
        }
        
        steps.append(RitualStep(
            title: upasthanaTitle,
            sanskritMantra: upasthanaSanskrit,
            transliteration: upasthanaTranslit,
            translation: upasthanaTranslation,
            instructions: [
                "Stand up facing \(facingDirectionArghya).",
                "Touch the ground with your right ring finger while beginning the mantra.",
                "Stand erect after completing the mantra.",
                "Recite the prayer to the deity governing this period: Mitra (morning), Sūrya (noon), or Varuṇa (evening)."
            ],
            imageName: "upasthana_gesture"
        ))
        
        // 18. Samashtyabhivadanam
        steps.append(RitualStep(
            title: "18. Samaṣṭyabhivādanam",
            sanskritMantra: "सन्ध्यायै नमः। सावित्र्यै नमः। गायत्र्यै नमः। सरस्वत्यै नमः।\nसर्वाभ्यो देवताभ्यो नमः।\nकामोऽकार्षीन्मन्युरकार्षीत् नमो नमः।",
            transliteration: "Sandhyāyai namaḥ. Sāvitryai namaḥ. Gāyatryai namaḥ. Sarasvatyai namaḥ.\nSarvābhyō dēvatābhyō namaḥ.\nKāmō'kārṣīn manyur-akārṣīt namō namaḥ.",
            translation: "Salutations to Sandhyā, Sāvitrī, Gāyatrī, and Sarasvatī. Salutations to all deities. Whatever was done out of desire or anger, I bow and seek forgiveness.",
            instructions: [
                "Face East and say: Sandhyāyai namaḥ.",
                "Face South and say: Sāvitryai namaḥ.",
                "Face West and say: Gāyatryai namaḥ.",
                "Face North and say: Sarasvatyai namaḥ.",
                "Face \(facingDirection) and say: Sarvābhyō dēvatābhyō namaḥ.",
                "Conclude with: Kāmō'kārṣīn manyur-akārṣīt namō namaḥ."
            ],
            imageName: "namaskara_gesture"
        ))
        
        // 19. Abhivadanam (Lineage Salutation / Namaskaram)
        steps.append(RitualStep(
            title: "19. Abhivādanam",
            sanskritMantra: settings.abhivadanamDevanagari,
            transliteration: settings.abhivadanamTransliteration,
            translation: "I salute you. I am [Name] of [Gotra] Gotra, follower of [Sūtra] Sūtra, student of [Vēda] Vēda. I bow before you.",
            instructions: [
                "Face \(facingDirection).",
                "Cross your arms and touch your ears (right hand to right ear, left hand to left ear).",
                "Recite your personal Abhivādanam with your Ṛṣi ancestors, Gōtra, Sūtra, and Name.",
                "Bow down deeply, touch the ground, then stand and touch your chest in salutation."
            ],
            imageName: "abhivadana_gesture"
        ))
        
        // 20. Digdevata Vandanam
        steps.append(RitualStep(
            title: "20. Dig Dēvatā Vandanam",
            sanskritMantra: "प्राच्यै दिशे नमः। दक्षिणायै दिशे नमः। प्रतीच्यै दिशे नमः। उदीच्यै दिशे नमः।\nऊर्ध्वाय नमः। अधराय नमः। अन्तरिक्षाय नमः। भूम्यै नमः। ब्रह्मणे नमः। विष्णवे नमः।",
            transliteration: "Prācyai diśē namaḥ. Dakṣiṇāyai diśē namaḥ. Pratīcyai diśē namaḥ. Udīcyai diśē namaḥ.\nŪrdhvāya namaḥ. Adharāya namaḥ. Antarikṣāya namaḥ. Bhūmyai namaḥ. Brahmaṇē namaḥ. Viṣṇavē namaḥ.",
            translation: "Salutations to the East, South, West, and North. Salutations to above, below, the sky, the earth, Brahmā, and Viṣṇu.",
            instructions: [
                "Keep palms together with fingers pointing outward.",
                "Face each direction and bow while chanting the corresponding salutation.",
                "For Ūrdhva (above) point fingers upward; for Adhara (below) point downward.",
                "For Antarikṣa (sky) point upward; for Bhūmi (earth) point downward.",
                "For Brahmā point upward; for Viṣṇu point downward."
            ],
            imageName: "digdevata_gesture"
        ))
        
        // 21. Yama Vandanam
        steps.append(RitualStep(
            title: "21. Yama Vandanam",
            sanskritMantra: "यमाय नमः। यमाय धर्मराजाय मृत्यवे चान्तकाय च।\nवैवस्वताय कालाय सर्वभूतक्षयाय च।\nऔदुम्बराय दध्नाय नीलाय परमेष्ठिने।\nवृकोदराय चित्राय चित्रगुप्ताय वै नमः।\nचित्रगुप्ताय वै नमः ॐ नम इति॥",
            transliteration: "Yamāya namaḥ. Yamāya dharmarājāya mr̥tyavē cāntakāya ca.\nVaivasvatāya kālāya sarvabhūta-kṣayāya ca.\nAuduṃbarāya dadhnāya nīlāya paramēṣṭhinē.\nVr̥kōdarāya citrāya citraguptāya vai namaḥ.\nCitraguptāya vai namaḥ Ōm nama iti.",
            translation: "Salutations to Yama, the Lord of Dharma and Death. Salutations to the son of the Sun (Vaivasvata), to Time, to the destroyer of all beings, to Citragupta (the divine recorder of deeds).",
            instructions: [
                "Face South.",
                "Chant the Yama Vandanam with folded hands."
            ],
            imageName: "yama_vandanam_gesture"
        ))
        
        // 22. Visvarupa Prarthana
        steps.append(RitualStep(
            title: "22. Viśvarūpa Prārthanā",
            sanskritMantra: "ऋतं सत्यं परं ब्रह्म पुरुषं कृष्ण-पिङ्गलम्।\nऊर्ध्वरेतं विरूपाक्षं विश्वरूपाय वै नमो नमः।\nविश्वरूपाय वै नमः ॐ नम इति।",
            transliteration: "R̥taṃ satyaṃ paraṃ brahma puruṣaṃ kr̥ṣṇa-piṅgalam.\nŪrdhvarētaṃ virūpākṣaṃ viśvarūpāya vai namō namaḥ.\nViśvarūpāya vai namaḥ Ōm nama iti.",
            translation: "Salutations to the Supreme Brahman who is Truth, who is dark and tawny, who is the Universal Form with strange eyes. Salutations again and again to the Universal Form.",
            instructions: [
                "Face North.",
                "Chant the Viśvarūpa prayer with folded hands."
            ],
            imageName: "visvarupa_gesture"
        ))
        
        // 23. Surya Narayana Vandanam
        steps.append(RitualStep(
            title: "23. Sūrya Nārāyaṇa Vandanam",
            sanskritMantra: "नमः सवित्रे जगदेकचक्षुषे जगत्प्रसूति स्थिति-नाश-हेतवे।\nत्रयीमयाय त्रिगुणात्म-धारिणे विरिञ्चि-नारायण-शंकरात्मने॥\nध्येयः सदा सवितृमण्डल-मध्यवर्ती नारायणः सरसिजासन-सन्निविष्टः।\nकेयूरवान् मकरकुण्डलवान् किरीटी हारी हिरण्मयवपुर्-धृत-शंख-चक्रः॥\nशंख-चक्र-गदापाणे द्वारकानिलयाच्युत। गोविन्द पुण्डरीकाक्ष रक्ष मां शरणागतम्॥\nआकाशात् पतितं तोयं यथा गच्छति सागरम्। सर्वदेव-नमस्कारः केशवं प्रति गच्छति।\nश्री केशवं प्रति गच्छत्यों नम इति॥",
            transliteration: "Namaḥ savitrē jagadēka-cakṣuṣē jagat-prasūti sthiti-nāśa-hētavē.\nTrayīmayāya triguṇātma-dhāriṇē viriñci-nārāyaṇa-śaṃkarātmanē.\nDhyēyaḥ sadā savitṛmaṇḍala-madhyavartī nārāyaṇaḥ sarasijāsana-sanniviṣṭaḥ.\nKēyūravān makarakuṇḍalavān kirīṭī hārī hiraṇmayavapur-dhr̥ta-śaṅkha-cakraḥ.\nŚaṅkha-cakra-gadāpāṇē dvārakānilayācyuta. Gōvinda puṇḍarīkākṣa rakṣa māṃ śaraṇāgatam.\nĀkāśāt patitaṃ tōyaṃ yathā gacchati sāgaram. Sarvadēva-namaskāraḥ kēśavaṃ prati gacchati.\nŚrī kēśavaṃ prati gacchatyōṃ nama iti.",
            translation: "Salutations to the Sun, the single eye of the universe, the cause of creation, sustenance, and dissolution. He embodies the three Vedas and the three qualities. In the centre of the solar orb sits Nārāyaṇa, golden-bodied, adorned with conch and discus. O Gōvinda of Dvārakā, protect me! Just as all rain-water flows to the ocean, all salutations reach Kēśava.",
            instructions: [
                "Face \(facingDirectionArghya).",
                "Keep folded hands in Namaskāra pose.",
                "Recite this elaborate prayer to Sūrya Nārāyaṇa with devotion."
            ],
            imageName: "surya_narayana_gesture"
        ))
        
        // 24. Samarpanam (Surrender)
        steps.append(RitualStep(
            title: "24. Samarpaṇam",
            sanskritMantra: "कायेन वाचा मनसेन्द्रियैर्वा बुद्ध्यात्मना वा प्रकृतेः स्वभावात्।\nकरोमि यद्यत्सकलं परस्मै नारायणायेति समर्पयामि॥\nॐ तत्सद्ब्रह्मार्पणमस्तु॥",
            transliteration: "Kāyēna vācā manasēndriyairvā buddhyātmanā vā prakr̥tēḥ svabhāvāt.\nKarōmi yadyat-sakalaṃ parasmai nārāyaṇāyēti samarpayāmi.\nOm tat sad brahmārpaṇam-astu.",
            translation: "Whatever actions I perform with my body, speech, mind, senses, intellect, soul, or natural temperament, I surrender them all to the supreme Lord Nārāyaṇa. May this be dedicated to the absolute Truth, Brahman.",
            instructions: [
                "Face \(facingDirection). Sit down.",
                "Take a few drops of water in your right palm.",
                "Recite the surrender verse.",
                "Pour the water onto the ground to conclude the Sandhyāvandanam.",
                "Sprinkle water on the area where you were seated (Japasthāna Prōkṣaṇam).",
                "Touch the sprinkled water with your ring finger and apply it to your forehead.",
                "Perform a final Ācamanam and sit quietly in gratitude."
            ],
            imageName: "samarpana_gesture"
        ))
        
        return steps
    }
}
