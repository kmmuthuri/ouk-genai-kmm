impl Game.play{
    raise NotImplementedError("Subclasses must implement this method.") ;
}


impl GuessTheCapitalCityGame.init {
    self.attempts = 5;
    self.selected_continent = "";
    self.country_capital_tuple = tuple();
}


impl GuessTheCapitalCityGame.play {
    # Get keys and convert to a list
    continents: list[str] = list(continent_data.keys());

    print("Select a continent from the list below:");

    # Iteration with an index
    for i in range(len(continents)) {
        # i + 1 for 1-based indexing in the printout
        print(f"{i + 1}. {continents[i]}");
    }
    
    # Input and Validation Loop
    while (True) {
        choice = input("Enter the number of your chosen continent: ").strip();
        
        # Check if characters are digits
        if choice.isdigit() {
            choice = int(choice);
            # Boundary Check: 1 <= choice <= length
            if 1 <= choice and choice <= len(continents) {
                # Valid choice: set selected_continent to the element at the (choice - 1) index
                self.selected_continent = continents[choice - 1];
                self.guess_the_capital();
                break;                    
            } else {
                print("Invalid number. Please choose from the list.");
            }
        } else {
            # Handle the case where the input was not a number (ValueError equivalent)
            print("Please enter a valid number.");
        }
    }
}

impl GuessTheCapitalCityGame.guess_the_capital {
    #Retrieve countries data
    countries = continent_data[self.selected_continent];
    
    #Handle Antarctica special case
    if self.selected_continent == "Antarctica" {
        print("\nAntarctica has no countries or capitals. Try another continent next time!");
        return;
    }
    
    #Select a random country and capital
    self.country_capital_tuple = random.choice(list(countries.items()));
    
    #Game setup and prompt
    print(f"{'\n'}You selected {self.selected_continent}. Now guess the capital city of {self.country_capital_tuple[0]}.");
    
    # Guessing loop
    for i in range(self.attempts) {
        # Input and stripping whitespace
        guess: str = input(f"Attempt {i + 1} of {self.attempts}: ").strip();
        
        #Check the guess (case-insensitive)
        self.process_guess(guess);
        if self.won {
            break;
        }
    }
}

impl GuessTheCapitalCityGame.process_guess(guess: str) {
    if guess.lower() == self.country_capital_tuple[1].lower() {
        print("🎉 Correct! Well done!");
        self.won = True;
        return;
    } else {
        print("❌ Incorrect.");
    }
}