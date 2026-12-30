import gleam/bool
import gleam/erlang/process
import gleam/int
import gleeunit

import loop
import loop/next.{type Next, Break, Continue}

pub fn main() -> Nil {
  gleeunit.main()
}

const state = 0

const max = 20

fn nf(i: Int) -> Next(Int, Int) {
  use <- bool.guard(i >= max, Break(i))
  Continue(i + 1)
}

fn f(i: Int) -> Int {
  i + 1
}

fn rfa(i: Int) -> Result(Next(Int, Int), Float) {
  use <- bool.guard(i >= max, Ok(Break(i)))
  Continue(i + 1) |> Ok()
}

fn rfb(i: Int) -> Result(Next(Int, Int), Float) {
  use <- bool.guard(i >= max, Error(int.to_float(i)))
  Continue(i + 1) |> Ok()
}

pub fn run_test() {
  assert loop.run(state, nf) == 20
}

pub fn bounded_test() {
  assert loop.bounded(state, -1, nf) == Error(state)
  assert loop.bounded(state, 0, nf) == Error(state)
  assert loop.bounded(state, 5, nf) == Error(5)
  assert loop.bounded(state, 10, nf) == Error(10)
  assert loop.bounded(state, 15, nf) == Error(15)
  assert loop.bounded(state, 20, nf) == Error(20)
  assert loop.bounded(state, 100, nf) == Ok(20)
}

pub fn iterate_test() {
  assert loop.iterate(state, -1, f) == state
  assert loop.iterate(state, 0, f) == state
  assert loop.iterate(state, 5, f) == 5
  assert loop.iterate(state, 10, f) == 10
  assert loop.iterate(state, 15, f) == 15
  assert loop.iterate(state, 20, f) == 20
  assert loop.iterate(state, 100, f) == 100
}

pub fn attempt_test() {
  assert loop.attempt(state, rfa) == Ok(max)
  assert loop.attempt(state, rfb) == Error(20.0)
}
