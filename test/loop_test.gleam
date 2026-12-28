import gleam/int
import gleeunit

import loop.{type Next, Break, Continue}

pub fn main() -> Nil {
  gleeunit.main()
}

/// run
pub fn run_test() {
  let max = 10
  let f = fn(i: Int) -> Next(Int, Float) {
    case i >= max {
      True -> Break(int.to_float(i))
      False -> Continue(i + 1)
    }
  }

  // 正数
  assert loop.run(1, f) == 10.0
  assert loop.run(11, f) == 11.0
  assert loop.run(19, f) == 19.0

  // 零
  assert loop.run(0, f) == 10.0
  assert loop.run(-0, f) == 10.0

  // 负数
  assert loop.run(-1, f) == 10.0
  assert loop.run(-11, f) == 10.0
  assert loop.run(-19, f) == 10.0
}

pub fn run_n_test() {
  let f = fn(i: Int) -> Int { i + 1 }

  assert loop.run_n(0, 10, f) == 10

  assert loop.run_n(0, -1, f) == 0
}

/// try_run
pub fn try_run_test() {
  let max = 10
  let f = fn(r: Int) -> Result(Next(Int, Float), Float) {
    case r >= max {
      True -> Error(int.to_float(r))
      False -> Ok(Continue(r + 1))
    }
  }

  // 正数
  assert loop.try_run(1, f) == Error(10.0)
  assert loop.try_run(11, f) == Error(11.0)
  assert loop.try_run(19, f) == Error(19.0)

  // 零
  assert loop.try_run(0, f) == Error(10.0)
  assert loop.try_run(-0, f) == Error(10.0)

  // 负数
  assert loop.try_run(-1, f) == Error(10.0)
  assert loop.try_run(-11, f) == Error(10.0)
  assert loop.try_run(-19, f) == Error(10.0)
}
