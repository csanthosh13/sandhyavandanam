import SwiftUI

struct DashboardView: View {
    @EnvironmentObject var settings: UserSettings
    @State private var timeOfDay: TimeOfDay = .pratah
    @State private var isSunAnimating = false
    @State private var selectedSession: TimeOfDay? = nil
    @State private var showSettings = false
    @State private var showSankalpam = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                Theme.backgroundGradient
                    .ignoresSafeArea()
                
                // Background subtle ambient glow
                VStack {
                    Circle()
                        .fill(Theme.saffron.opacity(0.12))
                        .frame(width: 300, height: 300)
                        .blur(radius: 50)
                        .offset(y: -100)
                    Spacer()
                }
                
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 28) {
                        // Header
                        headerView
                        
                        // Animated Sun & Recommended Card
                        recommendedCard
                        
                        // Streak and Stats
                        statsView
                        
                        // Quick Action Cards
                        VStack(spacing: 16) {
                            Text("Ritual Library")
                                .font(.system(.title3, design: .serif))
                                .fontWeight(.bold)
                                .foregroundColor(Theme.textLight)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(.horizontal, 4)
                            
                            ForEach(TimeOfDay.allCases) { session in
                                sessionRow(for: session)
                            }
                        }
                        
                        Spacer(minLength: 30)
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 16)
                }
            }
            .navigationBarHidden(true)
            .onAppear {
                detectCurrentTime()
                withAnimation(Animation.linear(duration: 20).repeatForever(autoreverses: false)) {
                    isSunAnimating = true
                }
            }
            .navigationDestination(item: $selectedSession) { session in
                RitualGuideView(timeOfDay: session)
            }
            .sheet(isPresented: $showSettings) {
                ProfileSetupView()
                    .environmentObject(settings)
            }
            .sheet(isPresented: $showSankalpam) {
                SankalpamView()
                    .environmentObject(settings)
            }
        }
    }
    
    private var headerView: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("SANDHYĀVANDANAM")
                    .font(.system(size: 14, weight: .bold, design: .monospaced))
                    .foregroundColor(Theme.gold)
                    .tracking(3)
                
                Text("Hariḥ Om, \(settings.name)")
                    .font(.system(.title2, design: .serif))
                    .fontWeight(.bold)
                    .foregroundColor(Theme.textLight)
            }
            Spacer()
            
            Button(action: { showSettings = true }) {
                Image(systemName: "person.crop.circle.fill")
                    .font(.system(size: 28))
                    .foregroundColor(Theme.saffron)
                    .padding(8)
                    .background(Color.white.opacity(0.06))
                    .clipShape(Circle())
            }
        }
        .padding(.vertical, 8)
    }
    
    private var recommendedCard: some View {
        VStack(spacing: 20) {
            // Glowing Sun Graphic
            ZStack {
                // Outer glow rings
                Circle()
                    .stroke(Theme.gold.opacity(0.1), lineWidth: 2)
                    .frame(width: 140, height: 140)
                    .scaleEffect(isSunAnimating ? 1.05 : 0.95)
                    .animation(Animation.easeInOut(duration: 3).repeatForever(autoreverses: true), value: isSunAnimating)
                
                Circle()
                    .stroke(Theme.saffron.opacity(0.15), lineWidth: 1)
                    .frame(width: 110, height: 110)
                
                // Rays
                ForEach(0..<8) { index in
                    Rectangle()
                        .fill(Theme.gold.opacity(0.4))
                        .frame(width: 4, height: 16)
                        .offset(y: -70)
                        .rotationEffect(.degrees(Double(index) * 45))
                }
                .rotationEffect(.degrees(isSunAnimating ? 360 : 0))
                
                // Center glowing sphere
                RadialGradient(
                    colors: [Theme.gold, Theme.saffron, Theme.templeDarkSecondary],
                    center: .center,
                    startRadius: 0,
                    endRadius: 40
                )
                .frame(width: 80, height: 80)
                .clipShape(Circle())
                .shadow(color: Theme.saffron.opacity(0.6), radius: 15)
            }
            .frame(height: 160)
            
            VStack(spacing: 6) {
                Text("RECOMMENDED PRACTICE")
                    .font(.system(size: 11, weight: .bold))
                    .foregroundColor(Theme.gold)
                    .tracking(2)
                
                Text(timeOfDay.displayName)
                    .font(.system(.title, design: .serif))
                    .fontWeight(.bold)
                    .foregroundColor(Theme.textLight)
            }
            
            Button(action: {
                selectedSession = timeOfDay
            }) {
                HStack {
                    Text("Begin Ritual")
                        .font(.system(.headline, design: .serif))
                        .fontWeight(.bold)
                    Image(systemName: "play.fill")
                        .font(.caption)
                }
                .foregroundColor(Theme.templeDark)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .background(Theme.accentGradient)
                .cornerRadius(12)
                .shadow(color: Theme.saffron.opacity(0.4), radius: 8, x: 0, y: 4)
            }
            .padding(.horizontal, 16)
        }
        .padding(.vertical, 24)
        .glassmorphicCard()
    }
    
    private var statsView: some View {
        HStack(spacing: 14) {
            // Streak
            HStack(spacing: 10) {
                Image(systemName: "flame.fill")
                    .font(.system(size: 20))
                    .foregroundColor(Theme.saffron)
                
                VStack(alignment: .leading, spacing: 2) {
                    Text("\(settings.completedSessionsCount)")
                        .font(.system(.headline, design: .serif))
                        .fontWeight(.bold)
                        .foregroundColor(Theme.textLight)
                    Text("Total Chants")
                        .font(.caption)
                        .foregroundColor(Theme.textMuted)
                        .lineLimit(1)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 12)
            .padding(.vertical, 14)
            .glassmorphicCard()
            
            // Sankalpam Quick Access
            Button(action: { showSankalpam = true }) {
                HStack(spacing: 10) {
                    Image(systemName: "calendar.badge.clock")
                        .font(.system(size: 20))
                        .foregroundColor(Theme.gold)
                    
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Sankalpam")
                            .font(.system(.subheadline, design: .serif))
                            .fontWeight(.bold)
                            .foregroundColor(Theme.textLight)
                            .lineLimit(1)
                            .minimumScaleFactor(0.7)
                        Text("Panchangam")
                            .font(.caption)
                            .foregroundColor(Theme.textMuted)
                            .lineLimit(1)
                    }
                    Spacer(minLength: 0)
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.horizontal, 12)
            .padding(.vertical, 14)
            .glassmorphicCard()
        }
    }
    
    private func sessionRow(for session: TimeOfDay) -> some View {
        Button(action: {
            selectedSession = session
        }) {
            HStack(spacing: 16) {
                Image(systemName: session.iconName)
                    .font(.title2)
                    .foregroundColor(Theme.gold)
                    .frame(width: 44, height: 44)
                    .background(Color.white.opacity(0.05))
                    .clipShape(Circle())
                
                VStack(alignment: .leading, spacing: 2) {
                    Text(session.displayName)
                        .font(.system(.headline, design: .serif))
                        .foregroundColor(Theme.textLight)
                    
                    Text(sessionDescription(for: session))
                        .font(.caption)
                        .foregroundColor(Theme.textMuted)
                }
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(Theme.saffron)
            }
            .padding(.all, 14)
            .glassmorphicCard()
        }
    }
    
    private func sessionDescription(for session: TimeOfDay) -> String {
        switch session {
        case .pratah: return "Performed at dawn, facing East"
        case .madhyahna: return "Performed at noon, facing East/North"
        case .sayah: return "Performed at sunset, facing West"
        }
    }
    
    private func detectCurrentTime() {
        let hour = Calendar.current.component(.hour, from: Date())
        if hour >= 4 && hour < 11 {
            timeOfDay = .pratah
        } else if hour >= 11 && hour < 15 {
            timeOfDay = .madhyahna
        } else {
            timeOfDay = .sayah
        }
    }
}

// Navigation destination wrapper
extension View {
    func navigationDestination<Item, Destination: View>(item: Binding<Item?>, @ViewBuilder destination: @escaping (Item) -> Destination) -> some View {
        self.background(
            NavigationLink(
                isActive: Binding(
                    get: { item.wrappedValue != nil },
                    set: { active in if !active { item.wrappedValue = nil } }
                ),
                destination: {
                    if let value = item.wrappedValue {
                        destination(value)
                    } else {
                        EmptyView()
                    }
                },
                label: { EmptyView() }
            )
            .hidden()
        )
    }
}
