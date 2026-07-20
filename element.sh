#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

# Check for argument
if [[ -z $1 ]]
then
  echo "Please provide an element as an argument."
  exit
fi

# Query element by atomic number, symbol, or name
if [[ $1 =~ ^[0-9]+$ ]]
then
  ELEMENT=$($PSQL "
  SELECT atomic_number, name, symbol
  FROM elements
  WHERE atomic_number = $1")
else
  ELEMENT=$($PSQL "
  SELECT atomic_number, name, symbol
  FROM elements
  WHERE symbol = '$1' OR name = '$1'")
fi

# If element not found
if [[ -z $ELEMENT ]]
then
  echo "I could not find that element in the database."
  exit
fi

# Split element data
IFS="|" read ATOMIC_NUMBER NAME SYMBOL <<< "$ELEMENT"

# Get properties
ELEMENT_INFO=$($PSQL "
SELECT
  t.type,
  TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM p.atomic_mass::TEXT)),
  p.melting_point_celsius,
  p.boiling_point_celsius
FROM properties p
JOIN types t USING(type_id)
WHERE p.atomic_number = $ATOMIC_NUMBER")

# Split properties
IFS="|" read TYPE MASS MELTING BOILING <<< "$ELEMENT_INFO"

# Output result
echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELTING celsius and a boiling point of $BOILING celsius."