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
    
    // NEW > State for our smart rules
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

    
    // MARK: - 4. VIEW (What the user sees)
    
    var body: some View {
        ZStack {
            Self.backgroundGradient
                .ignoresSafeArea()
            
            // MODIFIED > Added ScrollView in case the list gets long
            ScrollView {
                VStack(spacing: 20) {
                    
                    Text("🌯 Chipotle Randomizer")
                        .font(.largeTitle.weight(.heavy))
                        .foregroundStyle(Self.chipotleDarkRed)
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
                                    .padding(.horizontal, 10).frame(minHeight: 32).frame(width: 170)
                                }
                                Rectangle().fill(Color.gray.opacity(0.3)).frame(width: 1, height: 20)
                                Toggle("Lock", isOn: $isBaseLocked).labelsHidden().padding(.horizontal, 10)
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
                                Toggle("Lock", isOn: $isProteinLocked).labelsHidden().padding(.horizontal, 10)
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
                                Toggle("Lock", isOn: $isRiceLocked).labelsHidden().padding(.horizontal, 10)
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
                                Toggle("Lock", isOn: $isBeansLocked).labelsHidden().padding(.horizontal, 10)
                            }
                            .background(Color.gray.opacity(0.15)).clipShape(Capsule())
                        }
                        .font(.subheadline)
                        
                        Divider()
                        
                        // NEW > "Wild Mode" Toggle
                        Toggle(isOn: $isWildMode) {
                            Label("Wild Mode Toppings", systemImage: "wand.and.stars")
                                .font(.headline)
                        }
                        .tint(Self.chipotleRed)
                        
                        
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
                            // MODIFIED > Smart label for Guac
                            if extra == "Guacamole" && isGuacFree {
                                Label("Guacamole (Free)", systemImage: "gift.fill")
                                    .fontWeight(.semibold)
                                    .foregroundColor(.green) // System green for "free"
                            } else {
                                Label(extra, systemImage: "star.fill")
                                    .fontWeight(.semibold)
                                    .foregroundColor(Self.guacGreen) // Paid guac
                            }
                        }
                    }
                    .padding(20)
                    .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 20))
                    .foregroundStyle(Self.chipotleDarkRed)
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                    )

                    Spacer()

                    // --- The Button ---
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
                    .padding(.top) // Add space if ScrollView squishes it
                }
                .padding()
            }
            .tint(Self.chipotleRed)
        }
        .onAppear(perform: randomizeOrder)
    }

    
    // MARK: - 5. LOGIC (The Randomizer Function)
    
    func randomizeOrder() {
        
        // --- 1. RANDOMIZE MAIN INGREDIENTS ---
        
        if !isBaseLocked {
            selectedBase = bases.randomElement()!
        }
        if !isProteinLocked {
            selectedProtein = proteins.randomElement()!
        }
        if !isRiceLocked {
            selectedRice = rices.randomElement()!
        }
        if !isBeansLocked {
            selectedBeans = beans.randomElement()!
        }
        
        // --- 2. APPLY "SENSIBLE ORDER" RULE ---
        
        // If it's a Bowl/Burrito with no rice AND no beans, fix it.
        if (selectedBase == "Bowl" || selectedBase == "Burrito") &&
            selectedRice == "No Rice" && selectedBeans == "No Beans" {
            
            // Try to add rice first, if it's not locked
            if !isRiceLocked {
                // Get all rices *except* "No Rice" and pick one
                selectedRice = rices.filter { $0 != "No Rice" }.randomElement()!
            }
            // If rice was locked, try to add beans
            else if !isBeansLocked {
                selectedBeans = beans.filter { $0 != "No Beans" }.randomElement()!
            }
            // If both are locked to "No", we can't do anything.
        }
        
        // --- 3. APPLY "TOPPING TAMER" RULE ---
        
        selectedToppings = [] // Clear old toppings
        
        if isWildMode {
            // 50/50 chance for every single topping
            for topping in allToppings {
                if Bool.random() {
                    selectedToppings.append(topping)
                }
            }
        } else {
            // "Tame" mode: Shuffle all toppings and pick the first 3
            selectedToppings = Array(allToppings.shuffled().prefix(3))
        }
        
        // --- 4. APPLY "GUACAMOLE" RULE ---
        
        selectedExtras = [] // Clear old extras
        isGuacFree = false  // Reset guac status
        
        // Check for free guac with Veggie protein
        if selectedProtein == "Veggie (Guac)" {
            selectedExtras.append("Guacamole")
            isGuacFree = true
        }
        
        // Now, check for *paid* extras
        for extra in allExtras {
            // If it's Guac and we already added it for free, skip.
            if extra == "Guacamole" && isGuacFree {
                continue
            }
            
            // 1-in-3 chance to add the extra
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
