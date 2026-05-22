#!/bin/bash

balance=100
main_menu() {
  while true;
    do
      echo ""
      echo "Welcome to ethio gebeta "
      echo "1. Buy Package"
      echo "2. Check Balance"
      echo "00. Exit"
      read choice
      
      if [ "$choice" == "00" ]; then
        echo "Session ended"
        exit 0
      fi
      
      if ! [[ "$choice" =~ ^[0-9]+$ ]]; then 
        echo "Invalid Input"
        continue
      fi 

      case $choice in
        1) package_menu ;;  
        2) check_balance ;;
        *) echo "Invalid Option" ;;
      esac
    done
}
check_balance() {
   echo ""
   echo "Your Balance is $balance birr"
}
package_menu() {
  while true
    do
      echo ""
      echo "Choose Package type"
      echo "1. Voice"
      echo "2. Internet"
      echo "0. Back"
      echo "00. Exit"
      read type_choice
      
      if [ "$type_choice" == "00" ]; then
        echo "Session ended"
        exit 0
      fi
      
      if ! [[ "$type_choice" =~ ^[0-9]+$ ]]; then
        echo "Invalid input"
        continue
      fi
      
      case $type_choice in 
        1) handle_voice ;;
        2) handle_internet ;;
        0) return ;;
        *) echo "Invalid option" ;;
      esac
   done
}

handle_voice() {
 choose_duration_menu "voice"
}

handle_internet() {
  choose_duration_menu "internet"
}


choose_duration_menu() {
  type=$1
  
  echo ""
  echo "Choose Duration"
  echo "1. Daily"
  echo "2. Weekly"
  echo "3. Monthly"
  echo "0. Back"
  echo "00. Exit"
  read duration
      
  if [ "$duration" == "00" ]; then 
    echo "Session ended"
    exit 0
  fi
      
  if ! [[ "$duration" =~ ^[0-9]+$ ]]; then
    echo "Invalid input"
    return
  fi
      
  case $type in 
    voice)
      case $duration in
        1) voice_daily ;;
        2) voice_weekly ;;
        3) voice_monthly ;;
        0) return ;;
        *) echo "Invalid Option" ;;
      esac
      ;;
    internet)
      case $duration in 
        1) internet_daily ;;
        2) internet_weekly ;;
        3) internet_monthly ;;
      esac
      ;;
  esac
}


voice_daily() {
  while true; do
  echo ""
  echo "Voice Daily Packages"
  echo "1. 20 Min + 10 Min Night Bonus - 5 Birr"
  echo "2. 65 Min + 33 Min Night Bonus - 15 Birr"
  echo "3. 88 Min + 44 Min Night Bonus - 20 Birr"
  echo "0. Back"
  echo "00. Exit"
  read pkg
  
  if [ "$pkg" == "00" ]; then
        echo "Session ended"
        exit 0
  fi
  
  if ! [[ "$type_choice" =~ ^[0-9]+$ ]]; then
        echo "Invalid input"
        continue
  fi
  
  case $pkg in 
    1) package="20 min"; price=5; choose_user_type_menu "$package" "$price";;
    2) package="65 min"; price=15; choose_user_type_menu "$package" "$price";;
    3) package="88 min"; price=20; choose_user_type_menu "$package" "$price";;
    0) return ;;
    *) echo "Invalid Option"; return;;
  esac
  done
}

voice_weekly() {
  while true; do
  echo ""
  echo "Voice Weekly Packages"
  echo "1. 70 Min + 35 Min Night Bonus - 25 Birr"
  echo "2. 110 Min + 55 Min Night Bonus - 35 Birr"
  echo "3. 145 Min + 73 Min Night Bonus - 45 Birr"
  echo "0. Back"
  echo "00. Exit"
  read pkg
  
  if [ "$pkg" == "00" ]; then
        echo "Session ended"
        exit 0
  fi
  
  if ! [[ "$type_choice" =~ ^[0-9]+$ ]]; then
        echo "Invalid input"
        continue
  fi
  
  case $pkg in 
    1) package="70 min"; price=25; choose_user_type_menu "$package" "$price";;
    2) package="110 min"; price=35; choose_user_type_menu "$package" "$price";;
    3) package="145 min"; price=45; choose_user_type_menu "$package" "$price";;
    0) return ;;
    *) echo "Invalid Option"; return;;
  esac
  done
}
voice_monthly() {
  while true; do
  echo ""
  echo "Voice Daily Packages"
  echo "1. 125 Min + 63 Min Night Bonus - 50 Birr"
  echo "2. 190 Min + 95 Min Night Bonus - 75 Birr"
  echo "3. 270 Min + 135 Min Night Bonus - 100 Birr"
  echo "0. Back"
  echo "00. Exit"
  read pkg
  
  if [ "$pkg" == "00" ]; then
        echo "Session ended"
        exit 0
  fi
  
  if ! [[ "$type_choice" =~ ^[0-9]+$ ]]; then
        echo "Invalid input"
        continue
  fi
  
  case $pkg in 
    1) package="125 min"; price=50; choose_user_type_menu "$package" "$price";;
    2) package="190 min"; price=75; choose_user_type_menu "$package" "$price";;
    3) package="270 min"; price=100; choose_user_type_menu "$package" "$price";;
    0) return ;;
    *) echo "Invalid Option"; return;;
  esac
  done
}


