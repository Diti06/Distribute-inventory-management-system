
set -euo pipefail
python llm_server/llm_server.py &
LLM_PID=$!
sleep 1

python server/app_server.py &
APP_PID=$!
sleep 1

python client/client.py --demo

kill $APP_PID $LLM_PID 2>/dev/null || true
