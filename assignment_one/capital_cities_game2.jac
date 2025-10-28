import random;


# Keys are strings, values are dictionaries (string to string)
glob continent_data: dict[str, dict[str, str]] = {
    "Africa": {
        "Nigeria": "Abuja",
        "Kenya": "Nairobi",
        "South Africa": "Pretoria",
        "Egypt": "Cairo",
        "Ghana": "Accra"
    },
    "Asia": {
        "China": "Beijing",
        "India": "New Delhi",
        "Japan": "Tokyo",
        "Thailand": "Bangkok",
        "Indonesia": "Jakarta"
    },
    "Europe": {
        "France": "Paris",
        "Germany": "Berlin",
        "Italy": "Rome",
        "Spain": "Madrid",
        "Netherlands": "Amsterdam"
    },
    "North America": {
        "USA": "Washington, D.C.",
        "Canada": "Ottawa",
        "Mexico": "Mexico City",
        "Cuba": "Havana",
        "Panama": "Panama City"
    },
    "South America": {
        "Brazil": "Brasília",
        "Argentina": "Buenos Aires",
        "Colombia": "Bogotá",
        "Peru": "Lima",
        "Chile": "Santiago"
    },
    "Australia": {
        "Australia": "Canberra",
        "New Zealand": "Wellington",
        "Fiji": "Suva",
        "Papua New Guinea": "Port Moresby",
        "Samoa": "Apia"
    },
    "Antarctica": {
        "There are no countries": "None"
    }
};

obj Game {
    has attempts: int, won: bool = False;

    def play {
        raise NotImplementedError("Subclasses must implement this method.");
    }
}

obj GuessTheCapitalCityGame (Game) {
    has attempts: int = 5, selected_continent: str = "", country_capital_tuple: tuple() = tuple();
    
    def play {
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

    def guess_the_capital() {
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

    def process_guess(guess: str) {
        if guess.lower() == self.country_capital_tuple[1].lower() {
            print("🎉 Correct! Well done!");
            self.won = True;
            return;
        } else {
            print("❌ Incorrect.");
        }
    }
}

#Main execution block to run the game
with entry {
    game = GuessTheCapitalCityGame();
    game.play();
}