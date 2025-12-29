#! /bin/bash

PSQL="psql -t --username=freecodecamp --dbname=salon -c"

SERVICES=$($PSQL "SELECT * FROM services")

echo -e "\nWelcome to the hair salon! How may I help you?\n"

PICK_SERVICE() {
echo $1
echo "$SERVICES" | while read SERVICE_ID BAR NAME
do
  if [[ ! -z $NAME ]] && [[ ! $NAME = 'name' ]]
  then
    echo "$SERVICE_ID) $NAME"
  fi
done

read SERVICE_ID_SELECTED

case $SERVICE_ID_SELECTED in
  1) BOOK_TIME $SERVICE_ID_SELECTED ;;
  2) BOOK_TIME $SERVICE_ID_SELECTED ;;
  3) BOOK_TIME $SERVICE_ID_SELECTED ;;
  *) PICK_SERVICE "That's not in our offering. Pick one below:" ;;
esac
}

BOOK_TIME() {
SERVICE_ID_SELECTED=$1

echo "Alright, Ill help you with $SERVICE_ID_SELECTED"

echo -e "\nWhat is your phone number?"

read CUSTOMER_PHONE
CUSTOMER_NAME=$($PSQL "SELECT name FROM customers WHERE phone='$CUSTOMER_PHONE'")
echo Hi $CUSTOMER_NAME
if [[ -z $CUSTOMER_NAME ]]
then
  echo -e "\nWhat is your name?"
  read CUSTOMER_NAME

  INSERT_CUSTOMER_RESULT=$($PSQL "INSERT INTO customers (phone, name) VALUES ('$CUSTOMER_PHONE', '$CUSTOMER_NAME')")
fi
CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone='$CUSTOMER_PHONE'")

echo -e "\nWhat time do you want your appointment?"
read SERVICE_TIME

BOOK_APPOINTMENT_RESULT=$($PSQL "INSERT INTO appointments (customer_id, service_id, time) VALUES ($CUSTOMER_ID, $SERVICE_ID_SELECTED, '$SERVICE_TIME')")



SERVICE=$($PSQL "SELECT name FROM services WHERE service_id=$SERVICE_ID_SELECTED")
echo -e "\nI have put you down for a $SERVICE at $SERVICE_TIME, $CUSTOMER_NAME."

}

PICK_SERVICE