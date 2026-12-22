# Button debouncer

A 20-bit counter filters short transitions on a push button.

## How it works

When `btn_raw` returns to the accepted state, the counter clears. A change lasting 2²⁰ cycles updates the stored state.

## Try it

Simulate `debounce` in `debouncer.v`. Apply a short pulse followed by a sustained press. Only the sustained press should change `led`, one cycle after acceptance.
