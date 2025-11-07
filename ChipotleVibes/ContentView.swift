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
    
    // MODIFIED > Added defaults and new lock states
    @State private var selectedRice: String = "White Rice"
    @State private var isRiceLocked: Bool = false
    @State private var selectedBeans: String = "Black Beans"
    @State private var isBeansLocked: Bool = false
    @State private var selectedProtein: String = "Chicken"
    @State private var isProteinLocked: Bool = false
    
    @State private var selectedToppings: [String] = []
    @State private var selectedExtras: [String] = []
    @State private var randomizeTrigger: Int = 0

    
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
                                    Image(systemName: "chevron.up.chevron.down")
                                        .font(.caption.bold())
                                }
                                .padding(.horizontal, 10)
                                .frame(minHeight: 32)
                                .frame(width: 170) // Widest width for "Tacos (Crispy)"
                            }
                            Rectangle().fill(Color.gray.opacity(0.3)).frame(width: 1, height: 20)
                            Toggle("Lock", isOn: $isBaseLocked).labelsHidden().padding(.horizontal, 10)
                        }
                        .background(Color.gray.opacity(0.15))
                        .clipShape(Capsule())
                    }
                    .font(.headline)
                    
                    Divider()
                    
                    // --- Protein Picker (NEW) ---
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
                                    Image(systemName: "chevron.up.chevron.down")
                                        .font(.caption.bold())
                                }
                                .padding(.horizontal, 10)
                                .frame(minHeight: 32)
                                .frame(width: 140) // Standard width for others
                            }
                            Rectangle().fill(Color.gray.opacity(0.3)).frame(width: 1, height: 20)
                            Toggle("Lock", isOn: $isProteinLocked).labelsHidden().padding(.horizontal, 10)
                        }
                        .background(Color.gray.opacity(0.15))
                        .clipShape(Capsule())
                    }
                    .font(.headline) // Matches "Base" font
                    
                    // --- Rice Picker (NEW) ---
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
                                    Image(systemName: "chevron.up.chevron.down")
                                        .font(.caption.bold())
                                }
                                .padding(.horizontal, 10)
                                .frame(minHeight: 32)
                                .frame(width: 140) // Standard width
                            }
                            Rectangle().fill(Color.gray.opacity(0.3)).frame(width: 1, height: 20)
                            Toggle("Lock", isOn: $isRiceLocked).labelsHidden().padding(.horizontal, 10)
                        }
                        .background(Color.gray.opacity(0.15))
                        .clipShape(Capsule())
                    }
                    .font(.subheadline) // Back to subheadline for hierarchy
                    
                    // --- Beans Picker (NEW) ---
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
                                    Image(systemName: "chevron.up.chevron.down")
                                        .font(.caption.bold())
                                }
                                .padding(.horizontal, 10)
                                .frame(minHeight: 32)
                                .frame(width: 140) // Standard width
                            }
                            Rectangle().fill(Color.gray.opacity(0.3)).frame(width: 1, height: 20)
                            Toggle("Lock", isOn: $isBeansLocked).labelsHidden().padding(.horizontal, 10)
                        }
                        .background(Color.gray.opacity(0.15))
                        .clipShape(Capsule())
                    }
                    .font(.subheadline) // Back to subheadline
                    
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
                        Label(extra, systemImage: "star.fill")
                            .fontWeight(.semibold)
                            .foregroundColor(Self.guacGreen)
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
            }
            .padding()
            .tint(Self.chipotleRed)
        }
        .onAppear(perform: randomizeOrder)
    }

    
    // MARK: - 5. LOGIC (The Randomizer Function)
    
    func randomizeOrder() {
        
        // MODIFIED > All four main items now respect their locks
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
        
        // --- Toppings and Extras are always randomized ---
        selectedToppings = []
        selectedExtras = []
        
        for topping in allToppings {
            if Bool.random() {
                selectedToppings.append(topping)
            }
        }
        
        for extra in allExtras {
            if Int.random(in: 1...3) == 1 {
                selectedExtras.append(extra)
            }
        }
        
        randomizeTrigger += 1
    }
}


// This just lets you see the preview in Xcode
#Preview {
    ContentView()
}
