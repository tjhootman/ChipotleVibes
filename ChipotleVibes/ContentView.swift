//
//  ContentView.swift
//  ChipotleVibes
//
//  Created by Todd Hootman on 11/6/25.
//

import SwiftUI

struct ContentView: View {
    
    // MARK: - 1. DATA (The Menu)
    
    let bases = ["Burrito", "Bowl", "Tacos (Crispy)", "Tacos (Soft)", "Salad"]
    let rices = ["White Rice", "Brown Rice", "Half & Half", "No Rice"]
    let beans = ["Black Beans", "Pinto Beans", "Half & Half", "No Beans"]
    let proteins = ["Chicken", "Steak", "Barbacoa", "Carnitas", "Sofritas", "Veggie (Guac)"]
    let allToppings = ["Fajita Veggies", "Pico de Gallo", "Roasted Chili-Corn Salsa", "Tomatillo-Green Chili Salsa", "Tomatillo-Red Chili Salsa", "Sour Cream", "Cheese", "Romaine Lettuce"]
    let allExtras = ["Guacamole", "Queso Blanco"]

    
    // MARK: - 2. STATE (The Current Order)
    
    @State private var selectedBase: String = "Bowl"
    @State private var isBaseLocked: Bool = false
    @State private var selectedRice: String = "White Rice"
    @State private var isRiceLocked: Bool = false
    @State private var selectedBeans: String = "Black Beans"
    @State private var isBeansLocked: Bool = false
    @State private var selectedProtein: String = "Chicken"
    @State private var isProteinLocked: Bool = false
    
    @State private var selectedToppings: [String] = []
    @State private var selectedExtras: [String] = []
    @State private var randomizeTrigger: Int = 0
    
    @State private var isWildMode: Bool = true
    @State private var isGuacFree: Bool = false

    
    // MARK: - 3. BRAND COLORS
    
    static let chipotleRed = Color(red: 204/255, green: 0/255, blue: 0/255)
    static let chipotleDarkRed = Color(red: 72/255, green: 0/255, blue: 0/255)
    static let chipotleLightRed = Color(red: 255/255, green: 240/255, blue: 240/255)
    static let guacGreen = Color(red: 0/255, green: 110/255, blue: 0/255)
    
    static let backgroundGradient = RadialGradient(
        gradient: Gradient(colors: [chipotleLightRed, Color(.systemGray6).opacity(0.1)]),
        center: .top,
        startRadius: 5,
        endRadius: 600
    )
    
    // This color adapts to light/dark mode
    static let adaptiveBrandRed = Color(uiColor: .init { traitCollection in
        // If in dark mode, use the bright red
        if traitCollection.userInterfaceStyle == .dark {
            return UIColor(chipotleRed)
        }
        // Otherwise, use the dark red
        else {
            return UIColor(chipotleDarkRed)
        }
    })

    
    // MARK: - 4. VIEW (What the user sees)
    
