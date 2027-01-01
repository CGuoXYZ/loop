import gleam/bool
import gleam/int
import gleeunit

import loop
import loop/next.{type Next, Break, Continue}

pub fn main() -> Nil {
  gleeunit.main()
}

pub fn run_test() {
  let max = 20
  let f = fn(i: Int) -> Next(Int, Int) {
    use <- bool.guard(i >= max, Break(i))
    Continue(i + 1)
  }

  assert loop.run(0, f) == 20
  assert loop.run(10, f) == 20
}

pub fn try_test() {
  let max = 20
  let fa = fn(i: Int) -> Result(Next(Int, Int), Float) {
    use <- bool.guard(i >= max, Ok(Break(i)))
    Continue(i + 1) |> Ok()
  }
  let fb = fn(i: Int) -> Result(Next(Int, Int), Float) {
    use <- bool.guard(i >= max, Error(int.to_float(i)))
    Continue(i + 1) |> Ok()
  }

  assert loop.try(0, fa) == Ok(max)
  assert loop.try(0, fb) == Error(20.0)
}

pub fn bounded_test() {
  let max = 20
  let f = fn(i: Int) -> Next(Int, Int) {
    use <- bool.guard(i >= max, Break(i))
    Continue(i + 1)
  }

  assert loop.bounded(0, -1, f) == Error(0)
  assert loop.bounded(0, 0, f) == Error(0)
  assert loop.bounded(0, 5, f) == Error(5)
  assert loop.bounded(0, 10, f) == Error(10)
  assert loop.bounded(0, 15, f) == Error(15)
  assert loop.bounded(0, 20, f) == Error(20)
  assert loop.bounded(0, 100, f) == Ok(20)
}

pub fn iterate_test() {
  let f = fn(i: Int) -> Int { i + 1 }

  assert loop.iterate(0, -1, f) == 0
  assert loop.iterate(0, 0, f) == 0
  assert loop.iterate(0, 5, f) == 5
  assert loop.iterate(0, 10, f) == 10
  assert loop.iterate(0, 15, f) == 15
  assert loop.iterate(0, 20, f) == 20
  assert loop.iterate(0, 100, f) == 100
}

pub fn while_test() {
  let max = 20
  let cond = fn(i: Int) -> Bool { i < max }
  let f = fn(i: Int) -> Int { i + 1 }

  assert loop.while(0, cond, f) == 20
  assert loop.while(10, cond, f) == 20
  assert loop.while(20, cond, f) == 20
  assert loop.while(30, cond, f) == 30
}

pub fn until_test() {
  let max = 20
  let cond = fn(i: Int) -> Bool { i >= max }
  let f = fn(i: Int) -> Int { i + 1 }

  assert loop.until(0, cond, f) == 20
  assert loop.until(10, cond, f) == 20
  assert loop.until(20, cond, f) == 20
  assert loop.until(30, cond, f) == 30
}
