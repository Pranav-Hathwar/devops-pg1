(
set -e
if [ "$(basename -- "$0")" = "run.sh" ] && [ -f "$0" ]; then
  cd "$(dirname -- "$0")"
elif [ "$(basename "$PWD")" != "devops-pg1" ]; then
  [ -d devops-pg1 ] || git clone https://github.com/Pranav-Hathwar/devops-pg1.git
  cd devops-pg1
fi
docker build -t devops-pg1 .
docker rm -f devops-pg1 >/dev/null 2>&1 || true
port=5000
while ss -ltn | grep -q ":$port "; do port=$((port+1)); done
docker run -d --name devops-pg1 -p "$port:5000" devops-pg1
docker ps --filter name=devops-pg1
echo
curl -sS --retry 20 --retry-delay 1 --retry-all-errors "http://localhost:$port" 2>/dev/null
echo
curl -sS --retry 20 --retry-delay 1 --retry-all-errors "http://localhost:$port/about" 2>/dev/null
echo
echo "About page: http://localhost:$port/about"
echo "Program 1 is running at http://localhost:$port"
echo "Stop it with: docker rm -f devops-pg1"
)
