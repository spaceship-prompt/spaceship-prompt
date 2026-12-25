#!/usr/bin/env zsh

# Required for shunit2 to run correctly
setopt shwordsplit
SHUNIT_PARENT=$0

oneTimeSetUp() {
  export TERM="xterm-256color"
  SPACESHIP_PROMPT_ASYNC=false
  SPACESHIP_PROMPT_FIRST_PREFIX_SHOW=true
  SPACESHIP_PROMPT_ADD_NEWLINE=false
  SPACESHIP_PROMPT_ORDER=(singularity)
  source "spaceship.zsh"
}

test_singularity_outside_container() {
  unset SINGULARITY_NAME
  assertEquals "no container" "" "$(spaceship::testkit::render_prompt)"

  local SINGULARITY_NAME=""
  assertEquals "empty name" "" "$(spaceship::testkit::render_prompt)"
}

test_singularity_name() {
  local SINGULARITY_NAME="analysis image.sif"
  local expected="%{%B%}${SPACESHIP_PROMPT_DEFAULT_PREFIX}%{%b%}%{%B%F{cyan}%}◉ analysis image.sif%{%b%f%}%{%B%}${SPACESHIP_PROMPT_DEFAULT_SUFFIX}%{%b%}"
  assertEquals "container name" "$expected" "$(spaceship::testkit::render_prompt)"
}

test_singularity_option_like_name() {
  local SINGULARITY_NAME="--color"
  local SPACESHIP_SINGULARITY_SYMBOL=""
  local SPACESHIP_SINGULARITY_PREFIX=""
  local SPACESHIP_SINGULARITY_SUFFIX=""
  assertEquals "name is not a section option" "%{%B%F{cyan}%}--color%{%b%f%}" "$(spaceship::testkit::render_prompt)"
}

test_singularity_disabled() {
  local SINGULARITY_NAME="analysis.sif"
  local SPACESHIP_SINGULARITY_SHOW=false
  assertEquals "disabled" "" "$(spaceship::testkit::render_prompt)"
}

test_singularity_customization() {
  local SINGULARITY_NAME="run%F.sif"
  local SPACESHIP_SINGULARITY_PREFIX="in "
  local SPACESHIP_SINGULARITY_SUFFIX="!"
  local SPACESHIP_SINGULARITY_SYMBOL="S "
  local SPACESHIP_SINGULARITY_COLOR="green"
  local expected="%{%B%}in %{%b%}%{%B%F{green}%}S run%%F.sif%{%b%f%}%{%B%}!%{%b%}"
  assertEquals "custom format and literal percent" "$expected" "$(spaceship::testkit::render_prompt)"
}

source tests/shunit2/shunit2
