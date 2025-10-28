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

    def play;
}


obj GuessTheCapitalCityGame (Game) {
    has selected_continent: str = "", country_capital_tuple: tuple() = tuple();

    def init;
    override def play;
    def guess_the_capital();
    def process_guess(guess: str);
}

#Main execution block to run the game
with entry {
    game = GuessTheCapitalCityGame();
    game.play();
}