import gleeunit

import loop/next.{Break, Continue}

pub fn main() -> Nil {
  gleeunit.main()
}

pub fn break_test() {
  assert next.break(1) == Break(1)
  assert next.break("hello") == Break("hello")
  assert next.break(<<"gleam">>) == Break(<<"gleam">>)
  assert next.break([1, 3, 5, 7, 9]) == Break([1, 3, 5, 7, 9])
}

pub fn continue_test() {
  assert next.continue(1) == Continue(1)
  assert next.continue("hello") == Continue("hello")
  assert next.continue(<<"gleam">>) == Continue(<<"gleam">>)
  assert next.continue([1, 3, 5, 7, 9]) == Continue([1, 3, 5, 7, 9])
}

pub fn to_result_test() {
  let break = Break("gleam")
  let continue = Continue("hello")

  assert next.to_result(break) == Ok("gleam")
  assert next.to_result(continue) == Error("hello")
}

pub fn from_result_test() {
  let ok = Ok("gleam")
  let error = Error("hello")

  assert next.from_result(ok) == Break("gleam")
  assert next.from_result(error) == Continue("hello")
}
