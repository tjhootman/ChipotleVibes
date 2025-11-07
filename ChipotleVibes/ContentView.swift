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
    
    // These are "yes/no" options
    let allToppings = ["Fajita Veggies", "Pico de Gallo", "Roasted Chili-Corn Salsa", "Tomatillo-Green Chili Salsa", "Tomatillo-Red Chili Salsa", "Sour Cream", "Cheese", "Romaine Lettuce"]
    
    // These are "yes/no" extra-cost options
    let allExtras = ["Guacamole", "Queso Blanco"]

    
    // MARK: - 2. STATE (The Current Order)
    
    // @State means the UI will update when these variables change
    @State private var selectedBase = "..."
    @State private var selectedRice = "..."
    @State private var selectedBeans = "..."
    @State private var selectedProtein = "..."
    
    // We'll store the chosen toppings in an array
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
                Text(selectedBase).font(.title2.bold())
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
                        .foregroundColor(.green) // Make extras stand out
                }
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.gray.opacity(0.1))
            .cornerRadius(12)

            Spacer() // Pushes the button to the bottom

            // --- The Button ---
            Button(action: randomizeOrder) {
                Text("Randomize My Order!")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.red) // A very Chipotle-esque red
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
        }
        .padding()
        .onAppear(perform: randomizeOrder) // Randomize one time when the app first loads
    }

    
    // MARK: - 4. LOGIC (The Randomizer Function)
    
    func randomizeOrder() {
        // --- 1. Pick one from each required category ---
        // .randomElement()! picks a random item. The "!" means we "force" it,
        // since we know our arrays aren't empty.
        selectedBase = bases.randomElement()!
        selectedRice = rices.randomElement()!
        selectedBeans = beans.randomElement()!
        selectedProtein = proteins.randomElement()!
        
        // --- 2. Clear out old toppings/extras ---
        selectedToppings = []
        selectedExtras = []
        
        // --- 3. Randomly decide on "yes/no" items ---
        
        // Loop over all possible toppings...
        for topping in allToppings {
            // ...and use Bool.random() to get a 50/50 "true" or "false"
            if Bool.random() {
                selectedToppings.append(topping)
            }
        }
        
        // Loop over all possible extras...
        for extra in allExtras {
            // ...and let's make extras less common (e.g., 1 in 3 chance)
            if Int.random(in: 1...3) == 1 {
                selectedExtras.append(extra)
            }
        }
        
        // --- 4. (Optional) Add specific rules ---
        // e.g., If the protein is "Veggie", guac is free.
        // We can add that logic later!
    }
}


// This just lets you see the preview in Xcode
#Preview {
    ContentView()
}