    var body: some View {
        ZStack {
            // --- LAYER 1: Background ---
            Self.backgroundGradient
                .ignoresSafeArea()

            // --- LAYER 2: Scrollable Content ---
            ScrollView {
                VStack(spacing: 20) {
                    
                    Text("🌯 Chipotle Randomizer")
                        .font(.largeTitle.weight(.heavy))
                        .foregroundStyle(Self.adaptiveBrandRed)
                        .multilineTextAlignment(.center)
                    
                    // --- Your Order "Glass" Card ---
                    VStack(alignment: .leading, spacing: 16) {
                        
                        // --- Base Picker ---
                        HStack {
                            Label("Base", systemImage: "rectangle.stack.fill")
                            Spacer()
                            HStack(spacing: 0) {
                                Menu {
                                    ForEach(bases, id: \.self) { base in
                                        Button(base) { selectedBase = base }
                                    }
                                } label: {
                                    HStack(spacing: 4) {
                                        Text(selectedBase).lineLimit(1)
                                        Spacer()
                                        Image(systemName: "chevron.up.chevron.down").font(.caption.bold())
                                    }
                                    .padding(.horizontal, 10).frame(minHeight: 32).frame(width: 140)
                                }
                                Rectangle().fill(Color.gray.opacity(0.3)).frame(width: 1, height: 20)
                                
                                // MODIFIED > Replaced Toggle with Button
                                Button {
                                    isBaseLocked.toggle()
                                } label: {
                                    Image(systemName: isBaseLocked ? "lock.fill" : "lock.open")
                                        .font(.subheadline) // Smaller icon
                                }
                                .frame(width: 44, height: 44) // Make it easy to tap
                                .foregroundStyle(isBaseLocked ? Self.chipotleRed : .secondary)
                            }
                            .background(Color.gray.opacity(0.15)).clipShape(Capsule())
                        }
                        .font(.headline)
                        
                        Divider()
                        
                        // --- Protein Picker ---
                        HStack {
                            Label("Protein", systemImage: "flame.fill")
                            Spacer()
                            HStack(spacing: 0) {
                                Menu {
                                    ForEach(proteins, id: \.self) { protein in
                                        Button(protein) { selectedProtein = protein }
                                    }
                                } label: {
                                    HStack(spacing: 4) {
                                        Text(selectedProtein).lineLimit(1)
                                        Spacer()
                                        Image(systemName: "chevron.up.chevron.down").font(.caption.bold())
                                    }
                                    .padding(.horizontal, 10).frame(minHeight: 32).frame(width: 140)
                                }
                                Rectangle().fill(Color.gray.opacity(0.3)).frame(width: 1, height: 20)
                                
                                // MODIFIED > Replaced Toggle with Button
                                Button {
                                    isProteinLocked.toggle()
                                } label: {
                                    Image(systemName: isProteinLocked ? "lock.fill" : "lock.open")
                                        .font(.subheadline)
                                }
                                .frame(width: 44, height: 44)
                                .foregroundStyle(isProteinLocked ? Self.chipotleRed : .secondary)
                            }
                            .background(Color.gray.opacity(0.15)).clipShape(Capsule())
                        }
                        .font(.headline)
                        
                        // --- Rice Picker ---
                        HStack {
                            Label("Rice", systemImage: "circle.grid.2x1.fill")
                            Spacer()
                            HStack(spacing: 0) {
                                Menu {
                                    ForEach(rices, id: \.self) { rice in
                                        Button(rice) { selectedRice = rice }
                                    }
                                } label: {
                                    HStack(spacing: 4) {
                                        Text(selectedRice).lineLimit(1)
                                        Spacer()
                                        Image(systemName: "chevron.up.chevron.down").font(.caption.bold())
                                    }
                                    .padding(.horizontal, 10).frame(minHeight: 32).frame(width: 140)
                                }
                                Rectangle().fill(Color.gray.opacity(0.3)).frame(width: 1, height: 20)
                                
                                // MODIFIED > Replaced Toggle with Button
                                Button {
                                    isRiceLocked.toggle()
                                } label: {
                                    Image(systemName: isRiceLocked ? "lock.fill" : "lock.open")
                                        .font(.subheadline)
                                }
                                .frame(width: 44, height: 44)
                                .foregroundStyle(isRiceLocked ? Self.chipotleRed : .secondary)
                            }
                            .background(Color.gray.opacity(0.15)).clipShape(Capsule())
                        }
                        .font(.subheadline)
                        
                        // --- Beans Picker ---
                        HStack {
                            Label("Beans", systemImage: "oval.portrait.fill")
                            Spacer()
                            HStack(spacing: 0) {
                                Menu {
                                    ForEach(beans, id: \.self) { bean in
                                        Button(bean) { selectedBeans = bean }
                                    }
                                } label: {
                                    HStack(spacing: 4) {
                                        Text(selectedBeans).lineLimit(1)
                                        Spacer()
                                        Image(systemName: "chevron.up.chevron.down").font(.caption.bold())
                                    }
                                    .padding(.horizontal, 10).frame(minHeight: 32).frame(width: 140)
                                }
                                Rectangle().fill(Color.gray.opacity(0.3)).frame(width: 1, height: 20)
                                
                                // MODIFIED > Replaced Toggle with Button
                                Button {
                                    isBeansLocked.toggle()
                                } label: {
                                    Image(systemName: isBeansLocked ? "lock.fill" : "lock.open")
                                        .font(.subheadline)
                                }
                                .frame(width: 44, height: 44)
                                .foregroundStyle(isBeansLocked ? Self.chipotleRed : .secondary)
                            }
                            .background(Color.gray.opacity(0.15)).clipShape(Capsule())
                        }
                        .font(.subheadline)
                        
                        // --- Toppings & Extras ---
                        if !selectedToppings.isEmpty || !selectedExtras.isEmpty {
                            Divider()
                        }
                        
                        ForEach(selectedToppings, id: \.self) { topping in
                            Label(topping, systemImage: "checkmark.circle")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                        
                        ForEach(selectedExtras, id: \.self) { extra in
                            if extra == "Guacamole" && isGuacFree {
                                Label("Guacamole (Free)", systemImage: "gift.fill")
                                    .fontWeight(.semibold)
                                    .foregroundColor(.green)
                            } else {
                                Label(extra, systemImage: "star.fill")
                                    .fontWeight(.semibold)
                                    .foregroundColor(Self.guacGreen)
                            }
                        }
                    }
                    .padding(20)
                    .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 20))
                    .foregroundStyle(Self.adaptiveBrandRed)
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                    )
                    
                    // --- Options Section ---
                    VStack {
                        Toggle(isOn: $isWildMode) {
                            Label("Wild Mode Toppings", systemImage: "wand.and.stars")
                                .font(.headline)
                        }
                    }
                    .padding(.horizontal, 6)

                }
                .padding()
                // Padding at the bottom of the scroll content
                .padding(.bottom, 100)
            }
            
