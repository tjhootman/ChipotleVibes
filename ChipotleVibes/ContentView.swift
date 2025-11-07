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
    @State private var selectedRice = "..."
    @State private var selectedBeans = "..."
    @State private var selectedProtein = "..."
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
                            .font(.headline)
                        
                        Spacer()
                        
                        // This "capsule" groups the picker and toggle
                        HStack(spacing: 0) {
                            
                            Menu {
                                ForEach(bases, id: \.self) { base in
                                    Button(base) {
                                        selectedBase = base
                                    }
                                }
                            } label: {
                                // MODIFIED > This HStack is now different
                                HStack(spacing: 4) {
                                    Text(selectedBase)
                                        .font(.headline)
                                        .lineLimit(1)
                                    Spacer() // MODIFIED > Pushes chevron to the right
                                    Image(systemName: "chevron.up.chevron.down")
                                        .font(.caption.bold())
                                }
                                .padding(.horizontal, 10)
                                .frame(minHeight: 32)
                                // MODIFIED > This is the fix:
                                .frame(width: 170) // Sets a fixed width
                            }

                            // Vertical divider line
                            Rectangle()
                                .fill(Color.gray.opacity(0.3))
                                .frame(width: 1, height: 20)
                            
                            Toggle("Lock", isOn: $isBaseLocked)
                                .labelsHidden()
                                .padding(.horizontal, 10)
                        }
                        .background(Color.gray.opacity(0.15))
                        .clipShape(Capsule())
                    }
                    
                    Divider()
                    
                    // --- Other Ingredients ---
                    HStack {
                        Label("Protein", systemImage: "flame.fill")
                        Spacer()
                        Text(selectedProtein).foregroundStyle(.primary)
                    }
                    .font(.headline)
                    
                    HStack {
                        Label("Rice", systemImage: "circle.grid.2x1.fill")
                        Spacer()
                        Text(selectedRice).foregroundStyle(.primary)
                    }
                    .font(.subheadline)
                    
                    HStack {
                        Label("Beans", systemImage: "oval.portrait.fill")
                        Spacer()
                        Text(selectedBeans).foregroundStyle(.primary)
                    }
                    .font(.subheadline)
                    
                    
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
        
        if !isBaseLocked {
            selectedBase = bases.randomElement()!
        }
        
        selectedRice = rices.randomElement()!
        selectedBeans = beans.randomElement()!
        selectedProtein = proteins.randomElement()!
        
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
