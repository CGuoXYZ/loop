import gleam/int
import gleeunit

import loop.{type Next, Break, Continue}

pub fn main() -> Nil {
  gleeunit.main()
}

/// 普通 run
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
