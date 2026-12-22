(
set -e
if [ "$(basename -- "$0")" = "run.sh" ] && [ -f "$0" ]; then
  cd "$(dirname -- "$0")"
elif [ "$(basename "$PWD")" != "devops-pg1" ]; then
  [ -d devops-pg1 ] || git clone https://github.com/Pranav-Hathwar/devops-pg1.git
  cd devops-pg1
fi
ls -A
echo "Program 1 has no code to run yet"
)