internet_daily() {
  while true; do
  echo ""
  echo "Internet Daily Packages"
  echo "1. 100 MB - 5 Birr"
  echo "2. 200 MB - 10 Birr"
  echo "3. 600 MB - 25 Birr"
  echo "4. 1 GB - 37 Birr"
  echo "5. 2 GB - 70 Birr"
  echo "0. Back"
  echo "00. Exit"
  read pkg
  
  if [ "$pkg" == "00" ]; then
        echo "Session ended"
        exit 0
  fi
  
  if ! [[ "$type_choice" =~ ^[0-9]+$ ]]; then
        echo "Invalid input"
        continue
  fi
  
  case $pkg in 
    1) package="100MB"; price=5; choose_user_type_menu "$package" "$price";;
    2) package="200MB"; price=10; choose_user_type_menu "$package" "$price";;
    3) package="600MB"; price=25; choose_user_type_menu "$package" "$price";;
    4) package="1GB"; price=37; choose_user_type_menu "$package" "$price";;
    5) package="2GB"; price=70; choose_user_type_menu "$package" "$price";;
    0) return ;;
    *) echo "Invalid Option" return ;;
  esac
  done
}

internet_weekly() {
  while true; do
  echo ""
  echo "Internet Weekly Packages"
  echo "1. 650 MB - 50 Birr"
  echo "2. 1 GB - 70 Birr"
  echo "3. 2.5 GB - 140 Birr"
  echo "4. 4 GB - 200 Birr"
  echo "5. 7.5 GB - 300 Birr"
  echo "6. 15 GB - 500 Birr"
  echo "0. Back"
  echo "00. Exit"
  read pkg
  
  if [ "$pkg" == "00" ]; then
        echo "Session ended"
        exit 0
  fi
  
  if ! [[ "$type_choice" =~ ^[0-9]+$ ]]; then
        echo "Invalid input"
        continue
  fi
  
  case $pkg in 
    1) package="650MB"; price=50; choose_user_type_menu "$package" "$price";;
    2) package="1GB"; price=70; choose_user_type_menu "$package" "$price";;
    3) package="2.5GB"; price=140; choose_user_type_menu "$package" "$price";;
    4) package="4GB"; price=200; choose_user_type_menu "$package" "$price";;
    5) package="7.5GB"; price=300; choose_user_type_menu "$package" "$price";;
    6) package="15GB"; price=500; choose_user_type_menu "$package" "$price";;
    0) return ;;
    *) echo "Invalid Option" return ;;
  esac
  done
}

internet_monthly() {
  while true; do
  echo ""
  echo "Internet Monthly Packages"
  echo "1. 1 GB - 82 Birr"
  echo "2. 2 GB - 150 Birr"
  echo "3. 4 GB - 280 Birr"
  echo "4. 10 GB - 550 Birr"
  echo "5. 20 GB - 950 Birr"
  echo "6. 50 GB - 1500 Birr"
  echo "7. 100 GB - 1900 Birr"
  echo "0. Back"
  echo "00. Exit"
  read pkg
  
  if [ "$pkg" == "00" ]; then
        echo "Session ended"
        exit 0
  fi
  
  if ! [[ "$type_choice" =~ ^[0-9]+$ ]]; then
        echo "Invalid input"
        continue
  fi
  
  case $pkg in 
    1) package="1GB"; price=82; choose_user_type_menu "$package" "$price";;
    2) package="2GB"; price=150; choose_user_type_menu "$package" "$price";;
    3) package="4GB"; price=280; choose_user_type_menu "$package" "$price";;
    4) package="10GB"; price=550; choose_user_type_menu "$package" "$price";;
    5) package="20GB"; price=950; choose_user_type_menu "$package" "$price";;
    6) package="50GB"; price=1500; choose_user_type_menu "$package" "$price";;
    7) package="100GB"; price=1900; choose_user_type_menu "$package" "$price";;
    0) return ;;
    *) echo "Invalid Option" return ;;
  esac
  done
}

choose_user_type_menu() {
  package=$1
  price=$2
 
  echo ""
  echo "$type Package"
  echo "1. For Myself"
  echo "2. For Gift"
  echo "0. Back"
  echo "00. Exit"
  read user_type
 
  if [ "$user_type" == "00" ]; then
    echo "Session ended"
    exit 0
  fi
 
  if ! [[ "$user_type" =~ ^[0-9]+$ ]]; then
    echo "Invalid Input"
    return
  fi
 
  mode="self"
  number="Self"
 
  if [ "$user_type" == "1" ]; then
    confirm_purchase "$package" "$price" "$number"
 
  elif [ "$user_type" == "2" ]; then
    mode="gift"
    while true; do
      echo "Enter receiver number: "
      read number
      if [[ "$number" =~ ^(09|2519)[0-9]{8}$ ]]; then
        break
      else
        echo "Invalid number. Please enter a correct number."
      fi
    done
    confirm_purchase "$package" "$price" "$number"
 
  elif [ "$user_type" == "0" ]; then
    return
 
  else
    echo "Invalid Option"
    return
  fi
}
confirm_purchase() {
  package=$1
  price=$2
  number=$3
  
  echo "Confirm"
  echo "Package: $package"
  echo "Price: $price birr"
  echo "Recipient: $number"
  echo "Balance: $balance"
  echo "1. Confirm"
  echo "2. Cancel"
  echo "00. Exit"
  read confirm
  
  if [ "$confirm" == "00" ]; then
    echo "Session ended"
    exit 0
  fi
  
  if [ "$confirm" == "1" ]; then
    if [ "$balance" -ge "$price" ]; then
      balance=$((balance - price))
      echo ""
      echo "Purchase successful"
      echo "Remaining Balance: $balance birr"
      exit 0
    else
      echo "Insufficient Balance"
    fi 
  elif [ "$confirm" == "2" ]; then
    echo "Cancelled"
    main_menu
  else
    echo "Invalid input"
    confirm_purchase "$package" "$price" "$number"
  fi
}

main_menu