            // --- LAYER 3: The Sticky Button Bar ---
            VStack(spacing: 0) {
                Spacer() // Pushes the bar to the bottom
                
                // This is the container for the button
                VStack {
                    Button {
                        randomizeOrder()
                    } label: {
                        Label("Randomize", systemImage: "dice.fill")
                            .font(.headline.bold())
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    .controlSize(.large)
                    .sensoryFeedback(.impact(weight: .heavy), trigger: randomizeTrigger)
                    .buttonBorderShape(.capsule)
                    .padding(.horizontal)
                    .padding(.top, 10)
                    .padding(.bottom, 34) // Extra padding for home bar
                }
                // This bar has a glass background
                .background(.regularMaterial)
            }
            // Let the bar go all the way to the bottom edge
            .ignoresSafeArea(.all, edges: .bottom)
        }
        .tint(Self.chipotleRed)
        .onAppear(perform: randomizeOrder)
        .background(DeviceShakeView(onShake: randomizeOrder))
    }

    
    // MARK: - 5. LOGIC (The Randomizer Function)
    
    func randomizeOrder() {
        
        // --- 1. RANDOMIZE MAIN INGREDIENTS ---
        if !isBaseLocked { selectedBase = bases.randomElement()! }
        if !isProteinLocked { selectedProtein = proteins.randomElement()! }
        if !isRiceLocked { selectedRice = rices.randomElement()! }
        if !isBeansLocked { selectedBeans = beans.randomElement()! }
        
        // --- 2. APPLY "SENSIBLE ORDER" RULE ---
        if (selectedBase == "Bowl" || selectedBase == "Burrito") &&
            selectedRice == "No Rice" && selectedBeans == "No Beans" {
            if !isRiceLocked {
                selectedRice = rices.filter { $0 != "No Rice" }.randomElement()!
            } else if !isBeansLocked {
                selectedBeans = beans.filter { $0 != "No Beans" }.randomElement()!
            }
        }
        
        // --- 3. APPLY "TOPPING TAMER" RULE ---
        selectedToppings = []
        if isWildMode {
            for topping in allToppings {
                if Bool.random() { selectedToppings.append(topping) }
            }
        } else {
            selectedToppings = Array(allToppings.shuffled().prefix(3))
        }
        
        // --- 4. APPLY "GUACAMOLE" RULE ---
        selectedExtras = []
        isGuacFree = false
        if selectedProtein == "Veggie (Guac)" {
            selectedExtras.append("Guacamole")
            isGuacFree = true
        }
        for extra in allExtras {
            if extra == "Guacamole" && isGuacFree { continue }
            if Int.random(in: 1...3) == 1 {
                selectedExtras.append(extra)
            }
        }
        
        // --- 5. TRIGGER HAPTIC ---
        randomizeTrigger += 1
    }
}


// This just lets you see the preview in Xcode
#Preview {
    ContentView()
}


// MARK: - Shake Detection
class ShakeDetectingView: UIView {
    var onShake: () -> Void = {}
    override var canBecomeFirstResponder: Bool { true }
    override func didMoveToWindow() {
        super.didMoveToWindow()
        becomeFirstResponder()
    }
    override func motionEnded(_ motion: UIEvent.EventSubtype, with event: UIEvent?) {
        if motion == .motionShake { onShake() }
        super.motionEnded(motion, with: event)
    }
}
struct DeviceShakeView: UIViewRepresentable {
    var onShake: () -> Void
    func makeUIView(context: Context) -> ShakeDetectingView {
        let view = ShakeDetectingView()
        view.onShake = onShake
        return view
    }
    func updateUIView(_ uiView: ShakeDetectingView, context: Context) {
        uiView.onShake = onShake
    }
}
