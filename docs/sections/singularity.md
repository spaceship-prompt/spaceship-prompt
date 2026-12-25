# Singularity `singularity`

The `singularity` section shows the active [Singularity](https://sylabs.io/singularity/) container name from `SINGULARITY_NAME`.
If the variable is unset or empty, the section stays hidden.

For example, when `SINGULARITY_NAME=analysis.sif`, the section displays `◉ analysis.sif` between the prompt's usual prefix and suffix.

## Options

| Variable                        |              Default               | Meaning                             |
| :------------------------------ | :--------------------------------: | ----------------------------------- |
| `SPACESHIP_SINGULARITY_SHOW`     |               `true`               | Show section                        |
| `SPACESHIP_SINGULARITY_ASYNC`    |              `false`               | Render section asynchronously       |
| `SPACESHIP_SINGULARITY_PREFIX`   | `$SPACESHIP_PROMPT_DEFAULT_PREFIX` | Section's prefix                    |
| `SPACESHIP_SINGULARITY_SUFFIX`   | `$SPACESHIP_PROMPT_DEFAULT_SUFFIX` | Section's suffix                    |
| `SPACESHIP_SINGULARITY_SYMBOL`   |               `◉ `                 | Symbol displayed before the section |
| `SPACESHIP_SINGULARITY_COLOR`    |               `cyan`               | Section's color                     |
