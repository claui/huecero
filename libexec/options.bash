source libexec/version.bash

function parse_options {
  debug=0

  while [[ $# -gt 0 ]]; do
    case "${1}" in
      -b|--bridge)
        shift
        _set_bridge "${1}"
        shift
        ;;
      -d|--debug)
        debug=1
        shift
        ;;
      -h|--help)
        _print_usage
        exit 0
        ;;
      -V|--version)
        echo >&2 "${BASENAME} v${__VERSION}"
        exit 0
        ;;
      -*)
        echo >&2 "Error: Unknown option ${1}"
        return 1
        ;;
      *)
        # Subcommand and parameters
        subcmd="${1}"
        shift
        subcmd_args=("$@")
        break;
        ;;
    esac
  done

  api_key="${HUECERO_API_KEY:-}"
  if [[ -z "${bridge:-}" ]]; then
    bridge="${HUECERO_BRIDGE:-}"
  fi
  if [[ "${debug}" -eq 0 ]]; then
    debug="${HUECERO_DEBUG:-0}"
  fi

  if [[ -z "${api_key:-}" ]]; then
    echo >&2 'Error: No API key provided.'
    _print_usage
    return 1
  fi

  if [[ -z "${bridge:-}" ]]; then
    echo >&2 'Error: No bridge specified.'
    _print_usage
    return 1
  fi

  if [[ -z "${subcmd:-}" ]]; then
    echo >&2 'Error: No subcommand provided.'
    _print_usage
    return 1
  fi

  # Hint for shellcheck
  export api_key bridge debug subcmd subcmd_args
}

export -f parse_options

function _print_usage {
  echo >&2 "${BASENAME} v${__VERSION}"
  cat >&2 << EOF
Usage:

    ${BASENAME} [OPTIONS] COMMAND [ARG ...]

Supported options:

    -b, --bridge    Hostname or IP address of a Hue bridge
    -d, --debug     More verbose output
    -h, --help
    -V, --version

Supported commands:

    lights:list
    lights:search
    lights:new
    lights:delete ID
    config:get

Environment variables:

    HUECERO_API_KEY     Hue API key (required)
    HUECERO_BRIDGE      see \`--bridge\`; the option takes priority
    HUECERO_DEBUG       0: Debug mode disabled;
                        1: Debug mode enabled;
                        the \`--debug\` switch takes priority.
EOF
}

export -f _print_usage

function _assert_unset {
  local param description
  param="${1?}"
  description="${2?}"

  if [[ -n "${param}" ]]; then
    printf >&2 'Error: More than one %s provided.\n' "${description}"
    return 1
  fi
}

function _set_bridge {
  local value
  value="${1?}"

  _assert_unset "${bridge:-}" 'Hue bridge'
  bridge="${value}"
}

export -f _set_bridge
