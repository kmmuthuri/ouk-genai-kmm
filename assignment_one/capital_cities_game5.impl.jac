impl SetContinent.start_game {    
    #Retrieve countries data
    countries = continent_data[self.selected_continent];
    
    #Handle Antarctica special case
    if self.selected_continent == "Antarctica" {
        print("\nAntarctica has no countries or capitals. Try another continent next time!");
        report{"Selected Continent": self.selected_continent,  "Choosen Country": "Not Applicable"};
    }
    else {
        #Select a random country and capital
        country_capital_tuple = random.choice(list(countries.items()));
        global selected_capital_city;
        selected_capital_city = country_capital_tuple[1];

        if not [root --> (`?turn)] {
            new_turn = turn();
            here ++> new_turn;
        }
        
        print(f"{'\n'}You selected {self.selected_continent}. Now guess the capital city of {country_capital_tuple[0]}.");
        report{"Selected Continent": self.selected_continent, "Choosen Country": country_capital_tuple[0]};
    }
}


impl GuessCapitalCityGame.start_check() {
    if ([root --> (`?turn)]) {
        next = [root --> (`?turn)];
        visit next;
    }    
}


impl GuessCapitalCityGame.process_guess() {
    global selected_capital_city;
    if [-->] {
        visit [-->];
    } else {
        if self.guess.lower() == selected_capital_city.lower() {
            print("🎉 Correct! Well done!");
            report{"Output": "Correct! Well done!"};
            disengage;
        } else {
            print("❌ Incorrect.");
            report{"Output": "Incorrect. Try again."};
            here ++> turn();
        }
    }
}