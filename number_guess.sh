#!/bin/bash

# PSQL Connection variable
PSQL="psql -X --username=freecodecamp --dbname=number_guess --no-align --tuples-only -c"

# Random secret number between 1 and 1000
SECRET_NUMBER=$(($RANDOM % 1000 + 1))

# Prompt for username
echo "Enter your username:"
read USERNAME

# Check if the username exists
CHECK_USERNAME=$($PSQL "SELECT username, games_played, best_game FROM users WHERE username='$USERNAME'")

if [[ -z $CHECK_USERNAME ]]; then

  echo "Welcome, $USERNAME! It looks like this is your first time here."

  # Insert new user into users table
  $PSQL "INSERT INTO users(username) VALUES('$USERNAME')"

else

  IFS='|' read -r USERNAME GAMESPLAYED BESTGAME <<< "$CHECK_USERNAME"

  USERNAME=$(echo $USERNAME | xargs)
  GAMESPLAYED=$(echo $GAMESPLAYED | xargs)
  BESTGAME=$(echo $BESTGAME | xargs)

  echo "Welcome back, $USERNAME! You have played $GAMESPLAYED games, and your best game took $BESTGAME guesses."

fi


echo "Guess the secret number between 1 and 1000:"


# The game
GUESSES=0

while true
do

  read GUESS


  if [[ ! $GUESS =~ ^[0-9]+$ ]]
  then

    echo "That is not an integer, guess again:"
    continue

  fi


  ((GUESSES++))


  if [[ $GUESS -gt $SECRET_NUMBER ]]
  then

    echo "It's lower than that, guess again:"


  elif [[ $GUESS -lt $SECRET_NUMBER ]]
  then

    echo "It's higher than that, guess again:"


  else

    echo "You guessed it in $GUESSES tries. The secret number was $SECRET_NUMBER. Nice job!"

    break

  fi

done


# Update user stats
UPDATE_GAME_STATS=$($PSQL "
UPDATE users
SET games_played = games_played + 1,
best_game = CASE
WHEN best_game IS NULL THEN $GUESSES
WHEN $GUESSES < best_game THEN $GUESSES
ELSE best_game
END
WHERE username='$USERNAME'
")