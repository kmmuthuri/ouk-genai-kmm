import random;
import from byllm.llm { Model }

glob llm = Model(model_name="gemini/gemini-2.5-flash", verbose=False);

"""Provide a fun hint if capital city guess is incorrect"""
def give_hint(guess: str, correct_capital_city: str) -> str by llm();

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
glob selected_capital_city: str;

node turn {
    
}


walker SetContinent {
    has selected_continent: str = "";

    obj __specs__ {
        static has auth: bool = False;
    }

    can start_game with `root entry;
}

walker GuessCapitalCityGame {
    has guess: str;

    obj __specs__ {
        static has auth: bool = False;
    }

    can start_check with `root entry;
    can process_guess with turn entry;
}

# Run the game
 with entry:__main__ {
    root spawn SetContinent("Africa");
    root spawn GuessCapitalCityGame("Nairobi");
    root spawn GuessCapitalCityGame("Abuja");
}