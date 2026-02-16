source libexec/constants.bash
source libexec/options.bash

function __huecero {
  parse_options "$@"

  if [[ "${debug}" -ne 0 ]]; then
    printf >&2 '%-20s%-30s\n' \
      'Bridge:' "${bridge}" \
      'Debug mode:' 'enabled' \
      'Subcommand:' "${subcmd}" \
      'Subcommand args:' "${subcmd_args[@]}"
    echo >&2
  fi

  base="https://${bridge}/api/${api_key}"
  api_key_redacted='****************'
  base_redacted="https://${bridge}/api/${api_key_redacted}"

  case "${subcmd}" in
    lights:list)
      __huecero_hue_get '/lights'
      ;;
    lights:search)
      __huecero_hue_post '/lights' '{}'
      ;;
    lights:new)
      __huecero_hue_get '/lights/new'
      ;;
    lights:delete)
      __huecero_hue_delete "/lights/${subcmd_args[0]}"
      ;;
    config:get)
      __huecero_hue_get '/config'
      ;;
    *)
      echo >&2 "Error: unknown command \`${subcmd}\`"
      exit 1
      ;;
  esac
}

export -f __huecero

__huecero_hue_get() {
  local cmd_line_original cmd_line_redacted path
  path="${1?}"

  set -- curl -k -s
  cmd_line_original=("$@" "${base?}${path}")
  cmd_line_redacted=("$@" "${base_redacted?}${path}")
  if [[ "${debug}" -ne 0 ]]; then
    echo >&2 "[DEBUG] Running command:" "${cmd_line_redacted[@]}"
  fi
  "${cmd_line_original[@]}" | jq
  if [[ "${debug}" -ne 0 ]]; then
    echo >&2 '[DEBUG] Done'
  fi
}

export -f __huecero_hue_get

__huecero_hue_post() {
  local cmd_line_original cmd_line_redacted path id
  path="${1?}"
  id="${2:-}"

  set -- curl -k -s -d "${id:-'{}'}" \
    -H 'Content-Type: application/json' -X POST
  cmd_line_original=("$@" "${base?}${path}")
  cmd_line_redacted=("$@" "${base_redacted?}${path}")
  if [[ "${debug}" -ne 0 ]]; then
    echo >&2 "[DEBUG] Running command:" "${cmd_line_redacted[@]}"
  fi
  "${cmd_line_original[@]}" | jq
  if [[ "${debug}" -ne 0 ]]; then
    echo >&2 '[DEBUG] Done'
  fi
}

export -f __huecero_hue_post

__huecero_hue_delete() {
  local cmd_line_original cmd_line_redacted path
  path="${1?}"

  set -- curl -k -s -X DELETE
  cmd_line_original=("$@" "${base?}${path}")
  cmd_line_redacted=("$@" "${base_redacted?}${path}")
  if [[ "${debug}" -ne 0 ]]; then
    echo >&2 "[DEBUG] Running command:" "${cmd_line_redacted[@]}"
  fi
  "${cmd_line_original[@]}" | jq
  if [[ "${debug}" -ne 0 ]]; then
    echo >&2 '[DEBUG] Done'
  fi
}

export -f __huecero_hue_delete
