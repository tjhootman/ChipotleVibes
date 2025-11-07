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
    
    // MODIFIED > We give 'selectedBase' a default value to populate the picker
    @State private var selectedBase: String = "Bowl"
    @State private var isBaseLocked: Bool = false // NEW > State for the lock
    
    @State private var selectedRice = "..."
    @State private var selectedBeans = "..."
    @State private var selectedProtein = "..."
    
    @State private var selectedToppings: [String] = []
    @State private var selectedExtras: [String] = []

    
    // MARK: - 3. VIEW (What the user sees)
    
    var body: some View {
        VStack(spacing: 24) {
            
            Text("🌯")
                .font(.system(size: 80))
            
            Text("Chipotle Randomizer")
                .font(.largeTitle.bold())
                .multilineTextAlignment(.center)

            // --- Your Order ---
            VStack(alignment: .leading, spacing: 12) {
                
                // MODIFIED > This is now an HStack with a Picker and a Toggle
                HStack {
                    Picker("Base", selection: $selectedBase) {
                        ForEach(bases, id: \.self) { base in
                            Text(base).tag(base)
                        }
                    }
                    .pickerStyle(.menu) // This makes it a clean dropdown
                    .font(.title2.bold()) // Style the picker's displayed text
                    
                    Spacer()
                    
                    Toggle("Lock", isOn: $isBaseLocked)
                        .labelsHidden() // Hides the "Lock" text
                        .tint(.red) // Makes the toggle red
                }
                
                // --- These are back to the original simple Text ---
                Text(selectedProtein).font(.headline)
                Text(selectedRice)
                Text(selectedBeans)
                
                // We'll loop over the toppings and extras
                ForEach(selectedToppings, id: \.self) { topping in
                    Text(topping)
                }
                
                ForEach(selectedExtras, id: \.self) { extra in
                    Text(extra)
                        .fontWeight(.semibold)
                        .foregroundColor(.green)
                }
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.gray.opacity(0.1))
            .cornerRadius(12)

            Spacer()

            // --- The Button ---
            Button(action: randomizeOrder) {
                Text("Randomize My Order!")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.red)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
        }
        .padding()
        // MODIFIED > We randomize *once* on load
        // Because 'isBaseLocked' is false, it will randomize the base too
        .onAppear(perform: randomizeOrder)
    }

    
    // MARK: - 4. LOGIC (The Randomizer Function)
    
    func randomizeOrder() {
        
        // MODIFIED > Only randomize the base if it's NOT locked
        if !isBaseLocked {
            selectedBase = bases.randomElement()!
        }
        
        // --- These are all randomized every time ---
        selectedRice = rices.randomElement()!
        selectedBeans = beans.randomElement()!
        selectedProtein = proteins.randomElement()!
        
        // --- 2. Clear out old toppings/extras ---
        selectedToppings = []
        selectedExtras = []
        
        // --- 3. Randomly decide on "yes/no" items ---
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
    }
}


// This just lets you see the preview in Xcode
#Preview {
    ContentView()
}
