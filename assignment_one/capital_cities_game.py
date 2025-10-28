import random

# Continent data with countries and their capitals
continent_data = {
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
}

def get_user_continent_choice():
    continents = list(continent_data.keys())
    print("Select a continent from the list below:")
    for i, c in enumerate(continents, 1):
        print(f"{i}. {c}")
    
    while True:
        try:
            choice = int(input("Enter the number of your chosen continent: "))
            if 1 <= choice <= len(continents):
                return continents[choice - 1]
            else:
                print("Invalid number. Please choose from the list.")
        except ValueError:
            print("Please enter a valid number.")

def guess_the_capital(continent):
    countries = continent_data[continent]
    
    if continent == "Antarctica":
        print("Antarctica has no countries or capitals. Try another continent next time!")
        return

    country, capital = random.choice(list(countries.items()))

    print(f"\nYou selected {continent}. Now guess the capital city of {country}.")
    
    attempts = 5
    for i in range(attempts):
        guess = input(f"Attempt {i+1} of {attempts}: ").strip()
        if guess.lower() == capital.lower():
            print("🎉 Correct! Well done!")
            return
        else:
            print("❌ Incorrect.")

    print(f"\nOut of attempts! The correct answer was: {capital}")

# Main Program
if __name__ == "__main__":
    selected_continent = get_user_continent_choice()
    guess_the_capital(selected_continent)
