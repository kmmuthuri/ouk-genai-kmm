import random;


# Keys are strings, values are dictionaries (string to string)
let continent_data: dict[str, dict[str, str]] = {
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

def test_dictionary {
    continents: list[str] = list(continent_data.keys());
    
    print("Select a continent from the list below:");

    for i in range(len(continents)) {
        # i + 1 for 1-based indexing in the printout
        print(f"{i + 1}. {continents[i]}");
    }

    # Input and Validation Loop
    while (True) {
        # In Jaclang, type casting often uses methods like '.int()'
        choice = input("Enter the number of your chosen continent: ");
        
        # Check if casting was successful (choice will be 0 if the string was not a valid int)
        if choice.isdigit() {
            choice = int(choice);
            # Boundary Check: 1 <= choice <= length
            if 1 <= choice and choice <= len(continents) {
                # Valid choice: return the element at the (choice - 1) index
                selected_continent: str =  continents[choice - 1];
                break;
            } else {
                print("Invalid number. Please choose from the list.");
            }
        } else {
            # Handle the case where the input was not a number (ValueError equivalent)
            print("Please enter a valid number.");
        }
    }

    countries = continent_data[selected_continent];

    country_capital_tuple = random.choice(list(countries.items()));
    print(country_capital_tuple);
    return;
}

def get_user_continent_choice -> str {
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
                # Valid choice: return the element at the (choice - 1) index
                return continents[choice - 1];
            } else {
                print("Invalid number. Please choose from the list.");
            }
        } else {
            # Handle the case where the input was not a number (ValueError equivalent)
            print("Please enter a valid number.");
        }
    }
}

def guess_the_capital(continent: str) {
    #Retrieve countries data
    countries = continent_data[continent];
    
    #Handle Antarctica special case
    if continent == "Antarctica" {
        print("\nAntarctica has no countries or capitals. Try another continent next time!");
        return;
    }
    
    #Select a random country and capital
    country_capital_tuple = random.choice(list(countries.items()));
    
    # Unpack the tuple
    country: str = country_capital_tuple[0];
    capital: str = country_capital_tuple[1];

    #Game setup and prompt
    print(f"{'\n'}You selected {continent}. Now guess the capital city of {country}.");
    
    attempts: int = 5;
    
    # Guessing loop
    for i in range(attempts) {
        # Input and stripping whitespace
        guess: str = input(f"Attempt {i + 1} of {attempts}: ").strip();
        
        #Check the guess (case-insensitive)
        if guess.lower() == capital.lower() {
            print("🎉 Correct! Well done!");
            return;
        } else {
            print("❌ Incorrect.");
        }
    }
}

#Main execution block to run the game
with entry {
    chosen_continent: str = get_user_continent_choice();
    guess_the_capital(chosen_continent);
    # test_dictionary();
}
