<!-- markdownlint-configure-file { "MD025": { "level": 2 } } -->

# Synopsis

```shell
huecero [OPTIONS] COMMAND [ARG ...]
```

# Commands

`COMMAND` is one of the following:

`lights:list`
: Prints all known devices to standard output.

`lights:search`
: Searches for new devices.

`lights:new`
: Reports newly-found devices after a search.

`lights:delete ID`
: Deletes a device by ID.

`config:get`
: Prints the configuration of the bridge to standard output.

# Options

The following options are supported:

## `-b`, `--bridge`

The hostname or IP address of a Hue bridge to connect to.

Mandatory if no `HUECERO_BRIDGE` environment variable is defined.

## `-d`, `--debug`

Enables Debug mode, which has more verbose output.  
Disabled by default.

Equivalent to setting `HUECERO_DEBUG` to 1.

## `-h`, `--help`

Prints usage information to standard error.

## `-V`, `--version`

Prints the version number to standard error.

# Environment

Huecero supports the following environment variables:

## `HUECERO_API_KEY`

The Hue API key for the given bridge.  
This environment variable is mandatory.

## `HUECERO_BRIDGE`

See the `--bridge` option. If both are given, the option takes priority.

## `HUECERO_DEBUG`

See the `--debug` option. Possible values are:

- `0` (Debug mode disabled)

- `1` (Debug mode enabled)

If both this variable and the \`--debug\` switch are given, the switch
takes priority.
