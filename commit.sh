git add .

messages=(
"update project files"
"fix small bug"
"improve styles"
"refactor code"
"add new feature"
"update README"
"clean code"
"minor improvements"
"optimize performance"
"update components"
)


all_days=($(seq 1 31))

random_days=($(printf "%s\n" "${all_days[@]}" | shuf -n 10))

echo "🚀 Loyiha fayllari 2026-yil Fevral oyiga taqsimlanmoqda..."

for day in "${random_days[@]}"
do
  commits=$((RANDOM % 4 + 1))

  for ((j=1; j<=commits; j++))
  do
    hour=$(printf "%02d" $((RANDOM % 24)))
    minute=$(printf "%02d" $((RANDOM % 60)))
    day_padded=$(printf "%02d" $day)

    date="2026-01-${day_padded}T${hour}:${minute}:00"

    # commit bo‘lishi uchun vaqtinchalik o‘zgarish
    echo "Update: $date" >> .build_log

    # build_log ni commitga qo‘shamiz
    git add .build_log

    msg=${messages[$RANDOM % ${#messages[@]}]}

    GIT_AUTHOR_DATE="$date" GIT_COMMITTER_DATE="$date" git commit -m "$msg" --quiet
  done

  echo "✅ 2026-01-$day_padded sanasiga commitlar qo'shildi."
done

echo "----"

# .build_log ni oxirgi holatda repo tarixidan olib tashlash
git rm --cached .build_log >/dev/null 2>&1
echo ".build_log" >> .gitignore
git add .gitignore
git commit -m "project done" --quiet

echo "TAYYOR! Endi 'git push origin main' (yoki master) buyrug'ini bering."