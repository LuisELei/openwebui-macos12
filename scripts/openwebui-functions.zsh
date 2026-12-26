# ----- openwebui: start/stop the Open WebUI standalone server -----
# Installed by scripts/add-to-zshrc.sh. Edit with care.
openwebui() {
  local env_dir="${HOME}/openwebui-standalone"
  local log_file="${HOME}/openwebui-8080.log"
  local port=8080
  case "$1" in
    start)
      if curl -sf -o /dev/null "http://localhost:${port}"; then
        echo "OpenWebUI is already running on port ${port}."
        return 0
      fi
      nohup "${env_dir}/bin/open-webui" serve --port "${port}" >"${log_file}" 2>&1 &
      echo "OpenWebUI started in the background (PID: $!). Logs: ${log_file}"
      ;;
    stop)
      pkill -f "open-webui serve --port ${port}" && echo "OpenWebUI stopped." || 
echo "OpenWebUI was not running."
      ;;
    *)
      echo "Usage: openwebui start|stop"
      ;;
  esac
}

alias openwebui-start='openwebui start'
alias openwebui-stop='openwebui stop'
