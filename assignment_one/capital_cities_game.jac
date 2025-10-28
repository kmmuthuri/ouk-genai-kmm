import random
# import:py from mtllm.llms, Model;
import from byllm.llm { Model }

# Choose your LLM (e.g. Gemini, OpenAI, etc.)
glob llm = Model(model_name = "gemini/gemini-2.0-flash");

node ContinentData {
    has data: map = {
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
            "None": "None"
        }
    };
}

walker GameWalker {
    has continent: str;
    has country: str;
    has capital: str;
    has attempts: int = 5;

    can start with ContinentData entry {
        # Prompt the user (via LLM) for continent
        print("Please select one of the following continents:");
        for cont in ContinentData.data.keys() {
            print(cont);
        }

        self.continent = ask_continent() by llm();

        # Validate
        if not (self.continent in ContinentData.data) {
            print("That is not a valid continent.");
            disengage;
        }

        let mapping = ContinentData.data[self.continent];
        let pair = random.choice(mapping.items());
        self.country = pair.key;
        self.capital = pair.value;

        print("You selected " + self.continent + 
              ". Guess the capital of " + self.country + ".");
        visit :GameWalker.visit_guess: here;
    }

    can visit_guess {
        if self.attempts <= 0 {
            print("Out of attempts! The correct capital is: " + self.capital);
            disengage;
        }

        print("You have " + (self.attempts).str() + " attempts left. What is your guess?");
        let guess = get_guess() by llm();

        if guess.lower() == self.capital.lower() {
            print("🎉 Correct! Well done!");
            disengage;
        } else {
            print("❌ Incorrect.");
            self.attempts = self.attempts - 1;
            visit :GameWalker.visit_guess: here;
        }
    }
}

# Declare the LLM‑powered functions
can ask_continent() -> str by llm();
can get_guess() -> str by llm();

with entry {
    ContinentData.spawn(GameWalker()).start;
}
