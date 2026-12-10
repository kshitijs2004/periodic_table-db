#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align"

if [[ -z "$1" ]]
then
  echo "Please provide an element as an argument."
  exit 0
fi

ARGUMENT=$1

if [[ $ARGUMENT =~ ^[0-9]+$ ]]
then
  WHERE="e.atomic_number = $ARGUMENT"
else
  ARGUMENT=$(echo "$ARGUMENT" | sed "s/'/''/g")
  WHERE="LOWER(e.symbol) = LOWER('$ARGUMENT') OR LOWER(e.name) = LOWER('$ARGUMENT')"
fi

ELEMENT=$($PSQL -c "
SELECT e.atomic_number, e.name, e.symbol, t.type, p.atomic_mass,
       p.melting_point_celsius, p.boiling_point_celsius
FROM elements e
JOIN properties p USING (atomic_number)
JOIN types t USING (type_id)
WHERE $WHERE;
")

if [[ -z "$ELEMENT" ]]
then
  echo "I could not find that element in the database."
  exit 0
fi

IFS="|" read -r ATOMIC_NUMBER NAME SYMBOL TYPE ATOMIC_MASS MELTING_POINT BOILING_POINT <<< "$ELEMENT"

echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MELTING_POINT celsius and a boiling point of $BOILING_POINT celsius."
