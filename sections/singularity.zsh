#
# Singularity
#
# Link: https://sylabs.io/singularity/

# ------------------------------------------------------------------------------
# Configuration
# ------------------------------------------------------------------------------

SPACESHIP_SINGULARITY_SHOW="${SPACESHIP_SINGULARITY_SHOW=true}"
SPACESHIP_SINGULARITY_ASYNC="${SPACESHIP_SINGULARITY_ASYNC=false}"
SPACESHIP_SINGULARITY_PREFIX="${SPACESHIP_SINGULARITY_PREFIX="$SPACESHIP_PROMPT_DEFAULT_PREFIX"}"
SPACESHIP_SINGULARITY_SUFFIX="${SPACESHIP_SINGULARITY_SUFFIX="$SPACESHIP_PROMPT_DEFAULT_SUFFIX"}"
SPACESHIP_SINGULARITY_SYMBOL="${SPACESHIP_SINGULARITY_SYMBOL="◉ "}"
SPACESHIP_SINGULARITY_COLOR="${SPACESHIP_SINGULARITY_COLOR="cyan"}"

# ------------------------------------------------------------------------------
# Section
# ------------------------------------------------------------------------------

spaceship_singularity() {
  [[ $SPACESHIP_SINGULARITY_SHOW == false ]] && return
  [[ -z "$SINGULARITY_NAME" ]] && return

  # Pass the label as one option value so a name like --color stays literal.
  # Double percent signs to prevent prompt expansion in the container name.
  local label="${SPACESHIP_SINGULARITY_SYMBOL}${SINGULARITY_NAME//\%/%%}"
  spaceship::section \
    --color "$SPACESHIP_SINGULARITY_COLOR" \
    --prefix "$SPACESHIP_SINGULARITY_PREFIX" \
    --suffix "$SPACESHIP_SINGULARITY_SUFFIX" \
    --symbol "$label"
}
